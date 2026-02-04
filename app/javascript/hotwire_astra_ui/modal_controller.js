import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "backdrop"]
  static values = {
    backdropClose: { type: Boolean, default: true },
    returnFocus: String
  }

  connect() {
    this.previouslyFocused = document.activeElement
    this.handleKeydown = this.handleKeydown.bind(this)
    document.addEventListener("keydown", this.handleKeydown)

    this.adjustZIndex()
    this.animateIn()
    this.lockScroll()
    this.focusFirst()
  }

  disconnect() {
    document.removeEventListener("keydown", this.handleKeydown)
    this.restoreFocus()
  }

  adjustZIndex() {
    // Check how many modals are currently open
    const openModals = this.openModals().length
    if (openModals > 1) {
      // Offset the Z-index so the new one is on top
      const baseZ = parseInt(getComputedStyle(document.documentElement).getPropertyValue('--astra-modal-z')) || 1000
      this.element.style.zIndex = baseZ + (openModals * 10)
    }
  }

  lockScroll() {
    if (this.openModals().length === 1) {
      document.body.style.overflow = "hidden"
    }
  }

  animateIn() {
    this.backdropTarget.classList.add("astra-backdrop-enter")

    requestAnimationFrame(() => {
      this.containerTarget.classList.add("astra-enter-active")
      this.backdropTarget.classList.add("astra-backdrop-enter-active")
    })
  }

  async close(e = null) {
    if (e) e.preventDefault()
    if (!this.isTopmost()) return
    
    this.containerTarget.classList.remove("astra-enter-active")
    this.backdropTarget.classList.remove("astra-backdrop-enter-active")

    await new Promise(res => setTimeout(res, this.transitionDurationMs()))

    // Important: Only clear the specific frame this modal lives in
    const frame = this.element.closest("turbo-frame")
    frame.src = null
    frame.innerHTML = ""
    
    // Only restore scrolling if this was the last modal
    if (this.openModals().length === 0) {
      document.body.style.overflow = "auto"
    }
  }

  backdropClick(e) {
    if (!this.backdropCloseValue) return
    if (e.target === this.backdropTarget) {
      this.close(e)
    }
  }

  stopPropagation(e) {
    e.stopPropagation()
  }

  handleKeydown(e) {
    if (!this.isTopmost()) return

    if (e.key === "Escape") {
      e.preventDefault()
      this.close()
      return
    }

    if (e.key === "Tab") {
      this.trapFocus(e)
    }
  }

  isTopmost() {
    const modals = this.openModals()
    return modals.length > 0 && modals[modals.length - 1] === this.backdropTarget
  }

  openModals() {
    return Array.from(document.querySelectorAll('.astra-modal-backdrop'))
  }

  focusableElements() {
    return Array.from(
      this.containerTarget.querySelectorAll(
        'a[href], button:not([disabled]), textarea:not([disabled]), input:not([disabled]), select:not([disabled]), [tabindex]:not([tabindex="-1"])'
      )
    )
  }

  focusFirst() {
    const focusables = this.focusableElements()
    if (focusables.length > 0) {
      focusables[0].focus()
    } else {
      this.containerTarget.focus()
    }
  }

  trapFocus(e) {
    const focusables = this.focusableElements()
    if (focusables.length === 0) {
      e.preventDefault()
      this.containerTarget.focus()
      return
    }

    const first = focusables[0]
    const last = focusables[focusables.length - 1]

    if (e.shiftKey && document.activeElement === first) {
      e.preventDefault()
      last.focus()
    } else if (!e.shiftKey && document.activeElement === last) {
      e.preventDefault()
      first.focus()
    }
  }

  restoreFocus() {
    if (this.hasReturnFocusValue) {
      const target = document.querySelector(this.returnFocusValue)
      if (target && target.focus) {
        target.focus()
        return
      }
    }

    if (this.previouslyFocused && this.previouslyFocused.focus) {
      this.previouslyFocused.focus()
    }
  }

  transitionDurationMs() {
    const raw = getComputedStyle(document.documentElement).getPropertyValue('--astra-transition-duration').trim()
    if (raw.endsWith("ms")) return parseFloat(raw)
    if (raw.endsWith("s")) return parseFloat(raw) * 1000
    const parsed = parseFloat(raw)
    return Number.isNaN(parsed) ? 300 : parsed
  }
}
