const stage = location.search.slice(1);
const field = document.querySelector("#input-box");
const addButton = document.querySelector("#add-task");
const rows = document.querySelector("#list-container");

function check(condition, description) {
    if (!condition) {
        throw new Error(description);
    }
}

function add(text) {
    field.value = text;
    addButton.click();
}

try {
    if (stage === "capture") {
        add("Review project notes");
        rows.firstElementChild.click();
        add("Prepare presentation slides");
    } else if (stage === "seed") {
        check(rows.children.length === 0, "empty first visit");
        check(document.documentElement.lang === "en", "page language");
        check(field.getAttribute("aria-label") === "Task description", "accessible input name");
        field.focus();
        check(document.activeElement === field && getComputedStyle(field).outlineStyle !== "none", "visible input focus");
        check(document.documentElement.scrollWidth <= innerWidth, "narrow viewport overflow");

        let alerted = false;
        window.alert = () => { alerted = true; };
        add("");
        check(alerted && rows.children.length === 0, "empty input validation");
        alerted = false;
        add("   ");
        check(alerted && rows.children.length === 0, "whitespace-only input validation");

        add("Review project notes");
        const toggle = rows.firstElementChild.querySelector(".task-toggle");
        toggle.focus();
        toggle.click();
        check(toggle.getAttribute("aria-pressed") === "true", "completed state is announced");
        add("<b>Prepare slides</b>");
        check(!rows.querySelector("b") && rows.children.length === 2, "literal task text");
    } else if (stage === "restore") {
        check(rows.children.length === 2, "reload restores both rows");
        check(rows.firstElementChild.classList.contains("checked"), "saved completion state");
        check(rows.lastElementChild.textContent === "<b>Prepare slides</b>×", "saved literal text");
        rows.firstElementChild.click();
        check(!rows.firstElementChild.classList.contains("checked"), "reopen task");
        rows.firstElementChild.querySelector(".task-remove").click();
        rows.firstElementChild.querySelector(".task-remove").click();
        check(rows.children.length === 0 && localStorage.getItem("data") === "", "delete tasks");
        localStorage.setItem("data", '<li class="Checked checked"><b>Old task</b><span>×</span></li>');
    } else if (stage === "legacy") {
        check(rows.children.length === 1, "legacy row restored");
        check(rows.firstElementChild.classList.contains("checked"), "legacy checked state");
        check(rows.firstElementChild.textContent === "Old task×" && !rows.querySelector("b"), "legacy text normalized");
        const originalSetItem = Storage.prototype.setItem;
        try {
            Storage.prototype.setItem = () => { throw new Error("test storage unavailable"); };
            add("This tab only");
            check(rows.lastElementChild.querySelector(".task-toggle").textContent === "This tab only", "list works without saving");
            check(document.getElementById("storage-status").textContent.includes("may be lost"), "storage failure announced");
        } finally {
            Storage.prototype.setItem = originalSetItem;
        }
    }

    parent.postMessage({ stage, result: "PASS" }, "*");
} catch (error) {
    parent.postMessage({ stage, result: error.message }, "*");
}
