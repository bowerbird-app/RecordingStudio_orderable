import { Controller } from "@hotwired/stimulus"

// FlatPack saves the modal order. The 0.5 modal moves to document.body, so the
// saved event never reaches this element. Listen on window, then reload.
export default class extends Controller {
  connect() {
    this.refresh = this.refresh.bind(this)
    window.addEventListener("flat-pack--table-sortable:saved", this.refresh)
  }

  disconnect() {
    window.removeEventListener("flat-pack--table-sortable:saved", this.refresh)
  }

  refresh(event) {
    if (!event.target?.closest?.("#reorder-pages-modal")) return

    if (window.Turbo) {
      window.Turbo.visit(window.location.href, { action: "replace" })
    } else {
      window.location.reload()
    }
  }
}
