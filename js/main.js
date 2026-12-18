function renderProjects() {
  const grid = document.getElementById("projects-grid");
  if (!grid) return;

  grid.innerHTML = PROJECTS.map((project) => {
    const badge = project.status
      ? `<span class="project-badge" data-status="${project.status}">${project.status}</span>`
      : "";
    const liveLink = project.liveUrl
      ? `<a href="${project.liveUrl}" target="_blank" rel="noopener noreferrer" aria-label="Live demo" title="Live demo">&#8599;</a>`
      : "";
    const repoLink = project.repoUrl
      ? `<a href="${project.repoUrl}" target="_blank" rel="noopener noreferrer" aria-label="Source code" title="Source code">&#123;&#47;&#125;</a>`
      : "";
    const tags = (project.tags || [])
      .map((tag) => `<li>${tag}</li>`)
      .join("");

    return `
      <article class="project-card">
        <div class="project-top">
          <span class="project-folder">&#9679;</span>
          <div class="project-links">${repoLink}${liveLink}</div>
        </div>
        <h4>${project.title}${badge}</h4>
        <p>${project.description}</p>
        <ul class="project-tags">${tags}</ul>
      </article>
    `;
  }).join("");
}

function setupNavToggle() {
  const toggle = document.getElementById("nav-toggle");
  const links = document.getElementById("nav-links");
  if (!toggle || !links) return;

  toggle.addEventListener("click", () => {
    const open = links.classList.toggle("open");
    toggle.setAttribute("aria-expanded", String(open));
  });

  links.querySelectorAll("a").forEach((link) =>
    link.addEventListener("click", () => {
      links.classList.remove("open");
      toggle.setAttribute("aria-expanded", "false");
    })
  );
}

function setYear() {
  const el = document.getElementById("year");
  if (el) el.textContent = new Date().getFullYear();
}

document.addEventListener("DOMContentLoaded", () => {
  renderProjects();
  setupNavToggle();
  setYear();
});
