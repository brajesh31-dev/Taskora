const inputBox = document.getElementById("input-box");
const taskForm = document.getElementById("task-form");
const listContainer = document.getElementById("list-container");
const storageStatus = document.getElementById("storage-status");
const storageKey = "data";
let canSave = true;

function showStorageWarning() {
    storageStatus.textContent = "Browser storage is unavailable. Changes may be lost when this tab closes.";
}

function createTask(text, completed = false) {
    const task = document.createElement("li");
    task.classList.toggle("checked", completed);

    const toggle = document.createElement("button");
    toggle.type = "button";
    toggle.className = "task-toggle";
    toggle.textContent = text;
    toggle.setAttribute("aria-pressed", String(completed));

    const remove = document.createElement("button");
    remove.type = "button";
    remove.className = "task-remove";
    remove.textContent = "\u00d7";
    remove.setAttribute("aria-label", "Remove task: " + text);
    task.append(toggle, remove);
    return task;
}

function addTask(event) {
    event.preventDefault();
    if (!inputBox.value.trim()) {
        alert("You must write Something!");
        return;
    }

    listContainer.appendChild(createTask(inputBox.value));
    inputBox.value = "";
    inputBox.focus();
    saveData();
}

taskForm.addEventListener("submit", addTask);

listContainer.addEventListener("click", function (event) {
    const task = event.target.closest("li");
    if (!task || task.parentElement !== listContainer) return;

    if (event.target.closest(".task-remove")) {
        const next = task.nextElementSibling || task.previousElementSibling;
        const focusWasInTask = task.contains(document.activeElement);
        task.remove();
        if (focusWasInTask) (next?.querySelector(".task-toggle") || inputBox).focus();
    } else {
        const completed = task.classList.toggle("checked");
        task.querySelector(".task-toggle").setAttribute("aria-pressed", String(completed));
    }
    saveData();
});

function saveData() {
    if (!canSave) return;
    // Keep the existing data key and old list representation for compatibility.
    // Only the interactive DOM uses buttons.
    const serialized = document.createElement("ul");
    for (const task of listContainer.children) {
        const row = document.createElement("li");
        row.textContent = task.querySelector(".task-toggle").textContent;
        row.classList.toggle("checked", task.classList.contains("checked"));
        if (!row.className) row.removeAttribute("class");
        const marker = document.createElement("span");
        marker.textContent = "\u00d7";
        row.appendChild(marker);
        serialized.appendChild(row);
    }
    try {
        localStorage.setItem(storageKey, serialized.innerHTML);
        storageStatus.textContent = "";
    } catch {
        showStorageWarning();
    }
}

function showTask() {
    let data;
    try {
        data = localStorage.getItem(storageKey);
    } catch {
        // Do not overwrite an existing list that this session could not read.
        canSave = false;
        showStorageWarning();
        return;
    }

    const stored = document.createElement("template");
    stored.innerHTML = data ?? "";
    for (const task of stored.content.children) {
        if (task.tagName !== "LI") continue;

        const remove = task.lastElementChild;
        if (remove?.tagName === "SPAN" && remove.textContent === "\u00d7") {
            remove.remove();
        }
        listContainer.appendChild(createTask(task.textContent, task.classList.contains("checked")));
    }
}

showTask();
