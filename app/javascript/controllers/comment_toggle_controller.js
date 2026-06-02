import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["content"]

    connect() {
        this.expanded = false
    }

    toggle(event) {
        event.preventDefault();
        this.expanded = !this.expanded

        if (this.expanded) {
            this.contentTarget.classList.remove("hidden")
            event.target.textContent = "Hide comment"
        } else {
            this.contentTarget.classList.add("hidden")
            event.target.textContent = "View comment"
        }
    }
}