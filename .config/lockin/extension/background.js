// Asks ~/bin/lockin what to do with the page you are looking at. All the rules and lists are there.
const ask = message => browser.runtime.sendNativeMessage("lockin", message).catch(() => ({ do: "ok" }));
let parking = null, busy = false;
const stuck = new Set(); // tabs whose window could not be found: never open a second one for them

async function look() {
  if (busy) return;
  busy = true;
  try {
    const [tab] = await browser.tabs.query({ active: true, lastFocusedWindow: true });
    if (!tab || !/^https?:/.test(tab.url) || !(await browser.windows.get(tab.windowId)).focused) return;
    const answer = await ask({ url: tab.url });
    if (answer.do === "block") await browser.tabs.update(tab.id, { url: page(answer, "blocked") });
    if (answer.do === "back") await back(tab, answer, "used up");
    if (answer.do === "park") await park(tab, answer);
  } finally { busy = false; }
}

const page = (a, why) => browser.runtime.getURL("page.html") + "?" + new URLSearchParams({ why, task: a.task, end: a.end });

// Show the tab from before. The page stays open, so music keeps playing
async function back(tab, answer, why) {
  const others = (await browser.tabs.query({ windowId: tab.windowId, hidden: false }))
    .filter(t => t.id !== tab.id && !answer.skip.some(site => t.url.includes(site))).sort((a, b) => b.lastAccessed - a.lastAccessed);
  if (others[0]) await browser.tabs.update(others[0].id, { active: true });
  else await browser.tabs.create({ windowId: tab.windowId, url: page(answer, why) });
}

// Not on the big screen: move it to the browser window on the laptop screen
async function park(tab, answer) {
  // Moving a pinned or Essential tab would take it out of your work window and unpin it
  if (tab.pinned || stuck.has(tab.id)) {
    await back(tab, answer, "for the laptop screen");
    await ask({ say: tab.title });
    return;
  }
  const where = async () => (await browser.tabs.get(tab.id)).windowId;
  const alone = (await browser.tabs.query({ windowId: tab.windowId })).length === 1;
  if (tab.windowId === parking) parking = null; // you brought it to the big screen: it's a work window now
  if (!alone) {
    if (parking !== null) await browser.tabs.move(tab.id, { windowId: parking, index: -1 }).catch(() => {});
    if (await where() === parking) await browser.tabs.update(tab.id, { active: true });
    else await browser.windows.create({ tabId: tab.id }); // the first one, or Zen's window sync refused the move
  }
  parking = await where();
  // Its window is found by title, and a page that is still loading changes its title
  for (let i = 0; i < 20; i++) {
    if ((await ask({ place: (await browser.tabs.get(tab.id)).title })).placed) return void stuck.delete(tab.id);
    await new Promise(done => setTimeout(done, 200));
  }
  stuck.add(tab.id);
}

browser.tabs.onActivated.addListener(look);
browser.tabs.onUpdated.addListener((id, change) => { if (change.url) look(); });
browser.windows.onFocusChanged.addListener(look);
setInterval(look, 5000);
