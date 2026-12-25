/* ============================================================================
   BUAD 405 — Shared 12-Tutorial Registry & Cross-Tutorial Navigation
   To publish a new tutorial HTML:
     1. Drop the file into docs/tutorials/tutorial-XX.html
     2. Flip `live: true` below — the Hub & every tutorial switcher update automatically!
   After showing the Demo to the Doctor:
     Set SHOW_DOCTOR_DEMO = false and delete demo/ + docs/demo/.
   ============================================================================ */

window.BUAD405 = {
  SHOW_DOCTOR_DEMO: true,
  REPO_URL: 'https://github.com/naeemamr/BUAD405-Applied-Econometrics',
  TUTORIALS: [
    { num: '01', id: 't01', title: 'Intro & Descriptive Foundations', subtitle: 'Data types, distributions, sampling & exploring economic data', env: 'R · Posit.Cloud', file: 'tutorials/tutorial-01.html', live: false },
    { num: '02', id: 't02', title: 'Linear Regression (OLS & Diagnostics)', subtitle: 'Slopes, level-log units, HC1 robust SEs, Cook’s D & OVB', env: 'R · Posit.Cloud', file: 'tutorials/tutorial-02.html', live: false },
    { num: '03', id: 't03', title: 'Logistic Regression', subtitle: 'Binary outcomes, log-odds, predicted probabilities & cutoffs', env: 'R · Posit.Cloud', file: 'tutorials/tutorial-03.html', live: false },
    { num: '04', id: 't04', title: 'Multivariate Data Analysis', subtitle: 'Correlation structures, multiple outcomes & data preparation', env: 'R · Posit.Cloud', file: 'tutorials/tutorial-04.html', live: false },
    { num: '05', id: 't05', title: 'Generalized Linear Models (GLMs)', subtitle: 'Model families, link functions & count outcomes', env: 'R · Posit.Cloud', file: 'tutorials/tutorial-05.html', live: false },
    { num: '06', id: 't06', title: 'Principal Component Analysis (PCA)', subtitle: 'Standardization, scree plots, loadings & variance explained', env: 'R / Colab', file: 'tutorials/tutorial-06.html', live: false },
    { num: '07', id: 't07', title: 'Cluster Analysis', subtitle: 'Distance measures, hierarchical clustering & K-means profiling', env: 'R / Colab', file: 'tutorials/tutorial-07.html', live: false },
    { num: '08', id: 't08', title: 'Factor Analysis', subtitle: 'Latent constructs, factor loadings, rotation & survey items', env: 'R · Posit.Cloud', file: 'tutorials/tutorial-08.html', live: false },
    { num: '09', id: 't09', title: 'Structural Equation Models (SEM)', subtitle: 'Measurement models, path diagrams, mediation & model fit', env: 'R · Posit.Cloud', file: 'tutorials/tutorial-09.html', live: false },
    { num: '10', id: 't10', title: 'Time-Series Analysis I (EGX 30)', subtitle: 'Time ordering, trends, seasonality, stationarity & ACF', env: 'R / Colab', file: 'tutorials/tutorial-10.html', live: false },
    { num: '11', id: 't11', title: 'Time-Series Analysis II', subtitle: 'Dynamic models, forecasting & accuracy evaluation', env: 'R / Colab', file: 'tutorials/tutorial-11.html', live: false },
    { num: '12', id: 't12', title: 'Quantitative Text Analysis (QTA) & Integration', subtitle: 'Turning economic & policy text into data + course synthesis', env: 'R / Colab', file: 'tutorials/tutorial-12.html', live: false }
  ],

  /* Mount a shared "Jump to Any Tutorial" drawer accessible from EVERY HTML page */
  initDrawer(rootPrefix, currentId) {
    const style = document.createElement('style');
    style.textContent = `
      #buad-nav-overlay {
        position: fixed; inset: 0; background: rgba(22,24,29,0.42);
        backdrop-filter: blur(4px); z-index: 400; display: none;
      }
      #buad-nav-overlay.open { display: block; }
      #buad-nav-drawer {
        position: fixed; top: 0; left: 0; bottom: 0; width: min(360px, 90vw);
        background: #ffffff; z-index: 410; box-shadow: 12px 0 40px rgba(22,24,29,0.18);
        transform: translateX(-102%); transition: transform 0.22s ease;
        display: flex; flex-direction: column; font-family: 'Assistant', -apple-system, sans-serif;
      }
      #buad-nav-drawer.open { transform: translateX(0); }
      .bnd-head {
        padding: 1.1rem 1.25rem; background: #fff3f8; border-bottom: 1px solid #ecd9e3;
        display: flex; justify-content: space-between; align-items: center;
      }
      .bnd-body { padding: 0.9rem 1rem 1.5rem; overflow-y: auto; flex: 1; display: grid; gap: 0.45rem; align-content: start; }
      .bnd-link {
        display: flex; align-items: center; justify-content: space-between; gap: 0.65rem;
        padding: 0.62rem 0.8rem; border-radius: 10px; text-decoration: none;
        border: 1px solid #f0e4eb; color: #16181d; transition: all 0.14s ease;
      }
      .bnd-link:hover { border-color: #d90677; background: #fff3f8; }
      .bnd-link.current { border-color: #d90677; background: #fff3f8; font-weight: 700; }
      .bnd-link.locked { opacity: 0.55; cursor: default; pointer-events: none; background: #fafafa; }
      .bnd-num { font-family: 'JetBrains Mono', monospace; font-size: 0.74rem; font-weight: 700; color: #d90677; width: 26px; flex-shrink: 0; }
      .bnd-pill { font-family: 'JetBrains Mono', monospace; font-size: 0.68rem; padding: 0.12rem 0.45rem; border-radius: 999px; background: #f3f4f6; color: #6b7280; flex-shrink: 0; }
      .bnd-pill.live { background: #ffe4f0; color: #a8045c; font-weight: 700; }
      .bnd-close { background: #ffffff; border: 1px solid #ecd9e3; color: #a8045c; width: 30px; height: 30px; border-radius: 8px; font-size: 1.15rem; font-weight: 700; cursor: pointer; }
    `;
    document.head.appendChild(style);

    const overlay = document.createElement('div');
    overlay.id = 'buad-nav-overlay';
    const drawer = document.createElement('aside');
    drawer.id = 'buad-nav-drawer';
    drawer.setAttribute('aria-label', 'All 12 Tutorials Navigation');

    let itemsHtml = `
      <a class="bnd-link ${currentId === 'hub' ? 'current' : ''}" href="${rootPrefix}index.html">
        <span><strong>All 12 Tutorials Hub</strong></span>
        <span class="bnd-pill live">HUB</span>
      </a>
      <a class="bnd-link ${currentId === 'tutor' ? 'current' : ''}" href="${rootPrefix}tutor.html">
        <span><strong>Socratic AI Tutor Setup</strong></span>
        <span class="bnd-pill live">AI</span>
      </a>
    `;

    if (this.SHOW_DOCTOR_DEMO) {
      itemsHtml += `
        <a class="bnd-link ${currentId === 'demo' ? 'current' : ''}" href="${rootPrefix}demo/linear-regression.html" style="border-style:dashed;">
          <span><span class="bnd-num">★</span> <strong>Linear Regression Demo</strong></span>
          <span class="bnd-pill live">PREVIEW</span>
        </a>
      `;
    }

    itemsHtml += `<div style="font-family:'JetBrains Mono',monospace;font-size:0.7rem;color:#7c8492;text-transform:uppercase;letter-spacing:0.06em;margin:0.5rem 0 0.15rem 0.25rem;">12 Course Tutorials</div>`;

    this.TUTORIALS.forEach(t => {
      const cls = `bnd-link ${t.live ? '' : 'locked'} ${currentId === t.id ? 'current' : ''}`;
      const href = t.live ? `${rootPrefix}${t.file}` : '#';
      itemsHtml += `
        <a class="${cls}" href="${href}">
          <span style="display:flex;align-items:baseline;gap:0.45rem;font-size:0.9rem;">
            <span class="bnd-num">${t.num}</span>
            <span>${t.title}</span>
          </span>
          <span class="bnd-pill ${t.live ? 'live' : ''}">${t.live ? 'LIVE' : 'SOON'}</span>
        </a>
      `;
    });

    drawer.innerHTML = `
      <div class="bnd-head">
        <div>
          <div style="font-family:'JetBrains Mono',monospace;font-size:0.72rem;font-weight:700;color:#d90677;letter-spacing:0.06em;">BUAD 405</div>
          <div style="font-weight:700;font-size:1.05rem;">Jump Between Tutorials</div>
        </div>
        <button class="bnd-close" id="bnd-close-btn" type="button" aria-label="Close menu">×</button>
      </div>
      <div class="bnd-body">${itemsHtml}</div>
    `;

    document.body.appendChild(overlay);
    document.body.appendChild(drawer);

    const open = () => { overlay.classList.add('open'); drawer.classList.add('open'); };
    const close = () => { overlay.classList.remove('open'); drawer.classList.remove('open'); };
    overlay.addEventListener('click', close);
    document.getElementById('bnd-close-btn').addEventListener('click', close);
    document.querySelectorAll('[data-open-tutorials]').forEach(btn => btn.addEventListener('click', open));
  }
};
