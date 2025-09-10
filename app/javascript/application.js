
import "@hotwired/turbo-rails"
import Rails from "@rails/ujs"
Rails.start()






document.addEventListener("turbo:load", function () {
  document.querySelectorAll("[id^=toggle-password-]").forEach(button => {
    const userId = button.id.split("toggle-password-")[1];
    const input = document.getElementById("password_" + userId);
    const eye = button.querySelector(".fa-eye");
    const eyeSlash = button.querySelector(".fa-eye-slash");

    button.addEventListener("click", function () {
      const isPassword = input.type === "password";
      input.type = isPassword ? "text" : "password";
      eye.classList.toggle("hidden", !isPassword);
      eyeSlash.classList.toggle("hidden", isPassword);
    });
  });
});
