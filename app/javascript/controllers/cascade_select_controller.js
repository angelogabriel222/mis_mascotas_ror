import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["breedSelect"]
  static values = { url: String }

  connect() {
    this.updateBreeds()
  }

  updateBreeds() {
    const animalTypeId = this.element.value
    if (!animalTypeId) {
      this.breedSelectTarget.innerHTML = '<option value="">Selecciona una raza</option>'
      return
    }

    const url = this.urlValue.replace('ID', animalTypeId)
    fetch(url)
      .then(response => response.json())
      .then(data => {
        const options = data.map(breed => `<option value="${breed.id}">${breed.name}</option>`)
        this.breedSelectTarget.innerHTML = '<option value="">Selecciona una raza</option>' + options.join('')
      })
  }
}
