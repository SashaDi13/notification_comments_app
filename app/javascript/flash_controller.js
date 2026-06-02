import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
    connect() {
        this.element.dataset.action = "animationend->flash#animated"

        setTimeout(() => {
            this.element.classList.remove('!right-1', 'animate-show');
            this.element.classList.add('animate-hide');
        }, 5000);
    }

    animated(e) {
        if (e.animationName === 'hide') {
            this.element.remove();
        } else if (e.animationName === 'show') {
            this.element.classList.add('!inset-x-0.5', 'sm:!right-1', 'sm:!left-auto');
        }
    }

    hideFlash(e) {
        this.element.remove();
    }
}