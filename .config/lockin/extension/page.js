const q = new URLSearchParams(location.search), left = document.getElementById("left");
document.getElementById("task").textContent = q.get("task");
const show = () => {
  const min = Math.ceil((q.get("end") - Date.now() / 1000) / 60);
  left.textContent = min > 0 ? `${min} min left. This site is ${q.get("why")} until then.` : "Time is up. You can go back now.";
};
show();
setInterval(show, 5000);
