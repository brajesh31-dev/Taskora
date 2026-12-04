const inputBox = document.getElementById("input-box");
const listContainer = document.getElementById("list-container");

function createTask(text, completed = false) {
    const task = document.createElement("li");
    task.textContent = text;
    task.classList.toggle("checked", completed);

    const remove = document.createElement("span");
    remove.textContent = "\u00d7";
    task.appendChild(remove);
    return task;
}

function addTask() {
    if (inputBox.value === "") {
        alert("You must write Something!");
        return;
    }

    listContainer.appendChild(createTask(inputBox.value));
    inputBox.value = "";
    saveData();
}

document.getElementById("add-task").addEventListener("click", addTask);

listContainer.addEventListener("click", function (event) {
    if (event.target.tagName === "LI") {
        event.target.classList.toggle("checked");
        saveData();
    } else if (event.target.tagName === "SPAN") {
        event.target.parentElement.remove();
        saveData();
    }
});

function saveData() {
    localStorage.setItem("data", listContainer.innerHTML);
}

function showTask() {
    const stored = document.createElement("template");
    stored.innerHTML = localStorage.getItem("data") ?? "";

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
