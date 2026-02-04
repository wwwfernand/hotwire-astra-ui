import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "backdrop", "body"]
  static values = {
    title: String,
    size: { type: String, default: "md" },
    backdropClose: { type: Boolean, default: true }
  }

  connect() {
    this.buildModal()
    this.animateIn()
    document.body.style.overflow = "hidden"
  }

  disconnect() {
    document.body.style.overflow = "auto"
  }

  buildModal() {
    const originalContent = this.element.innerHTML

    this.element.innerHTML = `
      <div class="astra-modal-backdrop" data-astra-ui-shell-target="backdrop" data-action="click->astra-ui-shell#backdropClick">
        <div class="astra-modal-container astra-modal-size-${this.sizeValue}" data-astra-ui-shell-target="container" data-action="click->astra-ui-shell#stopPropagation">
          <div class="astra-header">
            <h3>${this.titleValue || ""}</h3>
            <button type="button" data-action="astra-ui-shell#close" style="cursor:pointer;border:none;background:none;font-size:1.5rem;">&times;</button>
          </div>
          <div class="astra-body" data-astra-ui-shell-target="body">
            ${originalContent}
          </div>
        </div>
      </div>
    `
  }

  animateIn() {
    requestAnimationFrame(() => {
      this.backdropTarget.classList.add("astra-enter-active")
      this.containerTarget.classList.add("astra-enter-active")
    })
  }

  backdropClick(e) {
    if (!this.backdropCloseValue) return
    if (e.target === this.backdropTarget) this.close()
  }

  stopPropagation(e) {
    e.stopPropagation()
  }

  async close() {
    this.backdropTarget.classList.remove("astra-enter-active")
    this.containerTarget.classList.remove("astra-enter-active")
    await new Promise(res => setTimeout(res, 300))

    const frame = this.element.closest("turbo-frame")
    if (frame) {
      frame.src = null
      frame.innerHTML = ""
    } else {
      this.element.innerHTML = ""
    }
  }
}
