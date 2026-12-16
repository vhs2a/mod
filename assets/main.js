// Small reveal effect; the page remains fully readable without JavaScript.
const observer = new IntersectionObserver(entries => {
  for (const entry of entries) {
    if (entry.isIntersecting) {
      entry.target.classList.add("is-visible");
      observer.unobserve(entry.target);
    }
  }
}, { threshold: 0.12 });
document.querySelectorAll(".feature-card,.level,.intro-content,.progress-head,.install-steps").forEach(el => {
  el.classList.add("reveal");
  observer.observe(el);
});
