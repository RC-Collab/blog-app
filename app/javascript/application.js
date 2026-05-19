// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
import * as bootstrap from "bootstrap"


const THEME_STORAGE_KEY = "blog-theme";

function preferredTheme() {
  const savedTheme = localStorage.getItem(THEME_STORAGE_KEY);

  if (savedTheme) {
    return savedTheme;
  }

  return window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
}

function applyTheme(theme) {
  const html = document.documentElement;
  const themeToggle = document.querySelector("[data-theme-toggle]");
  const themeIcon = themeToggle?.querySelector(".theme-toggle__icon");

  html.dataset.theme = theme;

  if (themeToggle && themeIcon) {
    const isDark = theme === "dark";
    themeIcon.textContent = isDark ? "☀" : "☾";
    themeToggle.setAttribute("aria-label", isDark ? "Switch to light mode" : "Switch to dark mode");
  }
}

function setupThemeToggle() {
  const themeToggle = document.querySelector("[data-theme-toggle]");

  applyTheme(preferredTheme());

  if (!themeToggle || themeToggle.dataset.ready === "true") {
    return;
  }

  themeToggle.dataset.ready = "true";
  themeToggle.addEventListener("click", () => {
    const nextTheme = document.documentElement.dataset.theme === "dark" ? "light" : "dark";
    localStorage.setItem(THEME_STORAGE_KEY, nextTheme);
    applyTheme(nextTheme);
  });
}

function setupScrollTop() {
  const scrollButton = document.querySelector("[data-scroll-top]");

  if (!scrollButton) {
    return;
  }

  const toggleVisibility = () => {
    scrollButton.classList.toggle("is-visible", window.scrollY > 300);
  };

  if (scrollButton.dataset.ready !== "true") {
    scrollButton.dataset.ready = "true";
    scrollButton.addEventListener("click", () => {
      window.scrollTo({ top: 0, behavior: "smooth" });
    });
  }

  toggleVisibility();
  window.removeEventListener("scroll", toggleVisibility);
  window.addEventListener("scroll", toggleVisibility, { passive: true });
}

function setupPasswordToggles() {
  document.querySelectorAll("[data-password-toggle]").forEach((toggle) => {
    if (toggle.dataset.ready === "true") {
      return;
    }

    toggle.dataset.ready = "true";
    toggle.addEventListener("click", () => {
      const passwordField = toggle.closest(".password-field");
      const input = passwordField?.querySelector("input");
      const icon = toggle.querySelector("i");

      if (!input) {
        return;
      }

      const shouldShow = input.type === "password";
      input.type = shouldShow ? "text" : "password";
      toggle.setAttribute("aria-label", shouldShow ? "Hide password" : "Show password");

      if (icon) {
        icon.className = shouldShow ? "bi bi-eye-slash" : "bi bi-eye";
      }
    });
  });
}

function setupAutoDismissAlerts() {
  document.querySelectorAll(".alert").forEach((alert) => {
    if (alert.dataset.autoDismissReady === "true") {
      return;
    }

    alert.dataset.autoDismissReady = "true";
    window.setTimeout(() => {
      const bootstrapAlert = bootstrap.Alert.getOrCreateInstance(alert);
      bootstrapAlert.close();
    }, 4500);
  });
}

function setupPostSwiper() {
  const swiperElement = document.querySelector("[data-post-swiper]");

  if (!swiperElement || swiperElement.dataset.ready === "true" || typeof window.Swiper === "undefined") {
    return;
  }

  swiperElement.dataset.ready = "true";
  const counter = document.querySelector("[data-image-counter]");
  const total = swiperElement.querySelectorAll(".swiper-slide").length;

  new window.Swiper(swiperElement, {
    slidesPerView: 1,
    loop: total > 1,
    navigation: {
      nextEl: ".swiper-button-next",
      prevEl: ".swiper-button-prev",
    },
    on: {
      slideChange(swiper) {
        if (counter) {
          counter.textContent = `Image ${swiper.realIndex + 1} of ${total}`;
        }
      },
    },
  });
}

function setupCommentFocus() {
  document.querySelectorAll("[data-focus-comment]").forEach((button) => {
    if (button.dataset.ready === "true") {
      return;
    }

    button.dataset.ready = "true";
    button.addEventListener("click", () => {
      document.querySelector("[data-comment-input]")?.focus();
    });
  });
}

document.addEventListener("turbo:load", () => {
  setupThemeToggle();
  setupScrollTop();
  setupPasswordToggles();
  setupAutoDismissAlerts();
  setupPostSwiper();
  setupCommentFocus();
});

document.addEventListener("DOMContentLoaded", () => {
  setupThemeToggle();
  setupScrollTop();
  setupPasswordToggles();
  setupAutoDismissAlerts();
  setupPostSwiper();
  setupCommentFocus();
});

import "trix"
import "@rails/actiontext"
