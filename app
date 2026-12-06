
/* STARKSTELLAR — ANALYSIS DESIGN SYSTEM */

body:has(#page-comparisons.active) {
    background: #f5f4f0;
}

#page-comparisons {
    --analysis-ink: #202a2c;
    --analysis-muted: #697873;
    --analysis-line: #dddfd8;
    --analysis-accent: #526a65;

    max-width: 1120px;
    margin: 0 auto;
    padding: 26px 32px 36px;
    color: var(--analysis-ink);
}

#page-comparisons [hidden] {
    display: none !important;
}

.analysis-workspace {
    width: 100%;
    min-width: 0;
}

/* Editorial introduction */

.analysis-intro {
    min-height: 112px;
    position: relative;
    overflow: hidden;
    isolation: isolate;
    display: flex;
    align-items: center;
}

.analysis-intro::before {
    content: "";
    position: absolute;
    z-index: -1;
    inset: 0 0 0 40%;
    background:
        linear-gradient(
            90deg,
            #f5f4f0,
            #f5f4f045 65%,
            #f5f4f015
        ),
        url("./intelligence-data/v35/after.png")
        center 45% / cover;
    filter: grayscale(1);
    opacity: .27;
    pointer-events: none;
    mask-image: linear-gradient(
        to left, #000, transparent
    );
}

.analysis-intro-copy {
    position: relative;
    z-index: 1;
}

.analysis-intro h1 {
    font-size: clamp(36px, 4vw, 52px);
    font-weight: 500;
    letter-spacing: -.055em;
    line-height: 1.05;
    margin: 0 0 12px;
}

.analysis-intro p {
    color: var(--analysis-muted);
    font-size: 14px;
    margin: 0;
}

/* Navigation */

.analysis-tabs {
    display: flex;
    align-items: center;
    gap: 28px;
    border-bottom: 1px solid var(--analysis-line);
    margin: 5px 0 20px;
}

.analysis-tab {
    position: relative;
    appearance: none;
    background: transparent;
    border: 0;
    padding: 12px 1px;
    font-size: 13px;
    font-weight: 500;
    color: var(--analysis-muted);
    cursor: pointer;
}

.analysis-tab.active {
    color: var(--analysis-ink);
    font-weight: 600;
}

.analysis-tab.active::after {
    content: "";
    position: absolute;
    height: 2px;
    left: 0;
    right: 0;
    bottom: -1px;
    background: #36534e;
}

/* Main upload surfaces */

#page-comparisons .stellar-analysis-form {
    display: grid;
    gap: 14px;
    margin: 0;
}

.analysis-observations {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 16px;
}

.analysis-observation,
.analysis-boundary {
    background: #ffffff;
    border: 1px solid var(--analysis-line);
    border-radius: 12px;
    min-width: 0;
    padding: 20px;
    box-sizing: border-box;
}

.analysis-card-heading,
.analysis-boundary h2 {
    font-size: 17px;
    font-weight: 600;
    letter-spacing: -.025em;
    margin: 0 0 15px;
}

/* Upload state */

.analysis-upload-group {
    position: relative;
    min-width: 0;
}

#page-comparisons .analysis-dropzone {
    position: relative;
    overflow: hidden;
    min-height: 138px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 11px;

    padding: 18px;
    border: 1px dashed #c5cec5;
    border-radius: 9px;
    background: #f8f9f6;
    text-align: center;
    cursor: pointer;
    box-sizing: border-box;

    transition:
        background .2s ease,
        border-color .2s ease;
}

#page-comparisons .analysis-dropzone:hover,
#page-comparisons .analysis-dropzone.drag-active {
    background: #edf2ed;
    border-color: #526a65;
}

#page-comparisons .analysis-dropzone.has-file {
    background: #eef3ef;
    border-style: solid;
    border-color: #b5c5bb;
    padding-right: 38px;
}

#page-comparisons .analysis-dropzone.invalid-file {
    border-color: #bc685b;
}

.analysis-upload-icon {
    display: grid;
    place-items: center;
    width: 45px;
    height: 45px;
    color: var(--analysis-accent);
}

.analysis-upload-copy {
    display: grid;
    gap: 6px;
    min-width: 0;
    max-width: 100%;
}

.analysis-filename {
    color: #263c39;
    font-weight: 550;
    font-size: 13px;
    overflow-wrap: anywhere;
}

.analysis-filemeta {
    font-size: 11px;
    font-weight: 400;
    color: var(--analysis-muted);
}

#page-comparisons input.analysis-native-file {
    position: absolute;
    inset: 0;
    opacity: 0;
    width: 100%;
    height: 100%;
    cursor: pointer;
    padding: 0;
    margin: 0;
}

.analysis-dropzone:focus-within {
    outline: 2px solid #78968a;
    outline-offset: 3px;
}

.analysis-clear-file {
    position: absolute;
    top: 9px;
    right: 9px;
    width: 27px;
    height: 27px;
    display: grid;
    place-items: center;
    z-index: 2;
    border: 1px solid #d2dbd3;
    background: #fff;
    color: #526a65;
    border-radius: 6px;
    cursor: pointer;
}

.analysis-file-error {
    display: block;
    color: #9b4137;
    font-size: 11px;
    line-height: 1.4;
}

.analysis-file-error:not(:empty) {
    margin-top: 6px;
}

/* Acquisition dates */

#page-comparisons .analysis-date-label {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    margin-top: 14px;
    font-size: 12px;
    font-weight: 400;
    color: var(--analysis-muted);
}

#page-comparisons .analysis-date-label input {
    width: auto;
    min-width: 0;
    max-width: 100%;
    padding: 8px 10px;
    background: #fff;
    border: 1px solid #dce1d9;
    border-radius: 7px;
    font-size: 12px;
    color: var(--analysis-ink);
}

/* Geographic boundary */

.analysis-boundary {
    display: grid;
    grid-template-columns: 1fr 1.2fr;
    align-items: center;
    gap: 20px;
    padding: 15px 20px;
}

.analysis-boundary h2 {
    margin-bottom: 5px;
}

.analysis-boundary-heading p {
    color: var(--analysis-muted);
    font-size: 12px;
    margin: 0;
}

#page-comparisons .analysis-boundary .analysis-dropzone {
    flex-direction: row;
    justify-content: flex-start;
    text-align: left;
    min-height: 70px;
    padding: 11px 15px;
}

#page-comparisons .analysis-boundary
.analysis-dropzone.has-file {
    padding-right: 38px;
}

/* Advanced configuration */

#page-comparisons .analysis-advanced {
    margin: 0;
    padding: 0;
    border: 0;
}

#page-comparisons .analysis-advanced > summary {
    list-style: none;
    display: flex;
    align-items: center;
    gap: 9px;
    color: var(--analysis-accent);
    font-weight: 500;
    font-size: 13px;
    padding: 12px 2px;
    cursor: pointer;
}

.analysis-advanced summary::-webkit-details-marker {
    display: none;
}

.analysis-advanced > summary span {
    flex: 1;
}

.analysis-advanced > summary::after {
    content: "";
    width: 7px;
    height: 7px;
    border-right: 1.5px solid currentColor;
    border-bottom: 1.5px solid currentColor;
    transform: rotate(45deg);
    margin-right: 6px;
    transition: transform .2s ease;
}

.analysis-advanced[open] > summary::after {
    transform: rotate(225deg);
}

#page-comparisons .analysis-advanced .field-help {
    background: #eaece6;
    padding: 13px;
    color: #52645b;
    font-size: 11px;
    line-height: 1.6;
    border-radius: 8px;
}

/* Primary action */

.analysis-action {
    background: #202a2c;
    border-radius: 11px;
    padding: 17px 21px;

    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
}

.analysis-engine {
    display: grid;
    gap: 6px;
    min-width: 0;
}

.analysis-engine strong {
    color: #f2f5f3;
    font-size: 14px;
    font-weight: 500;
}

.analysis-engine small {
    color: #afbfba;
    font-size: 11px;
    line-height: 1.5;
}

.analysis-action.inputs-ready .analysis-engine small {
    color: #a8d4b8;
}

#page-comparisons .analysis-run-button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 14px;
    background: #ffffff;
    color: #202a2c;
    border: 0;
    border-radius: 8px;
    padding: 12px 20px;
    font-size: 13px;
    font-weight: 600;
    box-shadow: none;
    transition: background .2s ease;
}

#page-comparisons .analysis-run-button:hover {
    background: #dce6df;
}

#page-comparisons .analysis-run-button:disabled {
    opacity: .5;
    cursor: wait;
}

.analysis-process-status {
    font-size: 12px;
    line-height: 1.5;
    white-space: pre-wrap;
    color: #526a65;
}

.analysis-process-status:empty {
    display: none;
}

/* Actual analysis history */

.analysis-history-view {
    padding: 8px 0 20px;
}

.analysis-history-view h2 {
    font-size: 18px;
    font-weight: 500;
    letter-spacing: -.02em;
    margin: 0 0 18px;
}

#page-comparisons #recentRuns {
    display: grid;
    gap: 10px;
    margin: 0;
}

#page-comparisons #recentRuns a {
    display: grid;
    grid-template-columns: 1fr auto;
    gap: 7px;
    align-items: center;
    background: #fff;
    color: #202a2c;
    border: 1px solid var(--analysis-line);
    border-radius: 10px;
    padding: 19px 20px;
    text-decoration: none;
    transition:
        background .2s,
        border-color .2s;
}

#page-comparisons #recentRuns a:hover {
    background: #f9faf7;
    border-color: #9aafa3;
}

#page-comparisons #recentRuns strong {
    font-size: 14px;
    font-weight: 550;
}

#page-comparisons #recentRuns small {
    grid-column: 1;
    color: var(--analysis-muted);
    font-size: 12px;
}

#page-comparisons #recentRuns a > span {
    grid-column: 2;
    grid-row: 1 / 3;
    font-size: 20px;
    color: var(--analysis-accent);
}

/* Accessibility */

#page-comparisons button:focus-visible,
#page-comparisons summary:focus-visible,
#page-comparisons a:focus-visible {
    outline: 2px solid #78968a;
    outline-offset: 3px;
}

@media(max-width: 700px) {
    #page-comparisons {
        padding: 16px 16px 80px;
    }

    .analysis-intro {
        min-height: 100px;
    }

    .analysis-observations,
    .analysis-boundary {
        grid-template-columns: 1fr;
        gap: 12px;
    }

    .analysis-observation,
    .analysis-boundary {
        padding: 16px;
    }

    #page-comparisons .analysis-dropzone {
        min-height: 115px;
    }

    .analysis-action {
        flex-wrap: wrap;
        padding: 17px;
    }

    #page-comparisons .analysis-run-button {
        width: 100%;
    }
}

@media(prefers-reduced-motion: reduce) {
    #page-comparisons * {
        transition: none !important;
        animation: none !important;
    }
}


/* STARKSTELLAR — ANALYSIS WORKSPACE */

(function () {
    'use strict';

    function mountAnalysis() {
        const page = document.getElementById(
            'page-comparisons'
        );

        const form = document.getElementById(
            'importForm'
        );

        const history = document.getElementById(
            'recentRuns'
        );

        if (!page || !form || !history) return;
        if (page.dataset.analysisMounted) return;

        // Preserve the existing backend form contract.

        const fields = {
            before: form.elements.namedItem('before'),
            after: form.elements.namedItem('after'),
            boundary: form.elements.namedItem('boundary'),
            dateBefore: form.elements.namedItem('period_1'),
            dateAfter: form.elements.namedItem('period_2')
        };

        const submit = form.querySelector(
            'button[type="submit"]'
        );

        const status = document.getElementById(
            'importStatus'
        );

        const advanced = form.querySelector('details');
        const requirements = form.querySelector('.field-help');

        if (
            Object.values(fields).some(x => !x) ||
            !submit || !status
        ) {
            console.error(
                'Analysis redesign: original fields missing.'
            );
            return;
        }

        page.dataset.analysisMounted = 'true';

        const paths = {
            image: '<rect x="3" y="3" width="18" height="18" rx="2"/><circle cx="8.5" cy="8.5" r="1.5"/><path d="m3 17 6-6 4 4 3-3 5 5"/>',
            upload: '<path d="M12 16V3m-5 5 5-5 5 5M4 15v5h16v-5"/>',
            boundary: '<path d="m12 3 9 7-4 11H6L3 10Z"/><circle cx="12" cy="3" r="1"/><circle cx="21" cy="10" r="1"/><circle cx="6" cy="21" r="1"/>',
            settings: '<path d="M4 6h16M4 12h16M4 18h16"/><circle cx="9" cy="6" r="2" fill="currentColor"/><circle cx="15" cy="12" r="2" fill="currentColor"/><circle cx="9" cy="18" r="2" fill="currentColor"/>',
            arrow: '<path d="M4 12h16m-6-6 6 6-6 6"/>',
            check: '<path d="m5 12 4 4L19 6"/>',
            close: '<path d="m6 6 12 12M18 6 6 18"/>',
            clock: '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>'
        };

        function icon(name, size = 20) {
            return `<svg width="${size}" height="${size}"
                viewBox="0 0 24 24" fill="none"
                stroke="currentColor" stroke-width="1.5"
                stroke-linecap="round"
                stroke-linejoin="round"
                aria-hidden="true">${paths[name]}</svg>`;
        }

        function el(tag, className, text) {
            const node = document.createElement(tag);
            if (className) node.className = className;
            if (text) node.textContent = text;
            return node;
        }

        function fileSize(bytes) {
            if (bytes >= 1048576) {
                return (bytes / 1048576).toFixed(1) + ' MiB';
            }
            return (bytes / 1024).toFixed(1) + ' KiB';
        }

        // Main workspace structure.

        const workspace = el('div', 'analysis-workspace');

        const hero = el('div', 'analysis-intro');

        hero.innerHTML = `
            <div class="analysis-intro-copy">
                <h1>Analysis</h1>
                <p>A new perspective on change.</p>
            </div>
        `;

        const tabs = el('div', 'analysis-tabs');
        tabs.setAttribute('role', 'tablist');
        tabs.setAttribute('aria-label', 'Analysis views');

        const newTab = el(
            'button', 'analysis-tab active', 'New analysis'
        );

        const historyTab = el(
            'button', 'analysis-tab', 'History'
        );

        newTab.type = historyTab.type = 'button';

        newTab.id = 'analysisNewTab';
        historyTab.id = 'analysisHistoryTab';

        const newView = el('div', 'analysis-new-view');
        const historyView = el('div', 'analysis-history-view');

        newView.id = 'analysisNewView';
        historyView.id = 'analysisHistoryView';

        newView.setAttribute('role', 'tabpanel');
        historyView.setAttribute('role', 'tabpanel');

        newView.setAttribute(
            'aria-labelledby', newTab.id
        );

        historyView.setAttribute(
            'aria-labelledby', historyTab.id
        );

        for (const [tab, view] of [
            [newTab, newView],
            [historyTab, historyView]
        ]) {
            tab.setAttribute('role', 'tab');
            tab.setAttribute('aria-controls', view.id);
        }

        tabs.append(newTab, historyTab);

        // Real upload controls using existing file inputs.

        function makeUpload(input, type, title, description) {
            const group = el('div', 'analysis-upload-group');
            const zone = el('label', 'analysis-dropzone');

            const symbol = el('span', 'analysis-upload-icon');
            symbol.innerHTML = icon(type, 28);

            const copy = el('span', 'analysis-upload-copy');
            const name = el(
                'strong', 'analysis-filename', title
            );

            const meta = el(
                'small', 'analysis-filemeta', description
            );

            copy.append(name, meta);

            input.classList.add('analysis-native-file');
            input.setAttribute('aria-label', title);

            zone.append(symbol, copy, input);

            const clear = el('button', 'analysis-clear-file');
            clear.type = 'button';
            clear.innerHTML = icon('close', 15);
            clear.setAttribute('aria-label', 'Remove ' + title);
            clear.title = 'Remove file';
            clear.hidden = true;

            const error = el('small', 'analysis-file-error');
            error.setAttribute('aria-live', 'polite');

            function validExtension(file) {
                if (!file) return true;

                const extensions = input.accept
                    .split(',')
                    .map(x => x.trim().toLowerCase())
                    .filter(x => x.startsWith('.'));

                return !extensions.length ||
                    extensions.some(ext =>
                        file.name.toLowerCase().endsWith(ext)
                    );
            }

            function update() {
                const file = input.files[0];
                const valid = validExtension(file);

                name.textContent = file ? file.name : title;

                meta.textContent = file
                    ? fileSize(file.size) + ' · Selected'
                    : description;

                zone.classList.toggle(
                    'has-file', Boolean(file)
                );

                zone.classList.toggle(
                    'invalid-file', !valid
                );

                clear.hidden = !file;

                input.setCustomValidity(
                    valid ? '' : 'Unsupported file format.'
                );

                error.textContent = valid
                    ? ''
                    : 'Please select a supported file format.';

                symbol.innerHTML = icon(
                    file && valid ? 'check' : type, 28
                );
            }

            input.addEventListener('change', update);

            clear.onclick = () => {
                input.value = '';
                input.dispatchEvent(
                    new Event('change', {bubbles: true})
                );
            };

            zone.addEventListener('dragover', event => {
                event.preventDefault();
                zone.classList.add('drag-active');
            });

            zone.addEventListener('dragleave', () => {
                zone.classList.remove('drag-active');
            });

            zone.addEventListener('drop', event => {
                event.preventDefault();
                zone.classList.remove('drag-active');

                const files = event.dataTransfer.files;

                if (!files.length) return;

                if (files.length !== 1) {
                    error.textContent =
                        'Select one file for this field.';
                    return;
                }

                if (!validExtension(files[0])) {
                    error.textContent =
                        'Unsupported file format.';
                    return;
                }

                try {
                    const transfer = new DataTransfer();
                    transfer.items.add(files[0]);
                    input.files = transfer.files;

                    input.dispatchEvent(
                        new Event('change', {bubbles: true})
                    );

                } catch {
                    error.textContent =
                        'Use the file picker in this browser.';
                }
            });

            group.append(zone, clear, error);
            update();

            return group;
        }

        function observationCard(title, input, date) {
            const card = el('section', 'analysis-observation');

            const heading = el(
                'h2', 'analysis-card-heading', title
            );

            const upload = makeUpload(
                input,
                'image',
                'Upload imagery',
                'GeoTIFF · 6 bands'
            );

            const dateLabel = el(
                'label', 'analysis-date-label'
            );

            dateLabel.append(
                el('span', '', 'Acquisition date'),
                date
            );

            card.append(heading, upload, dateLabel);
            return card;
        }

        const observations = el(
            'div', 'analysis-observations'
        );

        observations.append(
            observationCard(
                'Before', fields.before, fields.dateBefore
            ),
            observationCard(
                'After', fields.after, fields.dateAfter
            )
        );

        const boundary = el(
            'section', 'analysis-boundary'
        );

        const boundaryHeading = el(
            'div', 'analysis-boundary-heading'
        );

        boundaryHeading.innerHTML = `
            <h2>Area of interest</h2>
            <p>Define the observation boundary.</p>
        `;

        boundary.append(
            boundaryHeading,
            makeUpload(
                fields.boundary,
                'boundary',
                'Upload boundary',
                'GeoJSON or GeoPackage'
            )
        );

        // Keep the existing mask inputs and requirements.

        const settings = advanced ||
            document.createElement('details');

        settings.classList.add('analysis-advanced');

        let summary = settings.querySelector('summary');

        if (!summary) {
            summary = document.createElement('summary');
            settings.prepend(summary);
        }

        summary.innerHTML =
            icon('settings', 17) +
            '<span>Advanced settings</span>';

        if (requirements) settings.append(requirements);

        // Compact action deck.

        const action = el('div', 'analysis-action');

        const engine = el('div', 'analysis-engine');

        engine.innerHTML = `
            <strong>V0 · Mathematical analysis</strong>
            <small id="analysisReadiness"
                   aria-live="polite">
                Awaiting required inputs
            </small>
        `;

        submit.classList.add('analysis-run-button');
        submit.innerHTML = 'Run analysis ' + icon('arrow', 17);

        status.classList.add('analysis-process-status');

        action.append(engine, submit);

        // Move existing elements rather than creating
        // replacement backend fields or event handlers.

        form.replaceChildren(
            observations,
            boundary,
            settings,
            action,
            status
        );

        form.classList.add('stellar-analysis-form');
        newView.append(form);

        // Use the original dynamically populated run history.

        const historyTitle = el(
            'h2', '', 'Previous analyses'
        );

        historyView.append(historyTitle, history);

        workspace.append(
            hero, tabs, newView, historyView
        );

        page.replaceChildren(workspace);

        // Real tab navigation with keyboard support.

        function showHistory(enabled) {
            newView.hidden = enabled;
            historyView.hidden = !enabled;

            newTab.classList.toggle('active', !enabled);
            historyTab.classList.toggle('active', enabled);

            newTab.setAttribute(
                'aria-selected', String(!enabled)
            );

            historyTab.setAttribute(
                'aria-selected', String(enabled)
            );

            newTab.tabIndex = enabled ? -1 : 0;
            historyTab.tabIndex = enabled ? 0 : -1;
        }

        newTab.onclick = () => showHistory(false);
        historyTab.onclick = () => showHistory(true);

        tabs.addEventListener('keydown', event => {
            if (![
                'ArrowLeft', 'ArrowRight', 'Home', 'End'
            ].includes(event.key)) return;

            event.preventDefault();

            const show =
                event.key === 'End' ||
                (event.key !== 'Home' &&
                 document.activeElement === newTab);

            showHistory(show);
            (show ? historyTab : newTab).focus();
        });

        showHistory(false);

        // Check actual client-side input readiness.
        // Geographic validation remains server-side.

        function updateReadiness() {
            const before = fields.dateBefore.value;
            const after = fields.dateAfter.value;

            const wrongOrder =
                before && after && after <= before;

            fields.dateAfter.setCustomValidity(
                wrongOrder
                    ? 'After date must follow the before date.'
                    : ''
            );

            const inputs = Array.from(form.elements)
                .filter(x => x.tagName === 'INPUT');

            const missing = inputs.filter(
                x => x.required && !x.value
            );

            const invalid = inputs.some(
                x => x.validity && x.validity.customError
            );

            const ready = document.getElementById(
                'analysisReadiness'
            );

            if (!ready) return;

            if (invalid) {
                ready.textContent =
                    'Check file formats and observation dates';
            } else if (missing.length) {
                ready.textContent =
                    'Awaiting required inputs';
            } else {
                ready.textContent =
                    'Inputs selected · Server validation pending';
            }

            action.classList.toggle(
                'inputs-ready',
                !invalid && missing.length === 0
            );
        }

        form.addEventListener('input', updateReadiness);
        form.addEventListener('change', updateReadiness);

        updateReadiness();

        console.info(
            'Starkstellar Analysis workspace ready.'
        );
    }

    if (document.readyState === 'loading') {
        document.addEventListener(
            'DOMContentLoaded', mountAnalysis, {once: true}
        );
    } else {
        mountAnalysis();
    }
})();

const $ = id => document.getElementById(id);
const canvas = $('mapCanvas'), ctx = canvas.getContext('2d');
const state = {sites:[], outlines:[], byId:new Map(), selected:null, visible:100, filter:'all', query:'', allPolygons:false,
  before:new Image(), after:new Image(), width:2359,height:2234, scale:1, offsetX:0,offsetY:0, fitDone:false, compare:.5,
  dragging:false, dragX:0,dragY:0, moved:false};
/* STARKSTELLAR_V40 */
const intelligenceMode = !new URLSearchParams(location.search).get('run') && new URLSearchParams(location.search).get('engine') !== 'v0';
const categories = {
 construction_candidate:['Construction','#ef695c'],
 agricultural_change:['Agriculture','#49c887'],
 unresolved_change:['Unresolved','#efc450'],
 conflicting_evidence:['Conflicting','#bb98e8']
};
const layers=new Set(['construction_candidate','conflicting_evidence']);
const layerVisible=s=>!intelligenceMode||layers.has(s.experimental_class);
const className=s=>categories[s.experimental_class]?.[0]||'Requires review';
state.period1='2023-08-17';state.period2='2025-08-16';
const fmt = n => Math.round(n).toLocaleString('en-US');
const escapeHtml = s => String(s).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));

function resize() {
  const w = canvas.clientWidth;
  const h = canvas.clientHeight;
  const dpi = window.devicePixelRatio || 1;

  if (!w || !h) return;

  const oldW = state.viewportWidth || w;
  const oldH = state.viewportHeight || h;

  if (state.fitDone) {
    const cx = (oldW / 2 - state.offsetX) / state.scale;
    const cy = (oldH / 2 - state.offsetY) / state.scale;

    state.offsetX = w / 2 - cx * state.scale;
    state.offsetY = h / 2 - cy * state.scale;
  }

  state.viewportWidth = w;
  state.viewportHeight = h;

  canvas.width = Math.round(w * dpi);
  canvas.height = Math.round(h * dpi);

  if (!state.fitDone) fit();
  else render();
}

function fit() {
  const w=canvas.clientWidth,h=canvas.clientHeight;
  if(!w || !h){
    state.fitDone=false;
    return;
  }
  state.scale=Math.min(w/state.width,h/state.height)*.99;
  state.offsetX=(w-state.width*state.scale)/2; state.offsetY=(h-state.height*state.scale)/2;
  state.fitDone=true; render();
}
function geometryPath(geometry) {
  const path=new Path2D();
  const polygons=geometry.type==='Polygon'?[geometry.coordinates]:geometry.coordinates;
  for (const rings of polygons) for (const ring of rings) {
    if (!ring.length) continue;
    path.moveTo(ring[0][0],ring[0][1]);
    for (let i=1;i<ring.length;i++) path.lineTo(ring[i][0],ring[i][1]);
    path.closePath();
  }
  return path;
}

/* STELLAR_PRECISION_INSPECTION */

const stellarBoundsCache = new WeakMap();

function candidateBounds(site) {
  if (!site || !site.geometry) return null;

  if (stellarBoundsCache.has(site)) {
    return stellarBoundsCache.get(site);
  }

  let minX = Infinity, minY = Infinity;
  let maxX = -Infinity, maxY = -Infinity;

  function walk(node) {
    if (!Array.isArray(node)) return;

    if (typeof node[0] === 'number' &&
        typeof node[1] === 'number') {

      if (!Number.isFinite(node[0]) ||
          !Number.isFinite(node[1])) return;

      minX = Math.min(minX, node[0]);
      minY = Math.min(minY, node[1]);
      maxX = Math.max(maxX, node[0]);
      maxY = Math.max(maxY, node[1]);

    } else {
      node.forEach(walk);
    }
  }

  walk(site.geometry.coordinates);

  if (!Number.isFinite(minX)) return null;

  const bounds = {
    minX, minY, maxX, maxY,
    width: Math.max(1, maxX - minX),
    height: Math.max(1, maxY - minY),
    cx: (minX + maxX) / 2,
    cy: (minY + maxY) / 2
  };

  stellarBoundsCache.set(site, bounds);
  return bounds;
}

function drawSelectedCandidate() {
  const site = state.byId.get(state.selected);

  if (!site || !site.path) return;

  /* STELLAR_SELECTION_COLOR */

  const selectionColor = intelligenceMode
    ? (categories[site.experimental_class]?.[1]
       || '#efc450')
    : (site.farm_context ? '#49c887' : '#efb452');



  const b = candidateBounds(site);
  if (!b) return;

  const dpi = window.devicePixelRatio || 1;
  const scale = state.scale;
  const w = canvas.clientWidth;
  const h = canvas.clientHeight;

  ctx.save();

  // Exact candidate geometry, not an approximate marker.
  ctx.setTransform(
    dpi * scale, 0, 0, dpi * scale,
    dpi * state.offsetX,
    dpi * state.offsetY
  );

  ctx.lineJoin = 'round';
  ctx.fillStyle = selectionColor + '40';
  ctx.fill(site.path, 'evenodd');

  // Dark casing improves visibility on bright imagery.
  ctx.strokeStyle = 'rgba(10,16,18,.9)';
  ctx.lineWidth = 6 / scale;
  ctx.stroke(site.path);

  ctx.strokeStyle = selectionColor;
  ctx.lineWidth = 2.7 / scale;
  ctx.stroke(site.path);

  // Screen-space annotation.
  ctx.setTransform(dpi, 0, 0, dpi, 0, 0);

  const x = b.cx * scale + state.offsetX;
  const y = b.cy * scale + state.offsetY;

  const hw = Math.max(23, b.width * scale / 2 + 13);
  const hh = Math.max(23, b.height * scale / 2 + 13);

  const l = x - hw, r = x + hw;
  const t = y - hh, bottom = y + hh;

  if (r < 0 || l > w || bottom < 0 || t > h) {
    ctx.restore();
    return;
  }

  const corner = 12;

  ctx.beginPath();

  ctx.moveTo(l, t + corner);
  ctx.lineTo(l, t);
  ctx.lineTo(l + corner, t);

  ctx.moveTo(r - corner, t);
  ctx.lineTo(r, t);
  ctx.lineTo(r, t + corner);

  ctx.moveTo(l, bottom - corner);
  ctx.lineTo(l, bottom);
  ctx.lineTo(l + corner, bottom);

  ctx.moveTo(r - corner, bottom);
  ctx.lineTo(r, bottom);
  ctx.lineTo(r, bottom - corner);

  ctx.strokeStyle = '#10191d';
  ctx.lineWidth = 4;
  ctx.stroke();

  ctx.strokeStyle = '#ffffff';
  ctx.lineWidth = 1.6;
  ctx.stroke();

  // Readable identifier, attached to selected geometry.
  ctx.font = '600 13px -apple-system, sans-serif';

  const label = site.site_id;
  const labelW = ctx.measureText(label).width + 28;
  const labelH = 30;

  const lx = Math.max(
    6, Math.min(w - labelW - 6, x - labelW / 2)
  );

  let ly = t - labelH - 12;
  if (ly < 6) ly = bottom + 12;
  if (ly + labelH > h - 6) ly = h - labelH - 6;

  ctx.fillStyle = 'rgba(17,27,30,.94)';
  ctx.beginPath();
  ctx.roundRect(lx, ly, labelW, labelH, 6);
  ctx.fill();

  ctx.strokeStyle = selectionColor;
  ctx.lineWidth = 1;
  ctx.stroke();

  ctx.fillStyle = '#ffffff';
  ctx.textAlign = 'center';
  ctx.textBaseline = 'middle';
  ctx.fillText(label, lx + labelW / 2, ly + labelH / 2);

  ctx.restore();
}


/* STELLAR_OVERLAY_ENGINE */

const overlaySettings = {
    intensity: 50,
    mode: 'combined',
    isolate: false
};

function drawOutlines() {
    ctx.save();
    ctx.lineJoin = 'round';

    const strength = overlaySettings.intensity / 100;

    if (strength <= 0) {
        ctx.restore();
        return;
    }

    const focused =
        state.byId.has(state.selected);

    const dim =
        focused && overlaySettings.isolate
        ? (.45 + .55 * strength) : 1;

    const candidates = intelligenceMode
        ? state.outlines
        : state.outlines.slice(
            0,
            state.allPolygons
                ? state.outlines.length
                : 100
        );

    const mode = overlaySettings.mode;

    const palette = {
        construction_candidate: '#ef695c',
        agricultural_change: '#49c887',
        unresolved_change: '#efc450',
        conflicting_evidence: '#bb98e8'
    };

    const view = {
        left: -state.offsetX / state.scale,
        top: -state.offsetY / state.scale,
        right: (
            canvas.clientWidth - state.offsetX
        ) / state.scale,
        bottom: (
            canvas.clientHeight - state.offsetY
        ) / state.scale
    };

    for (const site of candidates) {
        if (site.site_id === state.selected) continue;
        if (!layerVisible(site) || !site.path) continue;

        // Skip geometries outside the current viewport.
        const b = candidateBounds(site);

        if (b && (
            b.maxX < view.left ||
            b.minX > view.right ||
            b.maxY < view.top ||
            b.minY > view.bottom
        )) continue;

        const color = intelligenceMode
            ? palette[site.experimental_class] ||
              '#efc450'
            : site.farm_context
                ? '#49c887'
                : '#efb452';

        if (mode !== 'outline') {
            ctx.globalAlpha = strength * dim *
                (mode === 'fill' ? 1 : .82);

            ctx.fillStyle = color;
            ctx.fill(site.path, 'evenodd');
        }

        if (mode !== 'fill') {
            // Dark casing preserves contrast on
            // bright and visually complex imagery.
            ctx.globalAlpha = strength * dim * .75;
            ctx.strokeStyle = '#101719';
            ctx.lineWidth = 4.5 / state.scale;
            ctx.stroke(site.path);

            ctx.globalAlpha = strength * dim;
            ctx.strokeStyle = color;
            ctx.lineWidth = 2.4 / state.scale;
            ctx.stroke(site.path);
        }
    }

    ctx.restore();
}

function render(){
  const dpi=window.devicePixelRatio||1,w=canvas.clientWidth,h=canvas.clientHeight;
  ctx.setTransform(dpi,0,0,dpi,0,0);ctx.clearRect(0,0,w,h);
  ctx.fillStyle='#202a2c';ctx.fillRect(0,0,w,h);
  ctx.setTransform(dpi*state.scale,0,0,dpi*state.scale,dpi*state.offsetX,dpi*state.offsetY);
  if(state.after.complete&&state.after.naturalWidth) ctx.drawImage(state.after,0,0);
  ctx.save();
  const split=w*state.compare;
  ctx.setTransform(dpi,0,0,dpi,0,0);
  ctx.beginPath();ctx.rect(0,0,split,h);ctx.clip();
  ctx.setTransform(dpi*state.scale,0,0,dpi*state.scale,dpi*state.offsetX,dpi*state.offsetY);
  if(state.before.complete&&state.before.naturalWidth) ctx.drawImage(state.before,0,0);
  ctx.restore();
  drawOutlines();
  ctx.setTransform(dpi,0,0,dpi,0,0);
  ctx.fillStyle='#fff';ctx.fillRect(split-1,0,2,h);
  ctx.fillStyle='#2f6948';ctx.beginPath();ctx.arc(split,h*.82,13,0,Math.PI*2);ctx.fill();
  ctx.fillStyle='#fff';ctx.font='bold 15px sans-serif';
ctx.fillText('↔',split-9,h*.82+5);

  drawSelectedCandidate();

}
function filtered(){
  if(intelligenceMode)return state.sites.filter(s=>(state.filter==='all'||s.experimental_class===state.filter)&&(!state.query||s.site_id.toLowerCase().includes(state.query)));
return state.sites.filter(s=>(state.filter==='all'||(state.filter==='farm')===s.farm_context)&&
  (!state.query||s.site_id.toLowerCase().includes(state.query)));}
function list(){
  const matches=filtered(), shown=matches.slice(0,state.visible);
  $('queueCaption').textContent=`Showing ${fmt(shown.length)} of ${fmt(matches.length)}`;
  $('siteList').innerHTML=shown.map(s=>`<button class="site-row ${s.site_id===state.selected?'active':''}" data-site="${s.site_id}">
    <div class="row-top"><strong>${escapeHtml(s.site_id)}</strong><span>#${s.priority_rank}</span></div>
    <div class="row-bottom"><span>${fmt(s.area_m2)} m²</span><span class="${s.farm_context?'risk':''}">${intelligenceMode?escapeHtml(className(s)):s.farm_context?'Crop risk':'Review change'}</span></div></button>`).join('');
  $('loadMore').hidden=shown.length>=matches.length;
}
function zoomTo(site) {
  const w = canvas.clientWidth;
  const h = canvas.clientHeight;

  if (!w || !h || !site) return;

  const b = candidateBounds(site);
  if (!b) return;

  const fitScale = Math.min(
    w / state.width,
    h / state.height
  ) * .93;

  const contextWidth = Math.max(100, b.width * 3.2);
  const contextHeight = Math.max(100, b.height * 3.2);

  const targetScale = Math.min(
    w / contextWidth,
    h / contextHeight,
    8
  );

  state.scale = Math.max(fitScale, targetScale);

  state.offsetX = w / 2 - b.cx * state.scale;
  state.offsetY = h / 2 - b.cy * state.scale;

  state.viewportWidth = w;
  state.viewportHeight = h;
  state.fitDone = true;

  render();
}

function crop(img,element,x,y){
  const c=$(element),dc=c.getContext('2d');c.width=250;c.height=200;
  if(img.complete&&img.naturalWidth){const size=220, sx=Math.max(0,Math.min(img.naturalWidth-size,x-size/2)),
    sy=Math.max(0,Math.min(img.naturalHeight-size,y-size/2));dc.drawImage(img,sx,sy,size,size,0,0,c.width,c.height);}
}
function detail(site){
  const outline=state.byId.get(site.site_id);
  $('detailContent').innerHTML=`<span class="eyebrow">PRIORITY #${site.priority_rank}</span>
    <h2>${escapeHtml(site.site_id)}</h2><span class="status">${intelligenceMode?escapeHtml(className(site)):'Requires review'}</span>
    ${intelligenceMode?`<div class="v40-evidence"><strong>Classification scores</strong><p>Construction: ${Number(site.construction_score).toFixed(3)} · Agriculture: ${Number(site.agriculture_score).toFixed(3)}</p><small>Uncalibrated scores; not verified probabilities or legal findings.</small></div>`:''}
    <div class="evidence-images"><div><canvas id="cropBefore"></canvas><small>${escapeHtml(site.period_1)} · Before</small></div>
    <div><canvas id="cropAfter"></canvas><small>${escapeHtml(site.period_2)} · After</small></div></div>
    <div class="facts"><div class="fact"><small>Approximate area</small><strong>${fmt(site.area_m2)} m²</strong></div>
      <div class="fact"><small>Location</small><strong>${Number(site.lat).toFixed(4)}°, ${Number(site.lon).toFixed(4)}°</strong></div></div>

    <div class="detail-section">
      <h3>External reference</h3>
      ${Number.isFinite(Number(site.lat)) &&
        Number.isFinite(Number(site.lon)) &&
        site.lat != null && site.lon != null
        ? `<a class="primary-button"
             href="https://www.google.com/maps/search/?api=1&amp;query=${encodeURIComponent(site.lat+','+site.lon)}"
             target="_blank" rel="noopener noreferrer">
             Open in Google Maps ↗
           </a>`
        : '<p>Coordinates unavailable.</p>'}
      <p>Supplementary visual context, not proof of construction date or legal status.</p>
    </div>
    <div class="detail-section"><h3>Why this site is ranked</h3><p>${escapeHtml(site.priority_reason)}</p></div>
    <div class="detail-section"><h3>Observed evidence</h3><p>${escapeHtml(site.evidence_note)}</p></div>
    <div class="detail-section caution">${intelligenceMode?'Experimental classification only. Compare imagery and verify independently.':site.farm_context?'Possible cultivation pattern. Compare the original imagery before treating this as construction.':'Satellite evidence shows physical change only. Check original imagery and field records before any decision.'}</div>
    <details class="review-notes"><summary>Record a team visual observation</summary><form id="annotationForm"><label>Visual label<select name="label" required><option value="">Choose a label</option><option value="possible_construction">Possible construction</option><option value="agricultural_change">Agricultural change</option><option value="uncertain">Uncertain</option></select></label><label>Image-based note<textarea name="note" maxlength="2000" placeholder="Describe what you can see in the two images"></textarea></label><button class="primary-button" type="submit">Save observation</button><p id="annotationStatus" role="status"></p></form><small>This is a visual observation, not field verification or a training result.</small></details>`;
  if(outline){crop(state.before,'cropBefore',outline.x,outline.y);crop(state.after,'cropAfter',outline.x,outline.y);}
  document.querySelector('.detail-panel').classList.add('open');
  if(intelligenceMode){document.querySelector('.review-notes').innerHTML='<summary>Inspection records</summary><p>Operational recording is not yet enabled for V3.5. Research Studio remains separate.</p>';}
  else{$('annotationForm').onsubmit=saveAnnotation;loadAnnotation(site.site_id);}
}
function select(id, move=true){
  const site=state.sites.find(s=>s.site_id===id);if(!site)return;
  if(intelligenceMode){layers.add(site.experimental_class);const el=document.querySelector(`[data-v40-layer="${site.experimental_class}"]`);if(el)el.checked=true;}

state.selected = id;
detail(site);

requestAnimationFrame(() => {
  if (state.selected !== id) return;

  resize();

  const outline = state.byId.get(id);

  if (move && outline) zoomTo(outline);
  else render();
});

  $('queuePanel').classList.remove('mobile-open');
  list();render();
}
function pointInRing(x,y,ring){let inside=false;for(let i=0,j=ring.length-1;i<ring.length;j=i++){
  const xi=ring[i][0],yi=ring[i][1],xj=ring[j][0],yj=ring[j][1];
  if(((yi>y)!==(yj>y))&&x<(xj-xi)*(y-yi)/(yj-yi)+xi)inside=!inside;
}return inside;}
function hit(site,x,y){if(!layerVisible(site))return false;const polys=site.geometry.type==='Polygon'?[site.geometry.coordinates]:site.geometry.coordinates;
  return polys.some(rings=>rings.length&&pointInRing(x,y,rings[0])&&!rings.slice(1).some(r=>pointInRing(x,y,r)));}
function zoom(factor,px=canvas.clientWidth/2,py=canvas.clientHeight/2){
  const x=(px-state.offsetX)/state.scale,y=(py-state.offsetY)/state.scale;
  state.scale=Math.max(.08,Math.min(8,state.scale*factor));state.offsetX=px-x*state.scale;state.offsetY=py-y*state.scale;render();
}
const runId=new URLSearchParams(location.search).get('run')||'pilot';
const dateText=d=>{const [y,m,day]=d.split('-').map(Number);return new Intl.DateTimeFormat('en-GB',{day:'numeric',month:'short',year:'numeric'}).format(new Date(y,m-1,day));};
function navigate(page){
  if (typeof window.stellarBeforeNavigation === 'function') {
    window.stellarBeforeNavigation(page);
  }

  if(page==='studio')window.mountResearchStudio();
  if(!['overview','review','comparisons','results','studio'].includes(page))page='overview';
  document.querySelectorAll('.page').forEach(el=>el.classList.toggle('active',el.id==='page-'+page));
  document.querySelectorAll('[data-page]').forEach(el=>el.classList.toggle('active',el.dataset.page===page));
  if(location.hash!=='#'+page)history.replaceState(null,'',location.pathname+location.search+'#'+page);
  if(page==='review'){
    requestAnimationFrame(()=>{
      requestAnimationFrame(()=>{
        state.fitDone=false;
        resize();
        const selected=state.byId.get(state.selected);
        if(selected) zoomTo(selected);
      });
    });
  }
}
async function loadAnnotation(site){
  try{
    const response=await fetch('/api/annotations?run='+encodeURIComponent(runId)+'&site='+encodeURIComponent(site));
    if(!response.ok)return;
    const item=await response.json();
    if(state.selected!==site || !item.label)return;
    $('annotationForm').elements.label.value=item.label;
    $('annotationForm').elements.note.value=item.note||'';
    $('annotationStatus').textContent='Saved '+new Date(item.saved_at).toLocaleString()+'.';
    $('annotationForm').parentElement.open=true;
  }catch(error){console.warn(error);}
}
async function saveAnnotation(event){
  event.preventDefault();
  const form=event.currentTarget,button=form.querySelector('button');
  button.disabled=true;$('annotationStatus').textContent='Saving…';
  try{
    const res=await fetch('/api/annotations',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({
      run:runId,site_id:state.selected,label:form.elements.label.value,note:form.elements.note.value
    })});
    const item=await res.json();if(!res.ok)throw Error(item.error||'Could not save');
    $('annotationStatus').textContent='Saved visual observation locally.';
  }catch(error){$('annotationStatus').textContent=error.message;}
  button.disabled=false;
}
function preview(){
  const c=$('overviewCanvas'),rect=c.getBoundingClientRect(),dpi=devicePixelRatio||1;
  if(!rect.width||!rect.height)return;
  c.width=Math.round(rect.width*dpi);c.height=Math.round(rect.height*dpi);
  const context=c.getContext('2d');context.setTransform(dpi,0,0,dpi,0,0);
  const w=rect.width,h=rect.height,scale=Math.min(w/state.width,h/state.height);
  const x=(w-state.width*scale)/2,y=(h-state.height*scale)/2;
  context.fillStyle='#e8eee9';context.fillRect(0,0,w,h);
  context.drawImage(state.after,x,y,state.width*scale,state.height*scale);
  context.save();context.beginPath();context.rect(0,0,w/2,h);context.clip();
  context.drawImage(state.before,x,y,state.width*scale,state.height*scale);context.restore();
  context.fillStyle='white';context.fillRect(w/2-1,0,2,h);
  context.fillStyle='#245541';context.beginPath();context.arc(w/2,h/2,17,0,Math.PI*2);context.fill();
  context.fillStyle='white';context.font='bold 16px sans-serif';context.fillText('↔',w/2-10,h/2+5);
}
async function recentRuns(){
  try{
    const response=await fetch('/api/runs');const data=await response.json();
    const runs=[{id:'pilot',period_1:'2023-08-17',period_2:'2025-08-16'},...(data.runs||[])];
    $('recentRuns').innerHTML=runs.map(r=>`<a href="?run=${r.id==='pilot'?'':escapeHtml(r.id)}#review"><strong>${r.id==='pilot'?'New Tashkent pilot':'Comparison '+escapeHtml(r.id)}</strong><small>${dateText(r.period_1)} → ${dateText(r.period_2)}</small><span>→</span></a>`).join('');
  }catch(error){$('recentRuns').textContent='Run history is unavailable.';}
}
function bind(){
  const on = (id, event, callback) => {
    const element = $(id);
    if(element) element.addEventListener(event, callback);
  };

  document.querySelectorAll('[data-page]').forEach(el => {
    el.addEventListener('click', event => {
      event.preventDefault();
      navigate(el.dataset.page);
      if(el.dataset.page === 'overview' &&
         state.before.naturalWidth &&
         state.after.naturalWidth) preview();
    });
  });

  on('startReview', 'click', e => {
    e.preventDefault();
    navigate('review');
  });

  on('viewQueue', 'click', e => {
    e.preventDefault();
    navigate('review');
  });

  on('closeDetail', 'click', () => {
    $('detailPanel').classList.remove('open');
  });

  on('mobileQueue', 'click', () => {
    $('queuePanel').classList.toggle('mobile-open');
  });

  const toggleQueue = () => {
    const panel = $('queuePanel');

    if(window.innerWidth <= 700){
      panel.hidden = false;
      panel.classList.remove('collapsed');
      panel.classList.toggle('mobile-open');
    }else{
      panel.hidden = false;
      panel.classList.toggle('collapsed');
    }

    requestAnimationFrame(resize);
  };

  on('toggleQueue', 'click', toggleQueue);

  on('collapseQueue', 'click', () => {
    if(window.innerWidth <= 700){
      $('queuePanel').classList.remove('mobile-open');
    }else{
      $('queuePanel').classList.add('collapsed');
    }
    requestAnimationFrame(resize);
  });

  on('focusSite', 'click', () => {
    const site = state.byId.get(state.selected);
    if(site) zoomTo(site);
  });

  window.addEventListener('resize', () => {
    if(state.before.naturalWidth &&
       state.after.naturalWidth) preview();
  });

  window.addEventListener('hashchange', () => {
    navigate(location.hash.slice(1));
    if(state.before.naturalWidth &&
       state.after.naturalWidth) preview();
  });

  $('siteList').onclick=e=>{const row=e.target.closest('[data-site]');if(row)select(row.dataset.site);};
  $('search').oninput=e=>{state.query=e.target.value.toLowerCase().trim();state.visible=100;list();};
  $('filter').onchange=e=>{state.filter=e.target.value;state.visible=100;list();};
  $('loadMore').onclick=()=>{state.visible+=100;list();};
  $('compare').oninput=e=>{state.compare=Number(e.target.value)/100;$('compareValue').textContent=e.target.value+'%';render();};
  $('allPolygons').onchange=e=>{state.allPolygons=e.target.checked;render();};
  $('zoomIn').onclick=()=>zoom(1.4);$('zoomOut').onclick=()=>zoom(1/1.4);$('resetView').onclick=fit;
  $('importForm').onsubmit=importImages;
  canvas.addEventListener('wheel',e=>{e.preventDefault();const r=canvas.getBoundingClientRect();zoom(e.deltaY<0?1.12:1/1.12,e.clientX-r.left,e.clientY-r.top);},{passive:false});
  canvas.addEventListener('pointerdown',e=>{state.dragging=true;state.moved=false;state.dragX=e.clientX;state.dragY=e.clientY;canvas.setPointerCapture(e.pointerId);canvas.parentElement.classList.add('dragging');});
  canvas.addEventListener('pointermove',e=>{if(!state.dragging)return;const dx=e.clientX-state.dragX,dy=e.clientY-state.dragY;
    if(Math.abs(dx)+Math.abs(dy)>2)state.moved=true;state.offsetX+=dx;state.offsetY+=dy;state.dragX=e.clientX;state.dragY=e.clientY;render();});
  canvas.addEventListener('pointerup',e=>{state.dragging=false;canvas.parentElement.classList.remove('dragging');
    if(state.moved)return;const r=canvas.getBoundingClientRect(),x=(e.clientX-r.left-state.offsetX)/state.scale,y=(e.clientY-r.top-state.offsetY)/state.scale;

const candidates = intelligenceMode || state.allPolygons
  ? state.outlines
  : state.outlines.slice(0,100);

    for(let i=candidates.length-1;i>=0;i--)if(hit(candidates[i],x,y)){select(candidates[i].site_id,false);break;}});
  window.addEventListener('resize',resize);
}
async function importImages(event){
  event.preventDefault();
  const form=event.currentTarget,submit=form.querySelector('[type=submit]');
  const data=new FormData(form);
  for(const name of ['scl_before','scl_after'])if(!data.get(name)?.name)data.delete(name);
  submit.disabled=true;$('importStatus').textContent='Uploading and checking the image pair…';
  try{
    const response=await fetch('/api/import',{method:'POST',body:data});
    const job=await response.json();if(!response.ok)throw new Error(job.error||'Upload failed');
    $('importStatus').textContent='Processing imagery. This may take a few minutes…';
    for(let attempt=0;attempt<900;attempt++){
      await new Promise(resolve=>setTimeout(resolve,1000));
      const status=await fetch('/api/status?id='+encodeURIComponent(job.run_id)).then(r=>r.json());
      if(status.state==='ready'){location.search='?run='+job.run_id;return;}
      if(status.state==='error')throw new Error(status.message||'Processing failed');
    }
    throw new Error('Processing timed out. Check the local server output.');
  }catch(error){$('importStatus').textContent=error.message;submit.disabled=false;}
}

async function configureV40(base){
  const bar=document.createElement('div');bar.className='v40-bar';
  bar.innerHTML=intelligenceMode?'<strong>V3.5 · Experimental intelligence</strong><a href="?engine=v0#overview">View V0 baseline</a>':'<strong>V0 · Mathematical analysis</strong><a href="./index.html#overview">View V3.5 intelligence</a>';
  $('page-overview').prepend(bar);
  const provenance=$('page-results').querySelector('.results-grid .content-card h3');
  if(provenance?.nextElementSibling)provenance.nextElementSibling.textContent=intelligenceMode?'V3.5: mathematical and neural candidate generation, Gradient Boosting construction classifier and Logistic Regression agriculture classifier. Independent validation pending.':'V0 mathematical detector. V2 neural training and V3.5 classification are separate research experiments.';
  if(!intelligenceMode)return;
  const response=await fetch(base+'summary.json',{cache:'no-store'});if(!response.ok)throw Error('V3.5 summary unavailable');
  const summary=await response.json();if(summary.total_candidates!==state.sites.length)throw Error('V3.5 data mismatch');
  const metrics=document.createElement('div');metrics.className='v40-metrics';
  metrics.innerHTML=Object.entries(categories).map(([k,[label,color]])=>{const r=summary.classifications.find(x=>x.class===k);return `<button class="v40-card" data-v40-class="${k}" style="--category:${color}"><span>${label}</span><strong>${fmt(r.candidates)}</strong><small>${r.area_ha.toLocaleString('en-US',{maximumFractionDigits:2})} ha</small></button>`;}).join('');bar.after(metrics);
  $('filter').innerHTML='<option value="all">All classifications</option>'+Object.entries(categories).map(([k,[name]])=>`<option value="${k}">${name}</option>`).join('');
  const panel=document.createElement('div');panel.className='v40-layers';panel.innerHTML='<strong>Classification layers</strong>'+Object.entries(categories).map(([k,[name,color]])=>`<label><input type="checkbox" data-v40-layer="${k}" ${layers.has(k)?'checked':''}><i style="background:${color}"></i>${name}</label>`).join('');
  $('allPolygons').closest('label').style.display='none';document.querySelector('.compare-box').append(panel);
  panel.onchange=e=>{const k=e.target.dataset.v40Layer;if(!k)return;e.target.checked?layers.add(k):layers.delete(k);render();};
  metrics.onclick=e=>{const b=e.target.closest('[data-v40-class]');if(!b)return;state.filter=b.dataset.v40Class;state.query='';state.visible=100;$('filter').value=state.filter;$('search').value='';navigate('review');list();requestAnimationFrame(()=>{const first=filtered()[0];if(first)select(first.site_id);});};
  $('overviewDiagnostic').textContent='Pending';$('resultDiagnostic').textContent='Pending';
  $('overviewDiagnosticNote').textContent='Independent validation';$('resultDiagnosticNote').textContent='Independent validation';
  $('validationNote').textContent='Exploratory grouped cross-validation: construction F1 86.67%, agriculture F1 85.71%. Not independent accuracy.';
  $('validationStats').textContent='Independent evaluation pending.';
  $('validationDownload').hidden=true;$('annotationDownload').hidden=true;
  $('polygonsDownload').href='../research_evidence/experiments/v3/classification/v35_20261206_000835_645592/inference/classified_candidates.gpkg';
  $('summaryDownload').href=base+'classification_summary.csv';
  const area=state.sites.reduce((total,s)=>total+Number(s.area_m2),0)/10000;
  for(const id of ['overviewArea','resultArea'])$(id).textContent=area.toLocaleString('en-US',{maximumFractionDigits:2})+' ha';
}
async function main(){

  const set = (id, value) => {
    const el = $(id);
    if(el) el.textContent = value;
  };

  try {

    bind();
    navigate(location.hash.slice(1) || 'overview');
    recentRuns();

    const run = new URLSearchParams(location.search).get('run');

    if(run && !/^[a-f0-9]{12}$/.test(run)){
      throw new Error('Invalid run identifier');
    }

    const base = intelligenceMode ? './intelligence-data/v35/' : run ? '../runs/' + run + '/outputs/' : '../outputs/';

    async function load(name, type){
      const response = await fetch(base + name);
      if(!response.ok){
        throw new Error(name + ': HTTP ' + response.status);
      }
      return type === 'json'
        ? response.json()
        : response.text();
    }

    const [queue, geo, metrics] = await Promise.all([
      load('review_queue.json', 'json'),
      load('display_sites_pixels.json', 'json'),
      load('summary_metrics.csv', 'text')
    ]);

    if(!Array.isArray(queue) || !Array.isArray(geo.sites)){
      throw new Error('Invalid detection output structure');
    }

    state.sites = queue;
    state.width = geo.width;
    state.height = geo.height;

    state.outlines = geo.sites.map(s => ({
      ...s,
      path: geometryPath(s.geometry)
    }));

    state.byId = new Map(
      state.outlines.map(s => [s.site_id, s])
    );

    const values = Object.fromEntries(
      metrics.trim()
        .split(/\r?\n/)
        .slice(1)
        .map(line => line.split(',').slice(0, 2))
    );

    const area = Number(
      values.candidate_change_total_area_ha
    );

    for(const id of [
      'overviewCount', 'resultCount',
      'queueTotal', 'mobileQueueCount'
    ]) set(id, fmt(queue.length));

    for(const id of ['overviewArea', 'resultArea']){
      set(id, Number.isFinite(area)
        ? area.toLocaleString('en-US', {
            maximumFractionDigits: 2
          }) + ' ha'
        : 'Unavailable');
    }

    const diagnosticKeys = [
      ['supported_detections', 'Supported'],
      ['false_positives', 'False positives'],
      ['missed_changes', 'Missed'],
      ['correctly_unchanged', 'Unchanged'],
      ['uncertain_cases', 'Uncertain']
    ];

    const diagnosticCounts = diagnosticKeys.map(
      ([key]) => Number(values['diag_' + key])
    );

    const hasDiagnostics = !intelligenceMode && !run &&
      diagnosticCounts.every(Number.isFinite);

    const diagnosticTotal = diagnosticCounts.reduce(
      (sum, value) => sum + value, 0
    );

    set('overviewDiagnostic',
      hasDiagnostics ? diagnosticTotal : 'N/A');

    set('resultDiagnostic',
      hasDiagnostics ? diagnosticTotal : 'N/A');

    set('overviewDiagnosticNote',
      hasDiagnostics
        ? 'Exploratory reference points'
        : 'No reference data supplied');

    set('resultDiagnosticNote',
      hasDiagnostics
        ? 'Exploratory, not independent validation'
        : 'No accuracy estimate available');

    $('validationStats').innerHTML = hasDiagnostics
      ? diagnosticKeys.map(([key, label]) =>
          `<div><strong>${escapeHtml(values['diag_'+key])}</strong>
          <small>${escapeHtml(label)}</small></div>`
        ).join('')
      : '<p>No reference data supplied for this comparison.</p>';

    let period1 = queue[0]?.period_1;
    let period2 = queue[0]?.period_2;

    if(!period1 || !period2){
      if(!run){
        period1 = '2023-08-17';
        period2 = '2025-08-16';
      }else{
        try{
          const config = await load('run_config.json', 'json');
          period1 = config.period_1;
          period2 = config.period_2;
        }catch(error){
          console.warn('Run dates unavailable', error);
        }
      }
    }

    state.period1 = period1 || '';
    state.period2 = period2 || '';

    set('overviewBeforeDate', period1 || 'Unavailable');
    set('overviewAfterDate', period2 || 'Unavailable');

    const label = run
      ? 'Custom satellite comparison'
      : intelligenceMode ? 'New Tashkent · V3.5 experimental' : 'New Tashkent pilot · V0';

    const subtitle = [
      label, period1, period2
    ].filter(Boolean).join(' · ');

    set('projectLabel', label);
    set('overviewSubtitle', subtitle);
    set('mapSubtitle', subtitle);
    set('resultsSubtitle', subtitle);

    if(run){
      set('validationNote',
        'This custom comparison has no independent reference set.');
      $('validationDownload').hidden = true;
    }

    const downloads = {
      queueDownload: 'review_queue.csv',
      polygonsDownload: 'candidate_sites.gpkg',
      summaryDownload: 'summary_metrics.csv',
      validationDownload: 'validation_results.csv'
    };

    Object.entries(downloads).forEach(([id, file]) => {
      if($(id)) $(id).href = base + file;
    });

    $('annotationDownload').href =
      '/api/annotations?run=' + encodeURIComponent(runId);

    $('featuredSites').innerHTML = queue.slice(0, 5).map(s =>
      `<button class="site-row" data-featured="${escapeHtml(s.site_id)}">
        <div class="row-top">
          <strong>${escapeHtml(s.site_id)}</strong>
          <span>#${escapeHtml(s.priority_rank)}</span>
        </div>
        <div class="row-bottom">
          <span>${fmt(s.area_m2)} m²</span>
          <span>Requires review</span>
        </div>
      </button>`
    ).join('') || '<p>No candidate sites detected.</p>';

    $('featuredSites').onclick = event => {
      const item = event.target.closest('[data-featured]');
      if(!item) return;

      navigate('review');

      requestAnimationFrame(() => {
        resize();
        select(item.dataset.featured);
      });
    };

    await configureV40(base);
    list();

    state.before.src = base + 'before.png';
    state.after.src = base + 'after.png';

    await Promise.all([
      state.before.decode(),
      state.after.decode()
    ]);

    preview();

    if(location.hash === '#review'){
      resize();
      if(queue.length) select(queue[0].site_id, true);
    }

    console.info('Starkstellar ready:', queue.length, 'candidate sites');

  }catch(error){

    console.error('Starkstellar initialisation failed:', error);

    const message = 'Unable to load results: ' + error.message;

    set('siteList', message);
    set('featuredSites', message);
    set('overviewSubtitle', message);
    set('resultsSubtitle', message);
  }
}



/* WORKSPACE RESIZE OBSERVER */

if(typeof ResizeObserver !== 'undefined'){
  let resizePending = false;

  const observer = new ResizeObserver(() => {
    if(resizePending) return;
    resizePending = true;

    requestAnimationFrame(() => {
      resizePending = false;

      if(canvas.clientWidth && canvas.clientHeight){
        resize();
      }

      if(state.before.naturalWidth &&
         state.after.naturalWidth){
        preview();
      }
    });
  });

  observer.observe(canvas);
  observer.observe($('overviewCanvas'));
}


main();


/* V41_LAYOUT_REFINEMENT */

function refineDashboardLayout(){
  const overview = document.getElementById('page-overview');
  const results = document.getElementById('page-results');

  if(!overview || !results) return;

  const banner = Array.from(overview.querySelectorAll('div'))
    .find(el =>
      el.querySelector(':scope > strong') &&
      el.querySelector(':scope > a') &&
      /V3.5|V0/.test(el.textContent)
    );

  if(banner){
    const heading = results.querySelector('.page-heading');
    heading.after(banner);

    banner.querySelectorAll('a').forEach(a=>{
      a.href = a.href.replace('#overview','#results');
    });
  }

  const pill = overview.querySelector('.baseline-pill');

  if(pill && pill.textContent !== 'REQUIRES REVIEW'){
    pill.textContent = 'REQUIRES REVIEW';
  }

  if(intelligenceMode){
    const subtitle = document.getElementById('overviewSubtitle');

    if(subtitle && subtitle.textContent !==
      'Satellite monitoring · 17 Aug 2023 — 16 Aug 2025'){
      subtitle.textContent =
        'Satellite monitoring · 17 Aug 2023 — 16 Aug 2025';
    }
  }
}

const layoutObserver = new MutationObserver(()=>{
  refineDashboardLayout();
});

layoutObserver.observe(
  document.getElementById('page-overview'),
  {childList:true,subtree:true}
);

refineDashboardLayout();


/* STELLAR_OVERLAY_CONTROLS */

function installOverlayControls() {
    const container = document.querySelector(
        '#page-review .compare-box'
    );

    if (!container ||
        document.getElementById('stellarOverlayControls')
    ) return;

    const panel = document.createElement('div');

    panel.id = 'stellarOverlayControls';
    panel.className = 'stellar-overlay-controls';

    panel.innerHTML = `
        <div class="stellar-opacity-control">
            <div class="stellar-opacity-heading">
                <label for="stellarOverlayIntensity">
                    Overlay intensity
                </label>

                <output id="stellarIntensityValue">
                    50%
                </output>
            </div>

            <input type="range"
                   id="stellarOverlayIntensity"
                   min="0"
                   max="100"
                   value="50"
                   aria-label="Classification overlay intensity">

            <div class="stellar-range-labels">
                <span>Hidden</span>
                <span>Maximum</span>
            </div>
        </div>

        <div class="stellar-mode-control">
            <label for="stellarOverlayMode">
                Display style
            </label>

            <select id="stellarOverlayMode">
                <option value="combined">Combined</option>
                <option value="outline">Outline only</option>
                <option value="fill">Filled areas</option>
            </select>

            <label class="stellar-isolate">
                <input type="checkbox"
                       id="stellarIsolateCandidate">
                Emphasise selected site
            </label>
        </div>
    `;

    container.appendChild(panel);

    const slider =
        document.getElementById('stellarOverlayIntensity');

    const output =
        document.getElementById('stellarIntensityValue');

    slider.addEventListener('input', () => {
        overlaySettings.intensity = Number(slider.value);

        output.textContent = slider.value + '%';

        slider.style.setProperty(
            '--intensity', slider.value + '%'
        );

        render();
    });

    document.getElementById('stellarOverlayMode')
        .addEventListener('change', event => {
            overlaySettings.mode = event.target.value;
            render();
        });

    document.getElementById('stellarIsolateCandidate')
        .addEventListener('change', event => {
            overlaySettings.isolate = event.target.checked;
            render();
        });
}

if (document.readyState === 'loading') {
    document.addEventListener(
        'DOMContentLoaded',
        installOverlayControls,
        { once: true }
    );
} else {
    installOverlayControls();
}


/* STELLAR_COMPACT_WORKSPACE */

function installCompactWorkspace() {
    const box = document.querySelector(
        '#page-review .compare-box'
    );

    const panel = $('stellarOverlayControls');
    const slider = $('compare');

    if (!box || !panel || !slider) return;
    if ($('stellarDisplayMenu')) return;

    // Preserve the existing comparison input.
    const heading = slider.previousElementSibling;

    if (heading &&
        heading.querySelector('#compareValue')) {

        const swipe = document.createElement('div');

        swipe.className = 'stellar-compact-swipe';

        box.insertBefore(swipe, heading);

        swipe.appendChild(heading);
        swipe.appendChild(slider);
    }

    // Move existing display controls into a menu.
    // All original event handlers remain connected.

    const menu = document.createElement('details');

    menu.id = 'stellarDisplayMenu';
    menu.className = 'stellar-display-menu';

    const summary = document.createElement('summary');

    summary.innerHTML = `
        <svg width="15" height="15"
             viewBox="0 0 24 24"
             fill="none"
             stroke="currentColor"
             stroke-width="1.7"
             stroke-linecap="round"
             aria-hidden="true">
          <path d="M4 6h16M4 12h16M4 18h16"/>
          <circle cx="9" cy="6" r="2" fill="white"/>
          <circle cx="15" cy="12" r="2" fill="white"/>
          <circle cx="8" cy="18" r="2" fill="white"/>
        </svg>
        <span>Display</span>
    `;

    menu.appendChild(summary);
    menu.appendChild(panel);
    box.appendChild(menu);

    function syncLayers() {
        box.querySelectorAll(
            'input[data-v40-layer]'
        ).forEach(input => {
            const label = input.closest('label');

            if (!label) return;

            const parent = label.parentElement;

            if (parent !== box) {
                parent.classList.add(
                    'stellar-compact-layers'
                );
            }
        });
    }

    new MutationObserver(syncLayers).observe(box, {
        childList: true,
        subtree: true
    });

    syncLayers();

    document.addEventListener('pointerdown', e => {
        if (menu.open && !menu.contains(e.target)) {
            menu.open = false;
        }
    });

    document.addEventListener('keydown', e => {
        if (e.key === 'Escape' && menu.open) {
            menu.open = false;
            summary.focus();
        }
    });
}

if (document.readyState === 'loading') {
    document.addEventListener(
        'DOMContentLoaded',
        installCompactWorkspace,
        {once:true}
    );
} else {
    installCompactWorkspace();
}


/* STELLAR_LOCATION_HEADER */

function updateLocationHeader() {
    const subtitle = $('mapSubtitle');
    if (!subtitle) return;

    const site = state.sites.find(
        s => s.site_id === state.selected
    );

    if (!site ||
        site.lat == null ||
        site.lon == null ||
        !Number.isFinite(Number(site.lat)) ||
        !Number.isFinite(Number(site.lon))) {
        subtitle.hidden = true;
        return;
    }

    const lat = Number(site.lat);
    const lon = Number(site.lon);

    subtitle.textContent =
        Math.abs(lat).toFixed(5) + '° ' +
        (lat >= 0 ? 'N' : 'S') + ' · ' +
        Math.abs(lon).toFixed(5) + '° ' +
        (lon >= 0 ? 'E' : 'W');

    subtitle.hidden = false;
}

new MutationObserver(updateLocationHeader).observe(
    $('siteList'),
    { childList: true, subtree: true }
);

new MutationObserver(updateLocationHeader).observe(
    $('mapTitle'),
    { childList: true }
);

updateLocationHeader();


/* STELLAR_REVIEW_V2 */

(function upgradeReviewWorkspace() {

    const page = $('page-review');
    const map = page.querySelector('.map-area');
    const tools = page.querySelector('.map-tools');
    const controls = page.querySelector('.compare-box');
    const reduced = matchMedia(
        '(prefers-reduced-motion: reduce)'
    );

    if (!map || !tools || !controls) return;

    const icons = {
        expand: '<path d="M9 3H3v6M15 3h6v6M3 15v6h6M21 15v6h-6"/>',
        shrink: '<path d="M3 9h6V3M21 9h-6V3M9 21v-6H3M15 21v-6h6"/>',
        left: '<path d="m15 18-6-6 6-6"/>',
        right: '<path d="m9 18 6-6-6-6"/>'
    };

    function icon(name) {
        return `<svg width="17" height="17"
            viewBox="0 0 24 24"
            fill="none" stroke="currentColor"
            stroke-width="1.7"
            stroke-linecap="round"
            stroke-linejoin="round"
            aria-hidden="true">${icons[name]}</svg>`;
    }

    function button(id, label, symbol) {
        const el = document.createElement('button');
        el.type = 'button';
        el.id = id;
        el.className = 'icon-button';
        el.title = label;
        el.setAttribute('aria-label', label);
        el.innerHTML = icon(symbol);
        return el;
    }

    // Ensure the header comes before the canvas.

    map.insertBefore(
        map.querySelector('.map-head'),
        canvas
    );

    // 1. Fullscreen inspection.

    const fullscreen = button(
        'stellarFullscreen',
        'Expand map workspace',
        'expand'
    );

    fullscreen.setAttribute('aria-pressed', 'false');
    tools.appendChild(fullscreen);

    function setFullscreen(enabled) {
        map.classList.toggle(
            'stellar-map-fullscreen',
            enabled
        );

        document.body.classList.toggle(
            'stellar-fullscreen-active',
            enabled
        );

        fullscreen.innerHTML = icon(
            enabled ? 'shrink' : 'expand'
        );

        const label = enabled
            ? 'Exit expanded workspace'
            : 'Expand map workspace';

        fullscreen.title = label;
        fullscreen.setAttribute('aria-label', label);
        fullscreen.setAttribute(
            'aria-pressed', String(enabled)
        );

        requestAnimationFrame(resize);
    }

    fullscreen.onclick = () => {
        setFullscreen(
            !map.classList.contains(
                'stellar-map-fullscreen'
            )
        );
    };

    window.addEventListener('hashchange', () => {
        setFullscreen(false);
    });

    // 2. Observation date indicators.

    const dates = document.createElement('div');

    dates.className = 'stellar-observation-dates';

    dates.innerHTML = `
        <div class="stellar-date">
            <small>BEFORE</small>
            <strong id="stellarBeforeDate"></strong>
        </div>
        <div class="stellar-date">
            <small>AFTER</small>
            <strong id="stellarAfterDate"></strong>
        </div>
    `;

    map.appendChild(dates);

    function readableDate(value) {
        if (!value) return 'Date unavailable';

        const date = new Date(value + 'T00:00:00Z');

        if (!Number.isFinite(date.getTime())) {
            return String(value);
        }

        return date.toLocaleDateString('en-GB', {
            day: 'numeric',
            month: 'short',
            year: 'numeric',
            timeZone: 'UTC'
        });
    }

    function syncDates() {
        const site = state.sites.find(
            s => s.site_id === state.selected
        );

        $('stellarBeforeDate').textContent =
            readableDate(site?.period_1 || state.period1);

        $('stellarAfterDate').textContent =
            readableDate(site?.period_2 || state.period2);
    }

    function positionDates() {
        dates.style.top =
            (canvas.offsetTop + 12) + 'px';
    }

    // 3. Smooth geometry-aware camera.

    let cameraFrame = 0;

    function cancelCamera() {
        if (cameraFrame) {
            cancelAnimationFrame(cameraFrame);
            cameraFrame = 0;
        }
    }

    zoomTo = function(site) {
        cancelCamera();

        const w = canvas.clientWidth;
        const h = canvas.clientHeight;
        const b = candidateBounds(site);

        if (!w || !h || !b) return;

        const fitScale = Math.min(
            w / state.width,
            h / state.height
        ) * .99;

        const target = Math.max(
            fitScale,
            Math.min(
                w / Math.max(140, b.width * 3.2),
                h / Math.max(140, b.height * 3.2),
                6
            )
        );

        const startScale = state.scale;

        const startX =
            (w / 2 - state.offsetX) / startScale;

        const startY =
            (h / 2 - state.offsetY) / startScale;

        state.fitDone = true;
        state.viewportWidth = w;
        state.viewportHeight = h;

        function place(scale, x, y) {
            state.scale = scale;
            state.offsetX = canvas.clientWidth / 2
                - x * scale;
            state.offsetY = canvas.clientHeight / 2
                - y * scale;
            render();
        }

        if (reduced.matches) {
            place(target, b.cx, b.cy);
            return;
        }

        const started = performance.now();
        const duration = 420;

        function frame(now) {
            const t = Math.min(
                1, (now - started) / duration
            );

            const ease = t * t * (3 - 2 * t);

            const scale = Math.exp(
                Math.log(startScale) +
                (Math.log(target) -
                 Math.log(startScale)) * ease
            );

            place(
                scale,
                startX + (b.cx - startX) * ease,
                startY + (b.cy - startY) * ease
            );

            cameraFrame = t < 1
                ? requestAnimationFrame(frame)
                : 0;
        }

        cameraFrame = requestAnimationFrame(frame);
    };

    canvas.addEventListener(
        'pointerdown', cancelCamera, true
    );

    canvas.addEventListener(
        'wheel', cancelCamera, true
    );

    for (const id of ['zoomIn','zoomOut','resetView']) {
        $(id)?.addEventListener(
            'click', cancelCamera, true
        );
    }

    // 4. Navigate through actual filtered candidates.

    const navigation = document.createElement('div');

    navigation.className = 'stellar-candidate-nav';

    const previous = button(
        'stellarPreviousSite',
        'Previous candidate',
        'left'
    );

    const next = button(
        'stellarNextSite',
        'Next candidate',
        'right'
    );

    const counter = document.createElement('span');
    counter.setAttribute('aria-live', 'polite');

    navigation.append(previous, counter, next);

    $('detailPanel')
        .querySelector('.detail-top')
        .appendChild(navigation);

    function syncNavigation() {
        const matches = filtered();

        const index = matches.findIndex(
            s => s.site_id === state.selected
        );

        counter.textContent = index < 0
            ? '—'
            : `${fmt(index + 1)} / ${fmt(matches.length)}`;

        previous.disabled = index <= 0;

        next.disabled =
            index < 0 ||
            index >= matches.length - 1;
    }

    function navigateCandidate(direction) {
        const matches = filtered();

        const index = matches.findIndex(
            s => s.site_id === state.selected
        );

        const target = index + direction;

        if (index < 0 ||
            target < 0 ||
            target >= matches.length) return;

        state.visible = Math.max(
            state.visible,
            target + 1
        );

        const id = matches[target].site_id;

        select(id);

        requestAnimationFrame(() => {
            const row = Array.from(
                $('siteList').querySelectorAll('[data-site]')
            ).find(el => el.dataset.site === id);

            row?.scrollIntoView({
                block: 'nearest',
                behavior: reduced.matches
                    ? 'auto' : 'smooth'
            });
        });
    }

    previous.onclick = () => navigateCandidate(-1);
    next.onclick = () => navigateCandidate(1);

    // 5. Enlargable original evidence imagery.

    const dialog = document.createElement('dialog');

    dialog.id = 'stellarEvidenceViewer';

    dialog.innerHTML = `
        <div class="stellar-viewer-head">
            <div>
                <strong id="stellarViewerTitle"></strong>
                <small>Original satellite observations</small>
            </div>
            <button type="button"
                    id="stellarCloseViewer"
                    class="icon-button"
                    aria-label="Close evidence viewer">×</button>
        </div>

        <div class="stellar-viewer-images">
            <figure>
                <canvas id="stellarLargeBefore"></canvas>
                <figcaption id="stellarLargeBeforeDate"></figcaption>
            </figure>

            <figure>
                <canvas id="stellarLargeAfter"></canvas>
                <figcaption id="stellarLargeAfterDate"></figcaption>
            </figure>
        </div>

        <p class="stellar-viewer-note">
            Display enlargement does not increase
            the original spatial resolution.
            Coloured outlines represent detected candidates,
            not verified building boundaries.
        </p>
    `;

    document.body.appendChild(dialog);

    $('stellarCloseViewer').onclick = () => dialog.close();

    dialog.addEventListener('click', event => {
        if (event.target === dialog) dialog.close();
    });

    function drawEvidenceImage(image, target, site) {
        if (!image.complete || !image.naturalWidth) {
            return;
        }

        const b = candidateBounds(site);

        if (!b) return;

        const size = Math.min(
            image.naturalWidth,
            image.naturalHeight,
            Math.max(140, b.width * 2.8, b.height * 2.8)
        );

        const x = Math.max(
            0, Math.min(
                image.naturalWidth - size,
                b.cx - size / 2
            )
        );

        const y = Math.max(
            0, Math.min(
                image.naturalHeight - size,
                b.cy - size / 2
            )
        );

        target.width = 700;
        target.height = 700;

        const c = target.getContext('2d');

        c.imageSmoothingEnabled = true;
        c.drawImage(
            image, x, y, size, size,
            0, 0, 700, 700
        );

        if (site.path) {
            const scale = 700 / size;

            c.setTransform(
                scale, 0, 0, scale,
                -x * scale, -y * scale
            );

            c.strokeStyle = intelligenceMode
                ? (categories[site.experimental_class]?.[1]
                   || '#efc450')
                : (site.farm_context
                   ? '#49c887' : '#efb452');
            c.lineWidth = 2.5 / scale;
            c.stroke(site.path);

            c.resetTransform();
        }
    }

    function openEvidence() {
        const site = state.byId.get(state.selected);

        if (!site ||
            !state.before.naturalWidth ||
            !state.after.naturalWidth) return;

        $('stellarViewerTitle').textContent =
            site.site_id;

        drawEvidenceImage(
            state.before,
            $('stellarLargeBefore'),
            site
        );

        drawEvidenceImage(
            state.after,
            $('stellarLargeAfter'),
            site
        );

        $('stellarLargeBeforeDate').textContent =
            'Before · ' + $('stellarBeforeDate').textContent;

        $('stellarLargeAfterDate').textContent =
            'After · ' + $('stellarAfterDate').textContent;

        dialog.showModal();
    }

    function enhanceEvidence() {
        const content = $('detailContent');
        const images = content.querySelector(
            '.evidence-images'
        );

        if (!images ||
            content.querySelector('#stellarOpenEvidence')) {
            return;
        }

        const open = document.createElement('button');

        open.id = 'stellarOpenEvidence';
        open.type = 'button';
        open.className = 'stellar-evidence-button';
        open.innerHTML = icon('expand') +
            '<span>Compare evidence images</span>';

        open.onclick = openEvidence;

        images.after(open);
    }

    // 6. Put Display alongside classification chips.

    function compactBottomControls() {
        const layers = controls.querySelector(
            '.stellar-compact-layers'
        );

        const menu = $('stellarDisplayMenu');

        if (!layers || !menu) return;

        let row = controls.querySelector(
            '.stellar-bottom-row'
        );

        if (!row) {
            row = document.createElement('div');
            row.className = 'stellar-bottom-row';
            controls.appendChild(row);
        }

        if (layers.parentElement !== row) {
            row.prepend(layers);
        }

        if (menu.parentElement !== row) {
            row.appendChild(menu);
        }
    }

    function syncWorkspace() {
        syncDates();
        syncNavigation();
        positionDates();
        enhanceEvidence();
        compactBottomControls();
    }

    new MutationObserver(syncWorkspace).observe(
        $('siteList'),
        {childList: true}
    );

    new MutationObserver(syncWorkspace).observe(
        $('detailContent'),
        {childList: true}
    );

    new MutationObserver(compactBottomControls).observe(
        controls,
        {childList: true, subtree: true}
    );

    if (typeof ResizeObserver !== 'undefined') {
        new ResizeObserver(positionDates).observe(canvas);
    }

    window.addEventListener('resize', positionDates);

    document.addEventListener('keydown', event => {
        if (event.key === 'Escape' && !dialog.open) {
            setFullscreen(false);
        }
    });

    const intensity = $('stellarOverlayIntensity');

    if (intensity) {
        intensity.value = 50;

        intensity.dispatchEvent(
            new Event('input')
        );
    }

    syncWorkspace();
    requestAnimationFrame(resize);

})();


/* STELLAR_DIRECT_SWIPE */

(function installDirectSwipe() {
    let pointer = null;

    function updateSwipe(event) {
        const rect = canvas.getBoundingClientRect();

        const ratio = Math.max(0, Math.min(
            1, (event.clientX - rect.left) / rect.width
        ));

        const slider = $('compare');

        slider.value = Math.round(ratio * 100);

        slider.dispatchEvent(
            new Event('input', {bubbles:true})
        );
    }

    canvas.addEventListener('pointerdown', event => {
        const rect = canvas.getBoundingClientRect();

        const x = event.clientX - rect.left;

        const divider = rect.width * state.compare;

        if (Math.abs(x - divider) > 15) return;

        event.preventDefault();
        event.stopImmediatePropagation();

        pointer = event.pointerId;

        canvas.setPointerCapture(pointer);
        canvas.style.cursor = 'ew-resize';

        updateSwipe(event);

    }, true);

    canvas.addEventListener('pointermove', event => {
        if (pointer === event.pointerId) {
            event.preventDefault();
            event.stopImmediatePropagation();

            updateSwipe(event);
            return;
        }

        if (!state.dragging) {
            const rect = canvas.getBoundingClientRect();

            const distance = Math.abs(
                event.clientX - rect.left -
                rect.width * state.compare
            );

            canvas.style.cursor =
                distance <= 15 ? 'ew-resize' : '';
        }

    }, true);

    function finish(event) {
        if (pointer !== event.pointerId) return;

        event.stopImmediatePropagation();

        if (canvas.hasPointerCapture(pointer)) {
            canvas.releasePointerCapture(pointer);
        }

        pointer = null;
        canvas.style.cursor = '';
    }

    canvas.addEventListener('pointerup', finish, true);
    canvas.addEventListener('pointercancel', finish, true);
    canvas.addEventListener('lostpointercapture', event => {
        if (event.pointerId === pointer) {
            pointer = null;
            canvas.style.cursor = '';
        }
    });
})();


/* STELLAR_INSPECTION_REFINED */

(function refineInspection() {

    const content = $('detailContent');

    if (!content) return;

    function update() {
        const site = state.sites.find(
            s => s.site_id === state.selected
        );

        if (!site) return;

        const title = content.querySelector('h2');
        const facts = content.querySelector('.facts');
        const scores = content.querySelector('.v40-evidence');
        const images = content.querySelector('.evidence-images');
        const status = content.querySelector('.status');

        if (!title || !facts || !images) return;

        if (content.querySelector('.stellar-inspection-heading'))
            return;

        // Compact identity and priority.

        const heading = document.createElement('div');
        heading.className = 'stellar-inspection-heading';

        const priority = document.createElement('span');
        priority.textContent = '#' + site.priority_rank;

        const oldPriority =
            content.querySelector(':scope > .eyebrow');

        if (oldPriority) oldPriority.remove();

        title.before(heading);
        heading.append(title, priority);

        // Classification indicator.

        if (status) {
            const color = intelligenceMode
                ? categories[site.experimental_class]?.[1]
                : '#efc450';

            status.style.setProperty(
                '--class-color', color || '#efc450'
            );

            status.classList.add('stellar-inspection-class');

            if (intelligenceMode &&
                site.experimental_class === 'construction_candidate') {
                status.textContent = 'Construction candidate';
            }
        }

        // Move essential geographic information above evidence.

        if (status) status.after(facts);
        else heading.after(facts);

        const values = facts.querySelectorAll('.fact');

        if (values.length >= 2) {
            values[0].querySelector('small').textContent =
                'Detected area';

            const lat = Number(site.lat);
            const lon = Number(site.lon);

            if (site.lat != null &&
                site.lon != null &&
                Number.isFinite(lat) &&
                Number.isFinite(lon)) {

                values[1].querySelector('strong').textContent =
                    Math.abs(lat).toFixed(4) + '° ' +
                    (lat >= 0 ? 'N' : 'S') + ' · ' +
                    Math.abs(lon).toFixed(4) + '° ' +
                    (lon >= 0 ? 'E' : 'W');
            }
        }

        // Evidence is the primary inspection material.

        const evidenceHeading = document.createElement('h3');
        evidenceHeading.className = 'stellar-section-heading';
        evidenceHeading.textContent = 'Satellite evidence';

        images.before(evidenceHeading);

        // Preserve raw model scores and disclaimer.

        if (scores) {
            const wrapper = document.createElement('div');
            wrapper.className = 'stellar-score-chart';

            for (const [name, value, color] of [
                ['Construction', site.construction_score, '#ef695c'],
                ['Agriculture', site.agriculture_score, '#49c887']
            ]) {
                const n = Number(value);

                if (value == null || !Number.isFinite(n)) continue;

                const item = document.createElement('div');
                item.className = 'stellar-score-item';

                const line = document.createElement('div');
                line.className = 'stellar-score-label';

                const label = document.createElement('span');
                label.textContent = name;

                const number = document.createElement('strong');
                number.textContent = n.toFixed(3);

                line.append(label, number);

                const track = document.createElement('div');
                track.className = 'stellar-score-track';

                const fill = document.createElement('div');

                fill.style.width =
                    Math.max(0, Math.min(100, n * 100)) + '%';

                fill.style.background = color;

                track.appendChild(fill);
                item.append(line, track);
                wrapper.appendChild(item);
            }

            const oldScores = scores.querySelector('p');

            if (wrapper.children.length && oldScores) {
                oldScores.replaceWith(wrapper);
            }

            const compare = $('stellarOpenEvidence');

            if (compare) compare.after(scores);
            else images.after(scores);
        }

        // Group supplementary explanations.

        const sections = Array.from(
            content.querySelectorAll('.detail-section')
        );

        const technical = sections.filter(section => {
            const text =
                section.querySelector('h3')?.textContent || '';

            return /Why this site|Observed evidence/i.test(text);
        });

        if (technical.length) {
            const details = document.createElement('details');

            details.className = 'stellar-technical-details';

            const summary = document.createElement('summary');
            summary.textContent = 'Detection methodology';

            details.appendChild(summary);

            technical[0].before(details);

            technical.forEach(section =>
                details.appendChild(section)
            );
        }

        const external = sections.find(section =>
            /External reference/i.test(
                section.querySelector('h3')?.textContent || ''
            )
        );

        if (external) {
            external.classList.add('stellar-external-reference');
        }
    }

    new MutationObserver(update).observe(content, {
        childList: true
    });

    update();

})();


/* STELLAR_INSPECTION_UTILITIES */

(function refineInspectionUtilities() {
    const content = $('detailContent');
    if (!content) return;

    const icons = {
        map: '<path d="M20 10c0 5-8 11-8 11S4 15 4 10a8 8 0 1 1 16 0Z"/><circle cx="12" cy="10" r="2.5"/>',
        scan: '<path d="M8 3H3v5M16 3h5v5M3 16v5h5M21 16v5h-5"/><circle cx="12" cy="12" r="4"/>',
        records: '<rect x="5" y="4" width="14" height="17" rx="2"/><path d="M9 9h6M9 13h6M9 17h4"/>',
        arrow: '<path d="M7 17 17 7M7 7h10v10"/>',
        info: '<circle cx="12" cy="12" r="9"/><path d="M12 11v6M12 7h.01"/>'
    };

    function icon(name) {
        return `<svg viewBox="0 0 24 24"
            width="17" height="17"
            fill="none" stroke="currentColor"
            stroke-width="1.6"
            stroke-linecap="round"
            stroke-linejoin="round"
            aria-hidden="true">${icons[name]}</svg>`;
    }

    function update() {
        if (content.querySelector('.stellar-utilities'))
            return;

        const external = content.querySelector(
            '.stellar-external-reference'
        );

        if (!external) return;

        const technical = content.querySelector(
            '.stellar-technical-details'
        );

        const records = content.querySelector(
            '.review-notes'
        );

        const caution = content.querySelector(
            '.caution'
        );

        const group = document.createElement('section');
        group.className = 'stellar-utilities';

        const heading = document.createElement('h3');
        heading.className = 'stellar-utilities-title';
        heading.textContent = 'Additional information';

        group.appendChild(heading);
        external.before(group);

        const link = external.querySelector('a');
        const referenceNote = external.querySelector('p');

        if (link) {
            link.classList.remove('primary-button');
            link.classList.add('stellar-utility-link');


            link.textContent = 'Open in Google Maps ↗';

            group.appendChild(link);
        }

        for (const [element, symbol] of [
            [technical, 'scan'],
            [records, 'records']
        ]) {
            if (!element) continue;

            element.classList.add(
                'stellar-utility-accordion'
            );

            const summary = element.querySelector('summary');

            if (summary) {
                const text = summary.textContent;
                summary.innerHTML =
                    icon(symbol) +
                    '<span></span>';

                summary.querySelector('span').textContent =
                    text;
            }

            group.appendChild(element);
        }

        const note = document.createElement('div');
        note.className = 'stellar-utility-note';

        const copy = document.createElement('div');

        if (caution) {
            const p = document.createElement('p');
            p.textContent = caution.textContent;
            copy.appendChild(p);
            caution.remove();
        }

        if (referenceNote) {
            const p = document.createElement('p');
            p.textContent = referenceNote.textContent;
            copy.appendChild(p);
        }

        note.innerHTML = icon('info');
        note.appendChild(copy);

        if (copy.children.length) group.appendChild(note);

        external.remove();
    }

    new MutationObserver(update).observe(content, {
        childList: true
    });

    update();
})();

/* STARKSTELLAR — CINEMATIC IDENTITY */

#page-overview {
    padding: 0 !important;
    max-width: none !important;
}

#page-overview > :not(#orbitalLanding) {
    display: none !important;
}

#orbitalLanding {
    --ink: #f1f2ed;
    --muted: #c0c9c2;
    position: relative;
    isolation: isolate;
    overflow: hidden;
    min-height: calc(100svh - 72px);
    box-sizing: border-box;
    margin: 0;
    padding: clamp(40px, 7vw, 110px);
    border: 0;
    border-radius: 0;
    color: var(--ink);
    background: #111b17;
    display: flex;
    flex-direction: column;
    justify-content: flex-end;
}

#orbitalLanding[hidden] {
    display: none !important;
}

#orbitalLanding::before {
    content: "";
    position: absolute;
    inset: 0;
    z-index: -3;
    background:
        url("./intelligence-data/v35/after.png")
        center 48% / cover no-repeat;
    filter: saturate(.68) brightness(.72);
    animation: stellar-landscape 24s ease-out both;
}

#orbitalLanding::after {
    content: "";
    position: absolute;
    inset: 0;
    z-index: -2;
    background:
        linear-gradient(
            90deg,
            rgba(9,17,14,.84) 0%,
            rgba(9,17,14,.42) 48%,
            rgba(9,17,14,.08) 100%
        ),
        linear-gradient(
            0deg,
            #101915 0%,
            transparent 65%
        );
    pointer-events: none;
}

.stellar-grid {
    position: absolute;
    inset: 36px;
    z-index: -1;
    pointer-events: none;
    border: 1px solid #ffffff20;
    background-image:
        linear-gradient(
            #ffffff13 1px,
            transparent 1px
        ),
        linear-gradient(
            90deg,
            #ffffff13 1px,
            transparent 1px
        );
    background-size: 11.11% 16.66%;
    mask-image: linear-gradient(
        #000,
        transparent 75%
    );
}

#orbitalLanding .orbital-kicker {
    display: none;
}

#orbitalLanding h1 {
    font-family:
        -apple-system,
        BlinkMacSystemFont,
        "Helvetica Neue",
        sans-serif;
    font-size: clamp(55px, 7.7vw, 138px);
    font-weight: 400;
    line-height: .96;
    letter-spacing: -.065em;
    max-width: 1150px;
    margin: 0 0 30px;
    color: #f4f5ef;
    text-shadow: none;
    animation: stellar-reveal .95s .1s both;
}

#orbitalLanding h1 em {
    font-style: normal;
    font-weight: 300;
    color: #b4c6bb;
}

#orbitalLanding .orbital-lead {
    font-size: clamp(15px, 1.25vw, 20px);
    line-height: 1.65;
    letter-spacing: -.015em;
    max-width: 490px;
    margin: 0 0 32px;
    color: #c5cec7;
    animation: stellar-reveal .95s .23s both;
}

#orbitalLanding .orbital-actions {
    display: flex;
    gap: 12px;
    flex-wrap: wrap;
    margin: 0 0 50px;
    animation: stellar-reveal .95s .35s both;
}

#orbitalLanding .orbital-actions button {
    min-height: 51px;
    padding: 14px 23px;
    border: 1px solid #ffffff45;
    border-radius: 3px;
    font-size: 13px;
    font-weight: 500;
    letter-spacing: .01em;
    box-shadow: none;
    transition:
        background .25s,
        color .25s,
        transform .25s;
}

#orbitalLanding #orbitalExplore {
    background: #f3f4ef;
    color: #18221c;
    border-color: #f3f4ef;
}

#orbitalLanding #orbitalMethod {
    background: #ffffff0a;
    color: #f3f4ef;
}

#orbitalLanding .orbital-actions button:hover {
    transform: translateY(-2px);
}

#orbitalLanding #orbitalMethod:hover {
    background: #ffffff20;
}

#orbitalLanding .orbital-figure {
    display: none;
}

#orbitalLanding .orbital-figures {
    display: grid;
    grid-template-columns: repeat(3, minmax(0,1fr));
    padding: 0;
    margin: 0;
    border-top: 1px solid #ffffff35;
    border-bottom: 1px solid #ffffff20;
    background: transparent;
    animation: stellar-reveal .95s .48s both;
}

#orbitalLanding .orbital-figures > div {
    padding: 24px 20px;
    border-right: 1px solid #ffffff20;
    background: transparent;
}

#orbitalLanding .orbital-figures > div:first-child {
    padding-left: 0;
}

#orbitalLanding .orbital-figures > div:last-child {
    border-right: 0;
}

#orbitalLanding .orbital-figures strong {
    display: block;
    color: #f1f3ee;
    font-size: clamp(24px, 3.2vw, 54px);
    font-weight: 400;
    letter-spacing: -.045em;
    line-height: 1.2;
}

#orbitalLanding .orbital-figures small {
    display: block;
    margin-top: 9px;
    color: #a6b5aa;
    font-size: 10px;
    letter-spacing: .09em;
    text-transform: uppercase;
}

#orbitalLanding .orbital-credit {
    display: none;
}

@keyframes stellar-landscape {
    from { transform: scale(1.065); }
    to { transform: scale(1); }
}

@keyframes stellar-reveal {
    from {
        opacity: 0;
        transform: translateY(16px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@media (max-width: 700px) {
    #orbitalLanding {
        min-height: calc(100svh - 110px);
        padding: 65px 25px 35px;
    }

    .stellar-grid {
        inset: 14px;
    }

    #orbitalLanding h1 {
        font-size: clamp(48px, 11vw, 76px);
        margin-bottom: 24px;
    }

    #orbitalLanding .orbital-actions {
        margin-bottom: 30px;
    }

    #orbitalLanding .orbital-figures > div {
        padding: 17px 9px;
    }

    #orbitalLanding .orbital-figures strong {
        font-size: 23px;
    }

    #orbitalLanding .orbital-figures small {
        font-size: 8px;
        letter-spacing: .035em;
    }
}

@media (prefers-reduced-motion: reduce) {
    #orbitalLanding *,
    #orbitalLanding::before {
        animation: none !important;
        transition: none !important;
    }
}

<!doctype html>
<html lang="en">
<head>
<!-- STELLAR_FIRST_PAINT_GUARD -->
<style>
html.stellar-boot {
    background: #030609 !important;
}

html.stellar-boot body {
    visibility: hidden;
}
</style>

<script>
(function () {
    try {
        const firstVisit = !sessionStorage.getItem(
            'starkstellar-orbital-v1'
        );

        const overview = !location.hash ||
            location.hash === '#overview';

        const customRun = new URLSearchParams(
            location.search
        ).has('run');

        const reduced = matchMedia(
            '(prefers-reduced-motion: reduce)'
        ).matches;

        if (!firstVisit || !overview ||
            customRun || reduced) return;

        const root = document.documentElement;
        root.classList.add('stellar-boot');

        function reveal() {
            root.classList.remove('stellar-boot');
            observer.disconnect();
        }

        const observer = new MutationObserver(() => {
            if (document.querySelector(
                '.stellar-spacecraft-scene'
            )) reveal();
        });

        observer.observe(root, {
            childList: true,
            subtree: true
        });

        setTimeout(reveal, 2300);
    } catch (error) {
        document.documentElement.classList.remove(
            'stellar-boot'
        );
    }
})();
</script>

  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Starkstellar · Construction Change Review</title>
  <link rel="stylesheet" href="./style.css">
  <link rel="stylesheet" href="./orbital.css">
  <link rel="stylesheet" href="./cinematic.css">
  <link rel="stylesheet" href="./motion.css?v=1796511622">

  <!-- STELLAR_ASSET_PRELOAD -->
  <link rel="preload" as="image"
        href="./assets/cinematic/spacecraft-4k.jpg"
        fetchpriority="high">
  <link rel="preload" as="image"
        href="./assets/cinematic/earth-borderless-poster.jpg">



<link rel="icon" type="image/svg+xml"
      href="./assets/cinematic/starkstellar-icon.svg">
<link rel="stylesheet" href="./review.css?v=1796509544">
<link rel="stylesheet" href="./inspection.css?v=1796509813">
<link rel="stylesheet" href="./analysis.css?v=1796512473">
</head>
<body>
  <header class="topbar">
    <a class="brand" href="#overview" aria-label="Starkstellar overview">
<span class="brand-mark stellar-vector-mark"><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 120 120" aria-hidden="true">
<g transform="rotate(35 60 60)"
   stroke="currentColor" stroke-width="2.5"
   fill="none">
    <rect x="7" y="50" width="29"
          height="20" rx="2"/>
    <rect x="84" y="50" width="29"
          height="20" rx="2"/>
    <path d="M17 50V70 M26 50V70
             M94 50V70 M103 50V70
             M7 60H36 M84 60H113"/>
    <circle cx="60" cy="60" r="24"/>
    <circle cx="60" cy="60" r="17"/>
    <circle cx="60" cy="60" r="7"
            fill="currentColor"/>
</g>
</svg></span><span><strong>Starkstellar</strong><small>Earth observation &amp; intelligence</small></span></a>
    <nav class="primary-nav" aria-label="Main navigation"><button data-page="overview" class="active">Home</button><button data-page="review">Monitor</button><button data-page="comparisons">Analysis</button><button data-page="results">Reports</button><button data-page="studio">Research</button></nav>
    <div class="run-pill"><i></i><span id="projectLabel">New Tashkent · 2023–25</span></div>
  </header>
  <main>
    <section id="page-overview" class="page overview-page active" aria-labelledby="overviewTitle">

<section id="orbitalLanding" class="orbital-landing" aria-labelledby="orbitalTitle">

  <div class="stellar-grid" aria-hidden="true"></div>
  <h1 id="orbitalTitle">The Earth changes.<br><em>We see it.</em></h1>
  <p class="orbital-lead">Satellite intelligence for a changing world. Observe geographical change, explore the evidence and understand how our landscape evolves.</p>
  <div class="orbital-actions"><button type="button" id="orbitalExplore">Explore the pilot <span aria-hidden="true">→</span></button><button type="button" id="orbitalMethod">Our methodology <span aria-hidden="true">↗</span></button></div>
  <figure class="orbital-figure">
    <div class="orbital-comparison" id="orbitalComparison" style="--split:50%">
      <img src="../outputs/after.png" alt="New Tashkent satellite imagery, 16 August 2025" draggable="false">
      <img class="orbital-before" src="../outputs/before.png" alt="New Tashkent satellite imagery, 17 August 2023" draggable="false">
      <span class="orbital-date before">2023 BEFORE</span><span class="orbital-date after">2025 AFTER</span>
      <span class="orbital-divider" aria-hidden="true"><span>↔</span></span>
      <input id="orbitalSwipe" type="range" min="0" max="100" value="50" aria-label="Adjust before and after satellite comparison">
    </div>
    <figcaption><span>Drag to compare · Cropped overview</span></figcaption>
  </figure>
  <div class="orbital-figures"><div><strong>526.86 km²</strong><small>Usable pilot coverage</small></div><div><strong>2023–2025</strong><small>Observation period</small></div><div><strong id="orbitalCount">—</strong><small>Candidate sites for review</small></div></div>

  <div id="welcomeSection" hidden></div><div id="platformWorkflow" hidden></div><div id="pilotDashboard" hidden></div>
</section>
<div id="orbitalPilotAnchor" class="orbital-pilot-anchor"><span>RESEARCH PILOT / 02</span></div>
<div class="page-heading"><div><h2 id="overviewTitle">New Tashkent</h2><p id="overviewSubtitle">Physical changes between 17 August 2023 and 16 August 2025.</p></div><span class="baseline-pill">RULE-BASED · EXPLORATORY</span></div>
      <div class="overview-grid"><div class="hero-card"><div class="hero-preview"><canvas id="overviewCanvas" aria-label="Before and after preview"></canvas><span class="preview-date left" id="overviewBeforeDate">2023 · BEFORE</span><span class="preview-date right" id="overviewAfterDate">2025 · AFTER</span></div><div class="hero-bottom"><div><h2>See the change. Inspect the evidence.</h2><p>Select a site to compare the same location at both dates.</p></div><button id="startReview" class="primary-button">Start reviewing <span aria-hidden="true">→</span></button></div></div><div class="priority-card"><div><h2>Priority sites</h2><p>Open the imagery and decide what needs closer inspection.</p></div><div id="featuredSites" class="featured-sites"></div><button id="viewQueue" class="link-button">View the full review queue <span aria-hidden="true">→</span></button></div></div>
      <div class="overview-metrics"><div class="metric-card"><strong id="overviewCount">—</strong><b>Candidate sites</b><small>Physical changes for review</small></div><div class="metric-card"><strong id="overviewArea">—</strong><b>Candidate area</b><small>Approximate mapped area</small></div><div class="metric-card"><strong id="overviewDiagnostic">—</strong><b>Diagnostic points</b><small id="overviewDiagnosticNote">Exploratory image-based check</small></div></div>
    </section>
    <section id="page-review" class="page review-page" aria-label="Review sites">
      <aside id="queuePanel" class="queue-panel"><div class="queue-heading"><div><h1>Candidates</h1><p id="queueTotal">Loading candidates…</p></div><button id="collapseQueue" class="icon-button" aria-label="Collapse queue">‹</button></div><div class="queue-search"><input id="search" type="search" placeholder="Search candidates" aria-label="Search site ID"><select id="filter" aria-label="Filter sites"><option value="all">All sites</option><option value="nonfarm">Lower crop risk</option><option value="farm">Crop risk</option></select></div><div id="queueCaption" class="queue-caption">Loading sites…</div><div id="siteList" class="site-list"></div><button id="loadMore" class="show-more">Show more sites</button></aside>
      <div class="map-area"><canvas id="mapCanvas" aria-label="Interactive before and after satellite imagery"></canvas><div class="map-head"><div><strong id="mapTitle">New Tashkent</strong><small id="mapSubtitle">17 Aug 2023 / 16 Aug 2025 · 10 m imagery</small></div></div><div class="map-tools"><button id="toggleQueue" class="icon-button" aria-label="Toggle queue">☰</button><button id="zoomOut" class="icon-button" aria-label="Zoom out">−</button><button id="zoomIn" class="icon-button" aria-label="Zoom in">+</button><button id="resetView" class="icon-button" aria-label="Fit imagery">Fit</button><button id="focusSite" class="icon-button" aria-label="Focus selected site">Focus</button></div><div class="compare-box"><div><label for="compare">Before / after swipe</label><span id="compareValue">50%</span></div><input id="compare" type="range" min="0" max="100" value="50"><label class="outline-check"><input id="allPolygons" type="checkbox"> Show all candidate outlines</label></div><button id="mobileQueue" class="mobile-queue-button">Review queue <span id="mobileQueueCount"></span></button></div>
      <aside id="detailPanel" class="detail-panel" aria-label="Selected site evidence"><div class="detail-top"><span class="eyebrow">Inspection</span><button id="closeDetail" class="icon-button" aria-label="Close site details">×</button></div><div id="detailContent"></div></aside>
    </section>
    <section id="page-comparisons" class="page content-page" aria-labelledby="comparisonsTitle"><div class="page-heading"><div><h1 id="comparisonsTitle">Image comparisons</h1><p>Create a new run or return to a previous analysis.</p></div></div><div class="content-grid"><div class="content-card"><h2>New comparison</h2><p>Upload a compatible dated image pair and an area boundary. Processing begins after the files are checked.</p><form id="importForm" class="import-form"><div class="form-grid"><label>Before image · six-band GeoTIFF<input name="before" type="file" accept=".tif,.tiff" required></label><label>After image · six-band GeoTIFF<input name="after" type="file" accept=".tif,.tiff" required></label><label>Before date<input name="period_1" type="date" required></label><label>After date<input name="period_2" type="date" required></label></div><label>Area boundary · GeoPackage or GeoJSON<input name="boundary" type="file" accept=".gpkg,.geojson" required></label><details><summary>Scene classification masks (optional)</summary><div class="form-grid"><label>Before SCL<input name="scl_before" type="file" accept=".tif,.tiff"></label><label>After SCL<input name="scl_after" type="file" accept=".tif,.tiff"></label></div></details><p class="field-help">Band order: B02, B03, B04, B08, B11, B12. The first image must use a projected metre-based CRS and DN / 10000 reflectance. Without SCL masks, clouds and shadows are not automatically removed.</p><div class="form-actions"><span id="importStatus" role="status"></span><button type="submit" class="primary-button">Process image pair <span aria-hidden="true">→</span></button></div></form></div><aside><div class="content-card"><h2>Available runs</h2><div id="recentRuns" class="recent-runs"><p>Loading runs…</p></div></div><div class="hint-card"><h3>What happens next</h3><p>The service checks that the images and boundary overlap, aligns the second image, and creates a new review run. A run is a rule-based candidate list, not a trained model or verified construction inventory.</p></div></aside></div></section>
    <section id="page-results" class="page content-page" aria-labelledby="resultsTitle"><div class="page-heading"><div><h1 id="resultsTitle">Results &amp; exports</h1><p id="resultsSubtitle">New Tashkent · exploratory rule-based analysis</p></div></div><div class="overview-metrics"><div class="metric-card"><strong id="resultCount">—</strong><b>Candidate sites</b><small>Post-filter physical changes</small></div><div class="metric-card"><strong id="resultArea">—</strong><b>Candidate area</b><small>Approximate, inside the area boundary</small></div><div class="metric-card"><strong id="resultDiagnostic">—</strong><b>Diagnostic points</b><small id="resultDiagnosticNote">Exploratory image-based check</small></div></div><div class="content-grid results-grid"><div class="content-card"><h2>Image-based diagnostic</h2><p id="validationNote">These 26 reference labels are image-derived, not field-verified. An earlier diagnostic was viewed before the crop filter was refined, so these results are exploratory.</p><div id="validationStats" class="diagnostic-list"></div><h3>Method provenance</h3><p><strong>Active detector: V0 mathematical baseline.</strong> The deployed engine uses spectral and spatial rules. V1 was independently trained on synthetic examples but failed real-image transfer testing. V2 is a custom 488,433-parameter Siamese U-Net whose architecture has passed engineering tests; real-data training is pending. No independently established construction detection accuracy is claimed.</p></div><div class="content-card"><h2>Download results</h2><p>These files contain the full post-filter candidate set for this run.</p><div class="download-list"><a id="queueDownload" href="../outputs/review_queue.csv" download><strong>Review queue</strong><small>CSV · all candidate sites</small><span>↓</span></a><a id="polygonsDownload" href="../outputs/candidate_sites.gpkg" download><strong>Candidate polygons</strong><small>GeoPackage · projected CRS</small><span>↓</span></a><a id="summaryDownload" href="../outputs/summary_metrics.csv" download><strong>Summary metrics</strong><small>CSV · count and area</small><span>↓</span></a><a id="validationDownload" href="../outputs/validation_results.csv" download><strong>Diagnostic points</strong><small>CSV · 26 image-based references</small><span>↓</span></a><a id="annotationDownload" href="/api/annotations?run=pilot" download="team_visual_annotations.json"><strong>Team visual annotations</strong><small>JSON · saved locally by reviewers</small><span>↓</span></a></div></div></div><div class="limitation"><h3>How to read this result</h3><p>Physical change is not proof of construction or legal status. Crop turnover can create false alerts, and filtering can miss real changes. Every detector alert remains <code>requires_review</code>; team visual annotations are separate and do not establish permit status.</p></div></section>
<section id="page-studio" class="page studio-page" aria-label="Research Studio">
  <div id="researchStudioHost"></div>
</section>
  </main>
  <nav class="mobile-nav" aria-label="Mobile navigation"><button data-page="overview">Home</button><button data-page="review">Monitor</button><button data-page="comparisons">Analysis</button><button data-page="results">Reports</button><button data-page="studio">Research</button></nav>
  <script src="./research-studio.js" defer></script>
  <script src="./app.js?v=20261206034016" defer></script>
  <script src="./orbital.js" defer></script>
  <script src="./motion.js?v=1796511622" defer></script>

<!-- STELLAR_QUEUE_RESTORE -->
<script>
document.addEventListener('DOMContentLoaded', () => {
    const queue = document.getElementById('queuePanel');
    const page = document.getElementById('page-review');
    const collapse = document.getElementById('collapseQueue');
    const toggle = document.getElementById('toggleQueue');

    if (!queue || !page || !collapse || !toggle) return;

    const restore = document.createElement('button');

    restore.id = 'stellarRestoreQueue';
    restore.type = 'button';
    restore.className = 'stellar-restore-queue';
    restore.title = 'Expand review queue';
    restore.setAttribute(
        'aria-label', 'Expand review queue'
    );
    restore.setAttribute('aria-controls', 'queuePanel');

    restore.innerHTML = `
        <svg viewBox="0 0 24 24" width="21" height="21"
             fill="none" stroke="currentColor"
             stroke-width="1.6"
             stroke-linecap="round"
             stroke-linejoin="round">
          <rect x="3" y="4" width="18" height="16" rx="3"/>
          <path d="M9 4v16 M13 9l3 3-3 3"/>
        </svg>`;

    restore.hidden = true;
    page.appendChild(restore);

    collapse.innerHTML = `
        <svg viewBox="0 0 24 24" width="18" height="18"
             fill="none" stroke="currentColor"
             stroke-width="1.6"
             stroke-linecap="round"
             stroke-linejoin="round">
          <rect x="3" y="4" width="18" height="16" rx="3"/>
          <path d="M9 4v16 M16 9l-3 3 3 3"/>
        </svg>`;

    function syncQueue() {
        const collapsed =
            queue.classList.contains('collapsed') ||
            queue.hidden;

        restore.hidden =
            !collapsed || window.innerWidth <= 700;

        collapse.setAttribute(
            'aria-expanded', String(!collapsed)
        );

        toggle.setAttribute(
            'aria-expanded', String(!collapsed)
        );
    }

    restore.addEventListener('click', () => {
        queue.hidden = false;
        queue.classList.remove('collapsed');
        syncQueue();

        window.dispatchEvent(new Event('resize'));

        requestAnimationFrame(() => collapse.focus());
    });

    new MutationObserver(syncQueue).observe(queue, {
        attributes: true,
        attributeFilter: ['class', 'hidden']
    });

    window.addEventListener('resize', syncQueue);

    syncQueue();
});
</script>


<!-- STELLAR_REFINED_CONTROLS -->
<script>
document.addEventListener('DOMContentLoaded', () => {
    const get = id => document.getElementById(id);

    const icons = {
        zoomOut: '<path d="M5 12h14"/>',
        zoomIn: '<path d="M5 12h14M12 5v14"/>',
        resetView: '<path d="M9 4H4v5M15 4h5v5M4 15v5h5M20 15v5h-5"/>',
        focusSite: '<circle cx="12" cy="12" r="7"/><circle cx="12" cy="12" r="2"/><path d="M12 2v3M12 19v3M2 12h3M19 12h3"/>'
    };

    for (const [id, path] of Object.entries(icons)) {
        const button = get(id);
        if (!button) continue;

        const label = id === 'resetView'
            ? 'Fit'
            : id === 'focusSite' ? 'Focus' : '';

        button.innerHTML = `
            <svg width="17" height="17"
                 viewBox="0 0 24 24"
                 fill="none" stroke="currentColor"
                 stroke-width="1.8"
                 stroke-linecap="round"
                 stroke-linejoin="round"
                 aria-hidden="true">${path}</svg>
            ${label ? `<span>${label}</span>` : ''}
        `;

        button.title = button.getAttribute('aria-label');
    }

    const box = document.querySelector(
        '#page-review .compare-box'
    );

    if (!box) return;

    const range = get('compare');

    function updateRange() {
        if (!range) return;
        range.style.setProperty(
            '--position', range.value + '%'
        );
    }

    if (range) {
        range.addEventListener('input', updateRange);
        updateRange();
    }

    function refineLayers() {
        box.querySelectorAll(
            'input[data-v40-layer]'
        ).forEach(input => {
            const label = input.closest('label');
            if (label) {
                label.classList.add('stellar-layer-chip');
            }
        });
    }

    new MutationObserver(refineLayers).observe(box, {
        childList: true,
        subtree: true
    });

    refineLayers();
});
</script>
\n<script src="./analysis.js?v=1796512473"></script>
</body>
</html>


/* STARKSTELLAR — INSPECTION LAYOUT */

#page-review #detailPanel.open {
    display: flex !important;
    flex-direction: column !important;
    min-height: 0 !important;
    overflow: hidden !important;
    background: #202a2c !important;
}

/* Fixed header, independent of scrollable content */

#detailPanel > .detail-top {
    position: static !important;
    display: grid !important;
    grid-template-columns: 1fr auto !important;
    grid-template-rows: auto auto !important;

    flex: 0 0 auto !important;
    height: auto !important;
    min-height: 0 !important;
    max-height: none !important;

    align-items: center;
    gap: 10px;
    padding: 16px !important;
    margin: 0 !important;

    transform: none !important;
    background: #202a2c !important;
    border-bottom: 1px solid #ffffff15;
}

#detailPanel > .detail-top > .eyebrow {
    grid-column: 1;
    grid-row: 1;
    position: static !important;
    font-size: 21px;
    color: #fff;
    margin: 0 !important;
}

#detailPanel #closeDetail {
    grid-column: 2;
    grid-row: 1;
    position: static !important;
    width: 30px;
    height: 30px;
    margin: 0 !important;
}

#detailPanel .stellar-candidate-nav {
    grid-column: 1 / -1;
    grid-row: 2;
    position: static !important;
    transform: none !important;

    display: flex !important;
    align-items: center;
    justify-content: center;

    width: 100% !important;
    height: auto !important;
    gap: 12px;
    margin: 0 !important;
    padding: 0 !important;
}

/* Independent evidence scrolling */

#page-review #detailPanel > #detailContent {
    position: static !important;
    display: block !important;
    transform: none !important;

    flex: 1 1 0% !important;
    width: 100% !important;

    min-width: 0 !important;
    min-height: 0 !important;
    height: 0 !important;
    max-height: none !important;

    margin: 0 !important;
    padding: 16px !important;

    box-sizing: border-box;
    overflow-y: auto !important;
    overflow-x: hidden !important;

    scrollbar-width: thin;
    scrollbar-color: #526361 transparent;
}

#detailPanel #detailContent > * {
    position: static !important;
    transform: none !important;
}

/* Candidate identity */

#detailPanel .stellar-inspection-heading {
    display: flex !important;
    justify-content: space-between;
    align-items: center;
    gap: 8px;
    margin: 0 0 6px !important;
}

#detailPanel .stellar-inspection-heading h2 {
    margin: 0 !important;
    font-size: 22px !important;
    line-height: 1.3;
}

#detailPanel .stellar-inspection-class {
    display: inline-flex !important;
    align-items: center;
    gap: 7px;
    margin: 4px 0 12px !important;
}

/* Geographic facts */

#page-review #detailPanel #detailContent .facts {
    display: grid !important;
    grid-template-columns: minmax(0, .8fr) minmax(0, 1.2fr);
    gap: 12px;

    padding: 12px 0 !important;
    margin: 0 0 16px !important;

    border-top: 1px solid #ffffff15;
    border-bottom: 1px solid #ffffff15;
}

#page-review #detailPanel #detailContent .fact {
    background: transparent !important;
    border: 0 !important;
    padding: 0 !important;
    min-width: 0;
}

#detailPanel .fact small {
    display: block;
    margin: 0 0 5px !important;
}

#page-review #detailPanel .fact strong {
    display: block;
    font-size: 13px !important;
    line-height: 1.5;
    overflow-wrap: anywhere;
}

/* Evidence and model scores */

#detailPanel .stellar-section-heading {
    font-size: 13px;
    margin: 0 0 10px !important;
}

#detailPanel #stellarOpenEvidence {
    margin: 10px 0 16px !important;
    min-height: 34px;
}

#page-review #detailPanel #detailContent .v40-evidence {
    padding: 14px 0 !important;
    margin: 0 0 12px !important;
    border: 0 !important;
    border-top: 1px solid #ffffff15 !important;
    background: transparent !important;
}

/* External reference */

#page-review #detailPanel .stellar-external-reference {
    padding: 12px 0 !important;
    margin: 0 !important;
    border: 0 !important;
    border-top: 1px solid #ffffff15 !important;
}

#detailPanel .stellar-external-reference h3 {
    font-size: 13px;
    margin-bottom: 9px;
}

#page-review #detailPanel
.stellar-external-reference .primary-button {
    background: #ffffff08 !important;
    color: #e5ece9 !important;
    min-height: 36px;
    border-radius: 7px;
}

/* Supplementary information */

#page-review #detailPanel .stellar-technical-details,
#page-review #detailPanel #detailContent .review-notes {
    padding: 0 !important;
    margin: 6px 0 !important;
    border: 1px solid #ffffff15 !important;
    border-radius: 8px !important;
    background: #ffffff04 !important;
}

#detailPanel .stellar-technical-details summary,
#detailPanel .review-notes summary {
    padding: 12px !important;
    font-size: 12px;
    cursor: pointer;
}

#page-review #detailPanel #detailContent .caution {
    margin: 12px 0 !important;
    padding: 10px 12px !important;

    border: 0 !important;
    border-left: 2px solid #b69765 !important;

    background: #d4ad7208 !important;
    color: #dbc8a8 !important;

    font-size: 11px;
    line-height: 1.6;
}


/* STELLAR_INSPECTION_UTILITIES */

#page-review #detailPanel .stellar-utilities {
    display: block !important;
    margin: 12px 0 0 !important;
    padding: 13px 0 0 !important;
    border-top: 1px solid #ffffff15;
}

#page-review #detailPanel .stellar-utilities-title {
    font-size: 10px !important;
    font-weight: 500;
    letter-spacing: .1em;
    text-transform: uppercase;
    color: #aebbb8 !important;
    margin: 0 0 10px !important;
}

#page-review #detailPanel .stellar-utility-link {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 11px 2px;
    text-decoration: none;
    color: #e5ece9;
    border-bottom: 1px solid #ffffff15;
}

#page-review #detailPanel .stellar-utility-link span {
    flex: 1;
    min-width: 0;
}

#page-review #detailPanel .stellar-utility-link strong {
    display: block;
    font-size: 13px;
    font-weight: 500;
}

#page-review #detailPanel .stellar-utility-link small {
    display: block;
    font-size: 10px;
    margin-top: 3px;
}

#page-review #detailPanel .stellar-utilities svg {
    color: #aebbb8;
    flex-shrink: 0;
}

#page-review #detailPanel .stellar-utility-accordion {
    background: transparent !important;
    border: 0 !important;
    border-bottom: 1px solid #ffffff15 !important;
    border-radius: 0 !important;
    margin: 0 !important;
    padding: 0 !important;
}

#page-review #detailPanel .stellar-utility-accordion summary {
    display: flex !important;
    align-items: center;
    justify-content: flex-start;
    gap: 10px;
    background: transparent !important;
    padding: 13px 2px !important;
    font-size: 12px;
    font-weight: 500;
}

#page-review #detailPanel .stellar-utility-accordion summary span {
    flex: 1;
}

#page-review #detailPanel .stellar-utility-accordion summary::before {
    display: none;
}

#page-review #detailPanel .stellar-utility-accordion summary::after {
    content: "";
    width: 6px;
    height: 6px;
    border-right: 1.5px solid #aebbb8;
    border-bottom: 1.5px solid #aebbb8;
    transform: rotate(45deg);
    margin-right: 4px;
    transition: transform .2s;
}

#page-review #detailPanel .stellar-utility-accordion[open] summary::after {
    transform: rotate(225deg);
}

#page-review #detailPanel .stellar-utility-note {
    display: flex;
    align-items: flex-start;
    gap: 8px;
    margin: 14px 0 5px;
    padding: 0;
    background: transparent;
    border: 0;
}

#page-review #detailPanel .stellar-utility-note svg {
    color: #c7b38e;
    width: 15px;
    height: 15px;
    margin-top: 2px;
}

#page-review #detailPanel .stellar-utility-note p {
    color: #aebbb8 !important;
    font-size: 10px !important;
    line-height: 1.6;
    margin: 0 0 5px;
}

#page-review #detailPanel .stellar-utility-link:hover,
#page-review #detailPanel .stellar-utility-accordion summary:hover {
    color: #ffffff;
    background: #ffffff05 !important;
}


/* STELLAR — MINIMAL MAPS ACTION */

#page-review #detailPanel .stellar-utilities-title {
    display: none !important;
}

#page-review #detailPanel .stellar-utility-link {
    display: flex !important;
    justify-content: center;
    align-items: center;
    background: #ffffff !important;
    color: #202a2c !important;
    border: 1px solid #ffffff !important;
    border-radius: 8px;
    padding: 11px 14px;
    margin: 0 0 10px;
    font-size: 13px;
    font-weight: 600;
    text-decoration: none;
    transition: background .2s ease;
}

#page-review #detailPanel .stellar-utility-link:hover {
    background: #dce5e1 !important;
}


/* STELLAR — NEUTRAL CLASSIFICATION LABEL */

#page-review #detailPanel .stellar-inspection-class {
    color: #b6c3c1 !important;
    font-size: 12px;
    font-weight: 500;
    letter-spacing: .1px;
    background: transparent !important;
    border: none !important;
}

#page-review #detailPanel
.stellar-inspection-class::before {
    display: none !important;
    content: none !important;
}


/* STARKSTELLAR — ORBITAL MOTION SYSTEM */

#orbitalLanding::before {
    background: #080f16;
    animation: none;
}

.stellar-earth-video {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: center;
    z-index: -3;
    pointer-events: none;
    filter: saturate(.8) brightness(.85);
}

#orbitalLanding::after {
    background:
        linear-gradient(
            90deg,
            rgba(3,10,17,.72),
            rgba(3,10,17,.15) 70%
        ),
        linear-gradient(
            0deg,
            #080f16 0%,
            transparent 55%
        );
}

#orbitalLanding {
    background: #080f16;
    min-height: calc(100svh - 62px);
}

#orbitalLanding h1 {
    font-size: clamp(52px, 7vw, 120px);
    font-weight: 400;
    letter-spacing: -.055em;
}

#orbitalLanding h1 em {
    color: #d1e0e9;
}

#orbitalLanding .orbital-lead {
    color: #d0d8df;
}

.stellar-grid {
    inset: 32px;
    background-size: 10% 16.66%;
    opacity: .7;
}

.stellar-footage-credit {
    position: absolute;
    right: 35px;
    bottom: 15px;
    font-size: 10px;
    color: #cbd4db;
    letter-spacing: .04em;
    text-decoration: none;
    opacity: .75;
}

/* Integrated navigation */

body:has(#page-overview.active #orbitalLanding:not([hidden])) .topbar {
    background: #080f16;
    border-bottom-color: #ffffff18;
    color: #f1f4f5;
}

body:has(#page-overview.active #orbitalLanding:not([hidden])) .brand strong {
    color: #f1f4f5;
}

body:has(#page-overview.active #orbitalLanding:not([hidden])) .brand small {
    color: #a6b4be;
}

body:has(#page-overview.active #orbitalLanding:not([hidden])) .primary-nav button {
    color: #b3c0c8;
}

body:has(#page-overview.active #orbitalLanding:not([hidden])) .primary-nav button.active {
    color: #ffffff;
}

body:has(#page-overview.active #orbitalLanding:not([hidden])) .run-pill {
    background: #ffffff09;
    color: #d0d9df;
    border-color: #ffffff20;
}

.topbar,
.topbar button,
.brand strong,
.brand small,
.run-pill {
    transition:
        background-color .45s ease,
        color .45s ease,
        border-color .45s ease;
}

/* Lightweight page transitions */

.page.stellar-enter {
    animation:
        stellar-page-in .55s
        cubic-bezier(.2,.7,.2,1) both;
}

@keyframes stellar-page-in {
    from {
        opacity: .15;
        transform: translateY(8px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

::view-transition-old(root) {
    animation: stellar-exit .25s ease both;
}

::view-transition-new(root) {
    animation: stellar-arrive .45s ease both;
}

@keyframes stellar-exit {
    to { opacity: 0; }
}

@keyframes stellar-arrive {
    from { opacity: 0; }
    to { opacity: 1; }
}

@media(max-width:700px) {
    #orbitalLanding h1 {
        font-size: clamp(45px,10vw,76px);
    }

    .stellar-footage-credit {
        right: 15px;
        bottom: 8px;
    }

    .stellar-grid {
        inset: 14px;
    }
}

@media(prefers-reduced-motion:reduce) {
    .page.stellar-enter,
    ::view-transition-old(root),
    ::view-transition-new(root) {
        animation: none !important;
    }

    .stellar-earth-video {
        display: none;
    }

    #orbitalLanding::before {
        background:
          url("./intelligence-data/v35/after.png")
          center / cover;
    }
}


/* STELLAR — CINEMATIC LOADING OPTIMISATION */

#orbitalLanding::before {
    background:
        #080f16
        url("./assets/cinematic/earth-borderless-poster.jpg")
        center / cover no-repeat;
    filter: saturate(.8) brightness(.85);
}

.stellar-earth-video {
    transition: opacity .85s ease;
}

@media(prefers-reduced-motion:reduce) {
    .stellar-earth-video {
        transition: none;
    }
}



/* STARKSTELLAR — BRAND IDENTITY */

.brand-mark.stellar-brand-mark {
    width: 44px;
    height: 44px;
    flex-shrink: 0;
    background: transparent !important;
    border: none;
    box-shadow: none;
    border-radius: 10px;
    overflow: hidden;
    padding: 0;
}

.stellar-brand-mark img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform .4s ease;
}

.brand:hover .stellar-brand-mark img {
    transform: scale(1.08);
}

@media(prefers-reduced-motion:reduce) {
    .stellar-brand-mark img {
        transition: none;
    }
}


/* STELLAR_VECTOR_BRAND */

.brand-mark.stellar-vector-mark {
    width: 44px;
    height: 44px;
    flex-shrink: 0;
    display: grid;
    place-items: center;
    background: transparent !important;
    border: none;
    box-shadow: none;
    padding: 0;
    color: #263b49;
    overflow: visible;
}

body:has(#page-overview.active)
.stellar-vector-mark {
    color: #e2e8ef;
}

.stellar-vector-mark svg {
    width: 100%;
    height: 100%;
    transition: transform .5s ease;
}

.brand:hover .stellar-vector-mark svg {
    transform: rotate(-8deg);
}

@media(prefers-reduced-motion:reduce) {
    .stellar-vector-mark svg {
        transition: none;
    }
    .brand:hover .stellar-vector-mark svg {
        transform: none;
    }
}

/* STELLAR — NAVIGATION ALIGNMENT */

.topbar {
    align-items: center !important;
    min-height: 72px;
    box-sizing: border-box;
}

.topbar .brand {
    display: flex;
    align-items: center !important;
    align-self: center;
    margin-block: 0;
    padding-block: 0;
}

.topbar .brand > span:last-child {
    display: flex;
    flex-direction: column;
    justify-content: center;
    gap: 3px;
}

.topbar .brand strong {
    line-height: 1.2;
    margin: 0;
}

.topbar .brand small {
    line-height: 1.3;
    margin: 0;
}

@media(max-width: 600px) {
    .topbar {
        min-height: 62px;
    }

    .topbar .brand small {
        display: none;
    }
}


/* STELLAR — SEAMLESS OVERVIEW RETURN */

#page-overview.stellar-enter {
    animation: none !important;
}

#page-overview #orbitalLanding {
    background-color: #080f16;
    isolation: isolate;
}

#orbitalLanding::before {
    z-index: -4;
}

#orbitalLanding .stellar-earth-video {
    z-index: -3;
    backface-visibility: hidden;
    -webkit-backface-visibility: hidden;
}

#page-overview.active {
    opacity: 1 !important;
    transform: none !important;
}



/* STELLAR_FRAME_CONTINUITY */

#orbitalLanding .stellar-earth-video {
    transition: none !important;
    animation: none !important;
}

#orbitalLanding .stellar-frozen-frame {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: center;
    pointer-events: none;
    z-index: -3;
    filter: saturate(.8) brightness(.85);
    transition: none !important;
}

#orbitalLanding::before {
    animation: none !important;
    transform: none !important;
    z-index: -4;
}

#page-overview.stellar-enter {
    animation: none !important;
}

@media(prefers-reduced-motion:reduce) {
    #orbitalLanding .stellar-frozen-frame,
    #orbitalLanding .stellar-earth-video {
        display: none !important;
    }
}


/* Remove decorative cinematic grid */

#orbitalLanding .stellar-grid {
    display: none !important;
}


/* STELLAR — SEAMLESS HERO ALIGNMENT */

#page-overview.active {
    padding: 0 !important;
    margin: 0 !important;
    gap: 0 !important;
}

#page-overview #orbitalLanding {
    margin-top: 0 !important;
    border-top: 0 !important;
    top: 0 !important;
}

#orbitalLanding .stellar-earth-video,
#orbitalLanding .stellar-frozen-frame,
#orbitalLanding::before {
    inset: 0 !important;
}

body:has(#page-overview.active) .topbar {
    margin-bottom: 0 !important;
}



/* STELLAR_HERO_EDGE_ALIGNMENT */

body:has(#page-overview.active) > main {
    padding: 0 !important;
    margin: 0 !important;
    gap: 0 !important;
}

#page-overview.active {
    padding: 0 !important;
    margin: 0 !important;
    animation: none !important;
    border: 0 !important;
}

#page-overview.active #orbitalLanding:not([hidden]) {
    position: relative !important;
    margin: 0 !important;
    top: 0 !important;
    border: 0 !important;
    border-radius: 0 !important;
    overflow: hidden;
}

#orbitalLanding .stellar-earth-video,
#orbitalLanding .stellar-frozen-frame {
    position: absolute !important;
    inset: 0 !important;
    margin: 0 !important;
    padding: 0 !important;
    width: 100% !important;
    height: 100% !important;
    display: block;
    object-fit: cover;
}

@media(prefers-reduced-motion: reduce) {
    #orbitalLanding .stellar-earth-video,
    #orbitalLanding .stellar-frozen-frame {
        display: none !important;
    }
}



/* STELLAR_IMMERSIVE_NAVIGATION */

:root {
    --stellar-nav-height: 72px;
}

/* Navigation becomes part of the cinematic scene. */

body:has(#page-overview.active #orbitalLanding:not([hidden]))
.topbar {
    position: fixed !important;
    top: 0;
    left: 0;
    right: 0;
    z-index: 100;

    height: var(--stellar-nav-height);
    background: transparent !important;
    border-bottom: 1px solid transparent !important;
    box-shadow: none !important;

    transition:
        background-color .35s ease,
        border-color .35s ease,
        backdrop-filter .35s ease;
}

/* Subtle readability gradient behind navigation. */

body:has(#page-overview.active #orbitalLanding:not([hidden]))
.topbar::before {
    content: "";
    position: absolute;
    inset: 0 0 -35px;
    background: linear-gradient(
        to bottom,
        rgba(3, 9, 15, .65),
        transparent
    );
    pointer-events: none;
    z-index: -1;
}

/* Full-height cinematic background. */

#page-overview.active:has(#orbitalLanding:not([hidden])) {
    min-height: 100svh !important;
    padding: 0 !important;
    margin: 0 !important;
}

#page-overview.active #orbitalLanding:not([hidden]) {
    min-height: 100svh !important;
    box-sizing: border-box;
    padding-top: calc(
        var(--stellar-nav-height) + 32px
    ) !important;
}

/* Clean editorial navigation typography. */

body:has(#page-overview.active)
.topbar .primary-nav button {
    position: relative;
    border-bottom: none !important;
    font-weight: 500;
    transition: color .2s ease;
}

body:has(#page-overview.active)
.topbar .primary-nav button:hover {
    color: #ffffff;
}

body:has(#page-overview.active)
.topbar .primary-nav button::after {
    content: "";
    position: absolute;
    bottom: 17px;
    left: 0;
    right: 0;
    height: 1px;
    background: #ffffff;
    transform: scaleX(0);
    opacity: 0;
    transition: transform .25s ease, opacity .25s ease;
}

body:has(#page-overview.active)
.topbar .primary-nav button.active::after {
    transform: scaleX(1);
    opacity: .85;
}

/* Minimal observation status. */

body:has(#page-overview.active)
.topbar .run-pill {
    background: transparent !important;
    border-color: transparent !important;
    box-shadow: none !important;
    font-weight: 500;
}

/* Solid navigation when scrolling. */

body.stellar-nav-scrolled:has(#page-overview.active #orbitalLanding:not([hidden]))
.topbar {
    background: rgba(8, 15, 22, .94) !important;
    border-bottom-color: #ffffff15 !important;
    -webkit-backdrop-filter: blur(16px);
    backdrop-filter: blur(16px);
}

body.stellar-nav-scrolled .topbar::before {
    opacity: 0;
}

@media(max-width: 600px) {
    :root {
        --stellar-nav-height: 62px;
    }

    #page-overview.active #orbitalLanding:not([hidden]) {
        padding-top: 86px !important;
    }
}

@media(prefers-reduced-motion: reduce) {
    .topbar,
    .topbar .primary-nav button::after {
        transition: none !important;
    }
}


/* Hide experimental status on Overview only */

body:has(#page-overview.active) .topbar .run-pill {
    visibility: hidden !important;
    pointer-events: none;
}

(()=>{
    'use strict';

    const landing =
        document.getElementById('orbitalLanding');

    if(!landing) return;

    const reduced = matchMedia(
        '(prefers-reduced-motion: reduce)'
    );

    const video = document.createElement('video');

    video.className = 'stellar-earth-video';
    video.src = './assets/cinematic/earth-optimized.mp4';
    video.poster = "./assets/cinematic/earth-borderless-poster.jpg";
    video.muted = true;
    video.defaultMuted = true;
    video.autoplay = true;
    video.loop = true;
    video.playsInline = true;
    video.preload = 'auto';

    video.setAttribute('muted','');
    video.setAttribute('playsinline','');
    video.setAttribute('aria-hidden','true');




    /* STELLAR_FRAME_CONTINUITY */

    video.style.opacity = '0';

    landing.prepend(video);

    const frozenFrame = document.createElement('canvas');

    frozenFrame.className = 'stellar-frozen-frame';
    frozenFrame.setAttribute('aria-hidden', 'true');
    frozenFrame.style.opacity = '0';

    video.after(frozenFrame);

    let generation = 0;
    let frameRequest = null;

    function cancelPendingFrame() {
        generation++;

        if (
            frameRequest !== null &&
            video.cancelVideoFrameCallback
        ) {
            video.cancelVideoFrameCallback(frameRequest);
        }

        frameRequest = null;
    }

    function preserveFrame() {
        cancelPendingFrame();

        if (
            video.readyState >= 2 &&
            video.videoWidth &&
            video.style.opacity === '1'
        ) {
            try {
                frozenFrame.width = 1920;

                frozenFrame.height = Math.round(
                    1920 * video.videoHeight /
                    video.videoWidth
                );

                frozenFrame.getContext('2d').drawImage(
                    video,
                    0, 0,
                    frozenFrame.width,
                    frozenFrame.height
                );

                frozenFrame.style.opacity = '1';

            } catch (error) {
                console.warn(
                    'Frame preservation unavailable.',
                    error
                );
            }
        }

        video.style.opacity = '0';
    }

    function revealFreshFrame(token) {
        if (token !== generation || !visible()) return;

        video.style.opacity = '1';

        requestAnimationFrame(() => {
            requestAnimationFrame(() => {
                if (
                    token === generation &&
                    visible()
                ) {
                    frozenFrame.style.opacity = '0';
                }
            });
        });
    }

    window.stellarBeforeNavigation = function(nextPage) {
        const overview =
            document.getElementById('page-overview');

        if (
            overview.classList.contains('active') &&
            nextPage !== 'overview'
        ) {
            preserveFrame();
        }
    };

    const credit = document.createElement('a');

    credit.className = 'stellar-footage-credit';
    credit.textContent = 'Orbital footage · NASA';
    credit.href =
      'https://science.nasa.gov/svs/4k-video-from-the-iss-april-2016/';
    credit.target = '_blank';
    credit.rel = 'noopener noreferrer';

    landing.append(credit);

    function visible(){
        return !document.hidden &&
          !landing.hidden &&
          !reduced.matches &&
          document.getElementById('page-overview')
            .classList.contains('active');
    }



    function syncVideo() {
        cancelPendingFrame();

        const token = generation;

        if (!visible()) {
            video.pause();
            return;
        }

        video.play().then(() => {
            if (
                token !== generation ||
                !visible()
            ) return;

            if (video.requestVideoFrameCallback) {
                frameRequest =
                    video.requestVideoFrameCallback(() => {
                        frameRequest = null;
                        revealFreshFrame(token);
                    });
            } else {
                requestAnimationFrame(() => {
                    revealFreshFrame(token);
                });
            }

        }).catch(() => {
            // The frozen frame or poster remains visible.
            console.info(
                'Orbital autoplay unavailable.'
            );
        });
    }

    video.addEventListener('error',()=>{
        video.style.display = 'none';

        landing.style.background =
          '#080f16 url("./intelligence-data/v35/after.png") center/cover';

        credit.hidden = true;

        console.warn('Orbital footage unavailable.');
    });

    document.addEventListener(
        'visibilitychange',
        syncVideo
    );

    reduced.addEventListener('change',syncVideo);

    const pages = [
        ...document.querySelectorAll('.page')
    ];

    let previous = null;

    function updatePage(){

        const current = pages.find(
            p=>p.classList.contains('active')
        );

        if(current && current !== previous){

            if(previous &&
       current.id !== 'page-overview' &&
       !reduced.matches){

                current.classList.remove(
                    'stellar-enter'
                );

                void current.offsetWidth;

                current.classList.add(
                    'stellar-enter'
                );

                current.addEventListener(
                    'animationend',
                    ()=>current.classList.remove(
                        'stellar-enter'
                    ),
                    {once:true}
                );
            }

            previous = current;
            syncVideo();
        }
    }

    const observer = new MutationObserver(
        updatePage
    );

    pages.forEach(page=>{
        observer.observe(page,{
            attributes:true,
            attributeFilter:['class']
        });
    });

    updatePage();
    syncVideo();

    console.info('Starkstellar motion system ready.');

})();


/* STELLAR_NAV_SCROLL_STATE */

(function installImmersiveNavigation() {
    const overview =
        document.getElementById('page-overview');

    const landing =
        document.getElementById('orbitalLanding');

    if (!overview || !landing) return;

    function syncNavigation() {
        const active =
            overview.classList.contains('active') &&
            !landing.hidden;

        document.body.classList.toggle(
            'stellar-nav-scrolled',
            active && window.scrollY > 24
        );
    }

    window.addEventListener(
        'scroll',
        syncNavigation,
        { passive: true }
    );

    new MutationObserver(syncNavigation).observe(
        overview,
        {
            attributes: true,
            attributeFilter: ['class']
        }
    );

    new MutationObserver(syncNavigation).observe(
        landing,
        {
            attributes: true,
            attributeFilter: ['hidden']
        }
    );

    syncNavigation();
})();

/* Desktop editorial landing, isolated from the analysis workspace. */
.orbital-landing{color:#20352c;padding:24px 0 6px;--orbital-green:#245541}
.orbital-kicker{display:flex;justify-content:space-between;align-items:center;gap:12px;color:#52735f;font-size:11px;letter-spacing:.19em;font-weight:700}
.orbital-kicker span:first-child:before{content:"";display:inline-block;width:32px;height:2px;background:#39775a;margin-right:14px;vertical-align:middle}
.orbital-kicker span:last-child{letter-spacing:.04em;color:#718278;font-weight:500}
#orbitalTitle{font-size:clamp(42px,5.1vw,76px);line-height:1.07;letter-spacing:-.055em;margin:25px 0 20px;font-weight:750}
#orbitalTitle em{font-style:normal;color:#39775a}
.orbital-lead{max-width:690px;font-size:17px;line-height:1.7;color:#586e60;margin:0}
.orbital-actions{display:flex;align-items:center;gap:27px;flex-wrap:wrap;margin:25px 0 31px}
.orbital-actions button{font-size:14px;font-weight:700;border:0;min-height:45px;color:#245541;background:transparent;padding:10px 0}
#orbitalExplore{background:#245541;color:white;padding:13px 27px;border-radius:8px}#orbitalExplore:hover{background:#193d2d}#orbitalMethod:hover{text-decoration:underline}
.orbital-figure{margin:0}.orbital-comparison{position:relative;height:clamp(230px,26vw,360px);overflow:hidden;background:#dfe8df;border-radius:6px;isolation:isolate}
.orbital-comparison img{position:absolute;inset:0;width:100%;height:100%;object-fit:cover;object-position:center;user-select:none;pointer-events:none}
.orbital-comparison .orbital-before{clip-path:inset(0 calc(100% - var(--split)) 0 0)}
.orbital-date{position:absolute;top:16px;padding:8px 11px;background:#fff;color:#245541;border-radius:5px;font-size:11px;font-weight:750;letter-spacing:.05em;pointer-events:none}.orbital-date.before{left:16px}.orbital-date.after{right:16px}
.orbital-divider{position:absolute;left:var(--split);top:0;bottom:0;width:2px;background:white;pointer-events:none;transform:translateX(-50%)}.orbital-divider span{position:absolute;top:50%;left:50%;transform:translate(-50%,-50%);display:grid;place-items:center;background:#245541;color:white;border:2px solid white;border-radius:50%;width:36px;height:36px;font-size:19px}
#orbitalSwipe{position:absolute;inset:0;width:100%;height:100%;margin:0;opacity:0;cursor:ew-resize} .orbital-comparison:focus-within{outline:3px solid #39775a;outline-offset:3px}
.orbital-figure figcaption{display:flex;justify-content:space-between;gap:10px;font-size:12px;color:#718278;margin:11px 0 25px;line-height:1.5}
.orbital-figures{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));border-top:1px solid #d5e1d7;padding:24px 0;gap:25px}.orbital-figures>div+div{border-left:1px solid #d5e1d7;padding-left:30px}.orbital-figures strong,.orbital-figures small{display:block}.orbital-figures strong{font-size:clamp(24px,3vw,38px);letter-spacing:-.045em;font-variant-numeric:tabular-nums}.orbital-figures small{font-size:13px;color:#718278;margin-top:7px}.orbital-credit{font-size:12px;color:#718278;margin:10px 0 28px}.orbital-pilot-anchor{border-top:1px solid #d5e1d7;padding-top:32px;margin:18px 0 14px;color:#52735f;font-size:11px;letter-spacing:.14em;font-weight:700;scroll-margin-top:20px}
#orbital-splash{position:fixed;inset:0;z-index:9999;overflow:hidden;isolation:isolate;background:transparent;pointer-events:auto;color:white}#orbital-space{position:absolute;inset:0;background:radial-gradient(ellipse at 56% 36%,#19252d,#05090c 72%);overflow:hidden}#orbital-space svg{width:100%;height:100%;display:block}#orbital-flight{transform-origin:center;transform-box:fill-box;animation:orbital-float 4.5s cubic-bezier(.35,.1,.25,1) both}#orbital-name{position:absolute;left:50%;top:50%;transform:translate(-50%,-50%);white-space:nowrap;font-size:clamp(25px,6vw,88px);letter-spacing:.19em;font-weight:500;line-height:1;color:#fff;text-shadow:0 2px 28px #000;opacity:0;animation:orbital-name-in 1.4s .65s ease forwards}#orbital-sub{position:absolute;left:0;right:0;top:calc(50% + clamp(30px,5vw,65px));text-align:center;font-size:clamp(8px,1vw,13px);letter-spacing:.3em;color:#b9cec7;opacity:0;animation:orbital-name-in 1s 1.3s ease forwards}#orbital-skip{position:absolute;bottom:24px;right:25px;background:#101c24aa;color:#fff;border:1px solid #778d94;border-radius:6px;padding:10px 14px;cursor:pointer;font-size:12px}body.orbital-playing .brand>span:last-child>strong{visibility:hidden}body.orbital-playing{overflow:hidden}
@keyframes orbital-float{0%{transform:translate(13%,7%) scale(1.4) rotate(-15deg);opacity:0}20%{opacity:1}65%{transform:translate(0,-3%) scale(1) rotate(3deg);opacity:.85}100%{transform:translate(-35%,-35%) scale(.35) rotate(24deg);opacity:0}}@keyframes orbital-name-in{from{opacity:0;filter:blur(8px)}to{opacity:1;filter:blur(0)}}
@media(max-width:700px){.orbital-landing{padding-top:12px}.orbital-kicker span:last-child{display:none}#orbitalTitle{font-size:clamp(32px,8vw,50px)}.orbital-lead{font-size:15px}.orbital-actions{gap:17px}.orbital-figures{gap:10px}.orbital-figures>div+div{padding-left:10px}.orbital-figures small{font-size:11px}.orbital-figures strong{font-size:clamp(16px,4.6vw,25px)}.orbital-figure figcaption{display:block}.orbital-figure figcaption span{display:block}.orbital-comparison{height:240px}}
@media(prefers-reduced-motion:reduce){#orbital-splash{display:none!important}body.orbital-playing{overflow:auto}body.orbital-playing .brand>span:last-child>strong{visibility:visible}}


/* STELLAR_REALISTIC_INTRO */

#orbital-space {
    background: #030609;
    overflow: hidden;
}

.stellar-spacecraft-scene {
    position: absolute;
    inset: -8%;
    background-image:
        url("./assets/cinematic/spacecraft-4k.jpg");
    background-position: center;
    background-size: cover;
    background-repeat: no-repeat;
    transform-origin: 48% 48%;
    animation: stellar-camera-flight 4.6s
        cubic-bezier(.22,.61,.36,1) both;
    will-change: transform, opacity;
}

#orbital-space::after {
    content: "";
    position: absolute;
    inset: 0;
    background: radial-gradient(
        ellipse at center,
        transparent 25%,
        rgba(0,0,0,.36) 100%
    );
    pointer-events: none;
}

#orbital-name {
    font-family: -apple-system,
        BlinkMacSystemFont,
        "Helvetica Neue", sans-serif;
    font-weight: 400;
    letter-spacing: .18em;
    font-size: clamp(24px,5.5vw,92px);
    text-shadow: 0 2px 30px #000;
    animation: stellar-wordmark-in
        1.4s 1s ease both;
}

#orbital-sub {
    font-weight: 400;
    letter-spacing: .25em;
    animation: stellar-wordmark-in
        1s 1.7s ease both;
}

#orbital-skip {
    background: #080d1280;
    border: 1px solid #ffffff30;
    border-radius: 3px;
    backdrop-filter: blur(12px);
}

@keyframes stellar-camera-flight {
    0% {
        transform:
            scale(1.12)
            translate(3%,2%)
            rotate(-3deg);
        opacity: 0;
    }

    25% {
        opacity: 1;
    }

    65% {
        transform:
            scale(1.02)
            translate(0,0)
            rotate(0deg);
        opacity: 1;
    }

    100% {
        transform:
            scale(.98)
            translate(-2%,-1%)
            rotate(1.5deg);
        opacity: 1;
    }
}

@keyframes stellar-wordmark-in {
    from {
        opacity: 0;
        filter: blur(5px);
    }
    to {
        opacity: 1;
        filter: blur(0);
    }
}

@media(max-width:700px) {
    .stellar-spacecraft-scene {
        background-position: 48% center;
    }

    #orbital-name {
        letter-spacing: .12em;
    }
}

@media(prefers-reduced-motion:reduce) {
    .stellar-spacecraft-scene {
        animation: none !important;
    }
}

(async()=>{
  const get=id=>document.getElementById(id);
  const custom=new URLSearchParams(location.search).get('run');
  const landing=get('orbitalLanding');
  if(!landing)return;
  if(custom && custom!=='pilot'){landing.hidden=true;get('orbitalPilotAnchor').hidden=true;return;}
  const reduced=matchMedia('(prefers-reduced-motion: reduce)').matches;
  const scroll=id=>get(id)?.scrollIntoView({behavior:reduced?'auto':'smooth',block:'start'});

  get('orbitalExplore').onclick=()=>{
    const button=document.querySelector(
      '.primary-nav [data-page="review"]'
    );
    if(button)button.click();
    window.scrollTo(0,0);
  };

  get('orbitalMethod').onclick=()=>{const button=document.querySelector('.primary-nav [data-page="results"]');if(button)button.click();else location.hash='results';window.scrollTo(0,0);};
  const swipe=get('orbitalSwipe'), comparison=get('orbitalComparison');
  function update(){comparison.style.setProperty('--split',swipe.value+'%');}
  swipe.addEventListener('input',update);
  let dragging=false;
  function position(e){const rect=comparison.getBoundingClientRect();swipe.value=Math.max(0,Math.min(100,Math.round(100*(e.clientX-rect.left)/rect.width)));update();}
  swipe.addEventListener('pointerdown',e=>{e.preventDefault();swipe.focus();dragging=true;swipe.setPointerCapture(e.pointerId);position(e);});
  swipe.addEventListener('pointermove',e=>{if(dragging)position(e);});
  for(const event of ['pointerup','pointercancel','lostpointercapture'])swipe.addEventListener(event,()=>dragging=false);
  const count=get('overviewCount');if(count){const sync=()=>get('orbitalCount').textContent=count.textContent;sync();new MutationObserver(sync).observe(count,{childList:true,subtree:true,characterData:true});}
  if(reduced || (location.hash && location.hash!=='#overview'))return;
  try{if(sessionStorage.getItem('starkstellar-orbital-v1'))return;sessionStorage.setItem('starkstellar-orbital-v1','1');}catch(e){}
  const target=document.querySelector('.brand strong');if(!target || typeof target.animate!=='function')return;

  /* STELLAR_DECODE_SYNC */
  const spacecraftAsset = new Image();
  spacecraftAsset.src =
    './assets/cinematic/spacecraft-4k.jpg';

  try {
    await Promise.race([
      spacecraftAsset.decode(),
      new Promise((_, reject) =>
        setTimeout(() => reject(
          new Error('Image loading timeout')
        ), 1800)
      )
    ]);
  } catch(error) {
    console.warn('Intro skipped:', error);
    return;
  }

  if(location.hash &&
     location.hash !== '#overview') return;

  const splash=document.createElement('div');
splash.id='orbital-splash';splash.setAttribute('role','region');splash.setAttribute('aria-label','Starkstellar opening animation');
  splash.innerHTML=`<div id="orbital-space"><div class="stellar-spacecraft-scene" aria-hidden="true"></div></div><div id="orbital-name">STARKSTELLAR</div><div id="orbital-sub">EARTH OBSERVATION &amp; INTELLIGENCE</div><button id="orbital-skip" type="button">Skip intro ↗</button>`;
  document.body.appendChild(splash);document.body.classList.add('orbital-playing');
  let done=false;function finish(){if(done)return;done=true;splash.remove();document.body.classList.remove('orbital-playing');document.removeEventListener('keydown',key);}
  function key(e){if(e.key==='Escape')finish();}document.addEventListener('keydown',key);get('orbital-skip').onclick=finish;
  // Actual shared-element handoff: measure the live navigation text, not a fixed coordinate.
  setTimeout(()=>{if(done)return;try{
    const name=get('orbital-name'), from=name.getBoundingClientRect(), to=target.getBoundingClientRect();
    const computed=getComputedStyle(target);name.style.animation='none';name.style.opacity='1';name.style.left=from.left+'px';name.style.top=from.top+'px';name.style.transform='none';name.style.transformOrigin='top left';name.style.textShadow='none';
    get('orbital-space').animate([{opacity:1},{opacity:0}],{duration:1400,fill:'forwards',easing:'ease-in-out'});get('orbital-sub').animate([{opacity:1},{opacity:0}],{duration:400,fill:'forwards'});
    const sx=to.width/from.width,sy=to.height/from.height;
    const flight=name.animate([{transform:'translate(0,0) scale(1)',color:'#fff',opacity:1},{offset:.85,transform:`translate(${to.left-from.left}px,${to.top-from.top}px) scale(${sx},${sy})`,color:computed.color,opacity:1},{transform:`translate(${to.left-from.left}px,${to.top-from.top}px) scale(${sx},${sy})`,color:computed.color,opacity:0}],{duration:1650,easing:'cubic-bezier(.45,.02,.2,1)',fill:'forwards'});
    flight.finished.then(finish,finish);
  }catch(e){console.warn('Intro handoff:',e);finish();}},2900);
  setTimeout(finish,5400);
})();


(function(){
    window.mountResearchStudio = function(){
        const host = document.getElementById(
            'researchStudioHost'
        );

        if(!host || host.shadowRoot) return;

        const shadow = host.attachShadow({
            mode:'open'
        });

        shadow.innerHTML = "<style>\n*{box-sizing:border-box}:host{display:block;width:100%;margin:0;background:#f5f7f4;color:#20382e;font:15px -apple-system,BlinkMacSystemFont,sans-serif}header{display:flex;justify-content:space-between;padding:20px 5%;background:white;border-bottom:1px solid #dae3da}main{max-width:1450px;margin:auto;padding:25px 4%}h1{font-size:30px;margin:8px 0}small,p{color:#64776b} .pair{display:grid;grid-template-columns:1fr 1fr;gap:16px}.panel{background:white;border:1px solid #dae3da;border-radius:12px;padding:14px}.panel img{width:100%;height: min(48vh,520px);object-fit:contain;background:#17241d;image-rendering:pixelated;border-radius:6px}button{font:inherit;cursor:pointer;border:1px solid #b9cbbb;background:white;color:#20382e;padding:12px;border-radius:8px}button:hover,button.active{background:#245541;color:white}button:disabled{opacity:.4;cursor:default}.choices{display:grid;grid-template-columns:repeat(4,1fr);gap:8px}textarea{width:100%;padding:10px;border:1px solid #b9cbbb;border-radius:8px;font:inherit}.bar{display:flex;gap:10px;align-items:center;justify-content:space-between;margin:12px 0}progress{width:100%;accent-color:#245541}#status{min-height:24px;color:#245541}@media(max-width:700px){.pair{grid-template-columns:1fr}.choices{grid-template-columns:1fr 1fr}}\n\n:host{\n    min-height:calc(100dvh - 76px);\n    isolation:isolate;\n}\n</style><header><strong>STARKSTELLAR / RESEARCH STUDIO</strong><span>Local training annotations</span></header><main><small>V3 · HUMAN REFERENCE DATA</small><h1>Review physical changes</h1><p>Classify only visible evidence inside the outlined region. Use uncertain if ambiguous, mixed if multiple changes cannot be separated. Do not infer legality. Detector scores and provenance are hidden to reduce bias.</p><progress id=\"progress\"></progress><div class=\"bar\"><strong id=\"site\"></strong><span id=\"count\"></span><label><input id=\"outline\" type=\"checkbox\" checked> Boundary outline</label></div><div class=\"pair\"><div class=\"panel\"><strong>17 August 2023</strong><img id=\"before\"></div><div class=\"panel\"><strong>16 August 2025</strong><img id=\"after\"></div></div><p>Same display stretch for both dates. Yellow marks candidate boundary, not verified construction. Native imagery is 10 m; zoom cannot add detail.</p><div class=\"panel\"><strong>Observed change</strong><p>Choose one class (keys 1–7). Infrastructure includes roads; construction means visible building/site development.</p><div class=\"choices\" id=\"choices\"></div><p>Optional evidence note</p><textarea id=\"note\" rows=\"2\" placeholder=\"What changed? What makes you uncertain?\"></textarea><div class=\"bar\"><button id=\"prev\">Previous</button><button id=\"next\">Skip / Next</button><button id=\"save\">Save label &amp; next</button></div><div id=\"status\" role=\"status\"></div></div></main>";

const classes=['construction','agriculture','infrastructure','other_change','no_relevant_change','uncertain','mixed'];let i=0,data=null,choice=null,busy=false;const $=id=>shadow.getElementById(id);const status=t=>$('status').textContent=t;
classes.forEach((c,j)=>{const b=document.createElement('button');b.textContent=(j+1)+' · '+c.replaceAll('_',' ');b.onclick=()=>select(c);$('choices').append(b)});function select(c){choice=c;[...$('choices').children].forEach((b,j)=>b.classList.toggle('active',classes[j]===c))}
function imgs(){if(!data)return;const q='?id='+encodeURIComponent(data.id)+'&outline='+($('outline').checked?1:0);$('before').src='/research-studio/image'+q+'&date=0';$('after').src='/research-studio/image'+q+'&date=1'}
async function load(n){if(busy)return;busy=true;try{const r=await fetch('/research-studio/item?i='+n);if(!r.ok)throw Error(await r.text());data=await r.json();i=data.index;$('site').textContent=data.id+' · '+Math.round(data.area).toLocaleString()+' m²';$('count').textContent=(i+1)+' / '+data.total+' · '+data.completed+' saved';$('progress').max=data.total;$('progress').value=data.completed;$('note').value=data.note||'';select(data.label||null);imgs();$('prev').disabled=i===0;$('next').disabled=i===data.total-1;status('')}catch(e){status(e.message)}finally{busy=false}}
async function save(){if(busy||!choice)return status('Select a label first.');busy=true;try{const r=await fetch('/research-studio/label',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({id:data.id,label:choice,note:$('note').value})});if(!r.ok)throw Error(await r.text());busy=false;await load(Math.min(i+1,data.total-1));status('Label saved locally.')}catch(e){status(e.message)}finally{busy=false}}
$('outline').onchange=imgs;$('prev').onclick=()=>load(i-1);$('next').onclick=()=>load(i+1);$('save').onclick=save;document.addEventListener('keydown',e=>{if(!document.getElementById('page-studio').classList.contains('active'))return;const target=e.composedPath()[0];if(target.matches?.('textarea,input,select,[contenteditable=true]')||busy)return;if(/^[1-7]$/.test(e.key))select(classes[+e.key-1]);if(e.key==='Enter'){e.preventDefault();save()}});load(-1);

    };
})();


/* STARKSTELLAR — OBSERVATION WORKSPACE */

#page-review {
    --rv-bg: #f5f5f2;
    --rv-dark: #202a2c;
    --rv-text: #192526;
    --rv-muted: #687574;
    --rv-line: #e2e5e0;
    --rv-accent: #36534e;

    background: var(--rv-bg);
    color: var(--rv-text);
    gap: 20px;
    padding: 20px;
}

/* DARK OBSERVATION SIDEBAR */

#page-review .queue-panel {
    background: var(--rv-dark);
    color: #f7f9f8;
    border: 1px solid #344143;
    border-radius: 18px;
    box-shadow: 0 8px 24px #1523260b;
    overflow: hidden;
}

#page-review .queue-heading {
    padding: 24px 20px 18px;
    border: 0;
    background: transparent;
}

#page-review .queue-heading h1 {
    color: #fff;
    font-size: 23px;
    font-weight: 600;
    letter-spacing: -.8px;
    line-height: 1.2;
}

#page-review #queueTotal {
    font-size: 13px;
    color: #b6c3c1;
    margin-top: 7px;
}

#page-review .queue-search {
    padding: 4px 16px 14px;
    display: grid;
    gap: 12px;
    background: transparent;
    border: 0;
}

#page-review .queue-search input,
#page-review .queue-search select {
    width: 100%;
    min-height: 43px;
    border: 1px solid #ffffff29;
    background: #ffffff09;
    border-radius: 9px;
    color: #f4f7f6;
    padding: 10px 12px;
    font-size: 13px;
    outline: none;
    color-scheme: dark;
}

#page-review .queue-search input::placeholder {
    color: #aebbb8;
}

#page-review .queue-search input:focus,
#page-review .queue-search select:focus {
    border-color: #a2bbb3;
    background: #ffffff0d;
}

#page-review .queue-search select option {
    background: #202a2c;
    color: #ffffff;
}

#page-review .queue-caption {
    color: #aebbb8;
    font-size: 11px;
    padding: 8px 20px;
    border: 0;
    background: transparent;
}

#page-review .site-list {
    padding: 3px 12px;
    scrollbar-width: thin;
    scrollbar-color: #526361 transparent;
}

#page-review .site-list > * {
    background: transparent;
    border: 1px solid transparent;
    border-bottom-color: #ffffff13;
    border-radius: 8px;
    color: #f0f4f2;
    padding: 15px 12px;
    transition: background .2s, border-color .2s;
}

#page-review .site-list > * strong {
    color: #f4f7f6;
    font-size: 14px;
    font-weight: 600;
    letter-spacing: .1px;
}

#page-review .site-list > * small,
#page-review .site-list > * span {
    color: #b5c2bf;
}

#page-review .site-list > *:hover {
    background: #ffffff0b;
}

#page-review .site-list > *.selected,
#page-review .site-list > *.active,
#page-review .site-list > *[aria-selected="true"],
#page-review .site-list > *.stellar-selected {
    background: #3c514e;
    border-color: #9fb8b1;
}

#page-review .queue-heading .icon-button {
    background: #ffffff08;
    color: #dce5e2;
    border-color: #ffffff25;
}

#page-review .show-more {
    background: transparent;
    color: #e0e8e5;
    border: 0;
    border-top: 1px solid #ffffff17;
    padding: 17px 12px;
    font-size: 12px;
    transition: background .2s;
}

#page-review .show-more:hover {
    background: #ffffff08;
}

/* MAP WORKSPACE */

#page-review .map-area {
    border: 1px solid var(--rv-line);
    border-radius: 18px;
    background: #fff;
    overflow: hidden;
    box-shadow: 0 8px 28px #172b2608;
    min-width: 0;
    position: relative;
}

#page-review .map-head {
    background: #fff;
    border-color: var(--rv-line);
    padding: 17px 20px;
}

#page-review #mapTitle {
    color: var(--rv-text);
    font-size: 18px;
    font-weight: 600;
    letter-spacing: -.5px;
}

#page-review #mapSubtitle {
    color: var(--rv-muted);
    font-size: 12px;
    line-height: 1.5;
}

#page-review #mapCanvas {
    background: #202a2b;
}

#page-review .map-tools {
    gap: 7px;
}

#page-review .map-tools .icon-button {
    background: #ffffffed;
    color: #253634;
    border: 1px solid #dce1dc;
    border-radius: 9px;
    min-width: 35px;
    min-height: 35px;
    box-shadow: 0 2px 8px #00000009;
    transition: background .2s, transform .2s;
}

#page-review .map-tools .icon-button:hover {
    background: #e8eeea;
    transform: translateY(-1px);
}

/* COMPARISON CONTROLS */

#page-review .compare-box {
    background: #fff;
    border-color: var(--rv-line);
    padding: 15px 20px;
    color: var(--rv-text);
}

#page-review .compare-box label {
    font-size: 12px;
    font-weight: 500;
}

#page-review #compareValue {
    font-size: 12px;
    font-variant-numeric: tabular-nums;
}

#page-review #compare {
    accent-color: #36534e;
    cursor: ew-resize;
}

#page-review .compare-box input[type="checkbox"] {
    accent-color: #36534e;
}

/* EVIDENCE PANEL */

#page-review .detail-panel {
    background: #fdfdfb;
    color: var(--rv-text);
    border: 1px solid var(--rv-line);
    border-radius: 18px;
    box-shadow: 0 12px 38px #172b2612;
}

#page-review .detail-top {
    border-color: var(--rv-line);
    padding: 18px;
}

#page-review .detail-top .eyebrow {
    color: #71817d;
    letter-spacing: .13em;
    font-size: 10px;
}

#page-review #detailContent {
    font-size: 13px;
    line-height: 1.6;
}

/* RESPONSIVE WORKSPACE */

@media (max-width: 900px) {
    #page-review {
        padding: 10px;
        gap: 10px;
    }

    #page-review .queue-panel,
    #page-review .map-area,
    #page-review .detail-panel {
        border-radius: 13px;
    }

    #page-review .map-head {
        padding: 14px;
    }

    #page-review .compare-box {
        padding: 12px 14px;
    }
}

@media (prefers-reduced-motion: reduce) {
    #page-review * {
        transition: none !important;
    }
}


/* STELLAR_QUEUE_RESTORE */

#page-review {
    position: relative;
}

#page-review .stellar-restore-queue {
    position: absolute;
    top: 32px;
    left: 30px;
    z-index: 30;

    display: grid;
    place-items: center;

    width: 43px;
    height: 43px;

    background: #202a2c;
    color: #f5f7f6;

    border: 1px solid #455354;
    border-radius: 11px;
    box-shadow: 0 4px 16px #00000020;

    cursor: pointer;
    transition: background .2s, transform .2s;
}

#page-review .stellar-restore-queue[hidden] {
    display: none !important;
}

#page-review .stellar-restore-queue:hover {
    background: #3c514e;
    transform: translateX(2px);
}

#page-review .stellar-restore-queue:focus-visible {
    outline: 2px solid #93b4a8;
    outline-offset: 3px;
}

#page-review:has(#queuePanel.collapsed) .map-head,
#page-review:has(#queuePanel[hidden]) .map-head {
    padding-left: 68px;
}

@media (max-width: 700px) {
    #page-review .stellar-restore-queue {
        display: none !important;
    }
}

@media (prefers-reduced-motion: reduce) {
    #page-review .stellar-restore-queue {
        transition: none;
    }
}


/* STELLAR_REFINED_CONTROLS */

/* Hide redundant button, retain its DOM ID
   for compatibility with existing JavaScript. */

#page-review #toggleQueue {
    display: none !important;
}

#page-review .map-tools {
    display: flex;
    align-items: center;
    gap: 8px;
}

#page-review .map-tools .icon-button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 7px;

    height: 36px;
    min-width: 36px;
    padding: 0 11px;

    border-radius: 8px;
    box-shadow: none;
    font-size: 12px;
    font-weight: 500;
}

#page-review #zoomOut {
    border-radius: 8px 0 0 8px;
}

#page-review #zoomIn {
    border-radius: 0 8px 8px 0;
    margin-left: -9px;
}

#page-review #focusSite {
    background: #263c39;
    color: white;
    border-color: #263c39;
}

#page-review #focusSite:hover {
    background: #3d5752;
}

/* COMPARISON SLIDER */

#page-review .compare-box {
    padding: 18px 22px;
    background: #ffffff;
}

#page-review #compare {
    -webkit-appearance: none;
    appearance: none;
    width: 100%;
    height: 5px;
    border-radius: 10px;
    background: linear-gradient(
        to right,
        #36534e 0%,
        #36534e var(--position, 50%),
        #e3e6e3 var(--position, 50%),
        #e3e6e3 100%
    );
    margin: 15px 0;
    cursor: ew-resize;
}

#page-review #compare::-webkit-slider-thumb {
    -webkit-appearance: none;
    width: 19px;
    height: 19px;
    border: 1px solid #cbd5ce;
    border-radius: 50%;
    background: #ffffff;
    box-shadow: 0 2px 5px #00000018;
    cursor: ew-resize;
}

#page-review #compare::-moz-range-thumb {
    width: 17px;
    height: 17px;
    border: 1px solid #cbd5ce;
    border-radius: 50%;
    background: #ffffff;
}

/* CLASSIFICATION VISIBILITY CHIPS */

#page-review .stellar-layer-chip {
    position: relative;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 7px;

    padding: 8px 12px;
    border: 1px solid #e0e4df;
    border-radius: 7px;

    color: #687571;
    background: #f8f9f7;
    cursor: pointer;
    transition: background .18s,
                border-color .18s,
                color .18s;
}

#page-review .stellar-layer-chip:has(input:checked) {
    color: #263c39;
    background: #e9eeea;
    border-color: #a9bab0;
}

#page-review .stellar-layer-chip:hover {
    border-color: #8fa39a;
}

#page-review .stellar-layer-chip input {
    position: absolute;
    width: 1px;
    height: 1px;
    opacity: 0;
}

#page-review .stellar-layer-chip:focus-within {
    outline: 2px solid #789c8c;
    outline-offset: 2px;
}

#page-review .stellar-layer-chip:not(:has(input:checked)) {
    opacity: .72;
}

#page-review .map-tools button:focus-visible,
#page-review #compare:focus-visible {
    outline: 2px solid #789c8c;
    outline-offset: 3px;
}

@media (max-width: 700px) {
    #page-review .compare-box {
        padding: 12px;
    }

    #page-review .stellar-layer-chip {
        padding: 7px 9px;
        font-size: 11px;
    }

    #page-review .map-tools {
        gap: 5px;
    }

    #page-review .map-tools .icon-button {
        padding: 0 8px;
    }
}

@media (prefers-reduced-motion: reduce) {
    #page-review .stellar-layer-chip {
        transition: none;
    }
}


/* STELLAR_OVERLAY_CONTROLS */

#page-review .stellar-overlay-controls {
    display: grid;
    grid-template-columns: minmax(120px, 1fr) auto;
    align-items: center;
    gap: 18px;
    margin-top: 14px;
    padding-top: 14px;
    border-top: 1px solid #e1e5e1;
}

#page-review .stellar-opacity-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 8px;
}

#page-review #stellarIntensityValue {
    font-size: 12px;
    font-weight: 600;
    color: #36534e;
    font-variant-numeric: tabular-nums;
}

#page-review #stellarOverlayIntensity {
    appearance: none;
    -webkit-appearance: none;
    width: 100%;
    height: 5px;
    border-radius: 10px;
    margin: 7px 0;

    background: linear-gradient(
        to right,
        #36534e var(--intensity, 50%),
        #e3e6e3 var(--intensity, 50%)
    );

    cursor: ew-resize;
}

#page-review #stellarOverlayIntensity::-webkit-slider-thumb {
    appearance: none;
    -webkit-appearance: none;
    width: 17px;
    height: 17px;
    border-radius: 50%;
    border: 1px solid #a9bab0;
    background: #fff;
    box-shadow: 0 2px 6px #00000012;
}

#page-review .stellar-range-labels {
    display: flex;
    justify-content: space-between;
    font-size: 10px;
    color: #71817d;
    margin-top: 5px;
}

#page-review .stellar-mode-control {
    display: grid;
    gap: 6px;
}

#page-review #stellarOverlayMode {
    border: 1px solid #dce3dd;
    border-radius: 7px;
    background: #f7f8f6;
    color: #263c39;
    font-size: 12px;
    padding: 7px 12px;
}

#page-review .stellar-isolate {
    display: flex;
    align-items: center;
    gap: 7px;
    cursor: pointer;
}

/* Match classification legend to the
   higher-contrast map palette. */

#page-review .stellar-layer-chip {
    transition: background .2s, border-color .2s;
}

#page-review .stellar-layer-chip:has(input:checked) {
    background: #e3ebe5;
    border-color: #92aa9a;
    font-weight: 600;
}

@media(max-width: 700px) {
    #page-review .stellar-overlay-controls {
        grid-template-columns: 1fr;
        gap: 10px;
    }
}



/* STELLAR_COMPACT_WORKSPACE */

#page-review .map-area {
    display: grid;
    grid-template-rows: auto minmax(0, 1fr) auto;
    grid-template-columns: minmax(0, 1fr);
    min-height: 0;
}

#page-review .map-head {
    grid-row: 1;
    grid-column: 1;
    padding: 10px 16px;
    padding-right: 245px;
    min-height: 54px;
    box-sizing: border-box;
}

#page-review #mapTitle {
    font-size: 16px;
}

#page-review #mapSubtitle {
    font-size: 11px;
}

#page-review #mapCanvas {
    grid-row: 2;
    grid-column: 1;
    width: 100%;
    height: 100%;
    min-width: 0;
    min-height: 0;
    display: block;
}

#page-review .map-tools {
    position: absolute;
    top: 12px;
    right: 14px;
    z-index: 5;
    gap: 6px;
}

#page-review .map-tools .icon-button {
    min-width: 30px;
    min-height: 30px;
    height: 30px;
    padding: 0 9px;
    font-size: 11px;
}

#page-review #zoomIn {
    margin-left: -7px;
}

/* Compact bottom control deck */

#page-review .compare-box {
    grid-row: 3;
    grid-column: 1;
    position: relative;

    display: grid;
    grid-template-columns: minmax(0,1fr) auto;
    align-items: center;
    column-gap: 12px;
    row-gap: 8px;

    padding: 10px 14px;
    background: #fff;
}

#page-review .stellar-compact-swipe {
    grid-column: 1 / -1;
    display: flex;
    align-items: center;
    gap: 15px;
}

#page-review .stellar-compact-swipe > div {
    display: flex;
    align-items: center;
    gap: 10px;
    white-space: nowrap;
}

#page-review .stellar-compact-swipe label {
    font-size: 11px;
}

#page-review #compare {
    flex: 1;
    width: auto;
    min-width: 40px;
    height: 4px;
    margin: 9px 0;
}

#page-review #compare::-webkit-slider-thumb {
    width: 15px;
    height: 15px;
}

/* Compact classification layer row */

#page-review .stellar-compact-layers {
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    justify-content: flex-start;
    gap: 6px;

    padding: 0;
    margin: 0;
    border: 0;
    font-size: 11px;
    min-width: 0;
}

#page-review .stellar-layer-chip {
    padding: 5px 8px;
    border-radius: 6px;
    font-size: 11px;
    min-height: 26px;
}

#page-review .stellar-layer-chip:not(
    :has(input:checked)
) {
    opacity: .55;
}

/* Expandable display settings */

#page-review .stellar-display-menu {
    grid-column: 2;
    grid-row: 2;
    position: relative;
}

#page-review .stellar-display-menu summary {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 6px;

    list-style: none;
    cursor: pointer;
    background: #f5f7f4;
    color: #263c39;
    border: 1px solid #dce3dd;
    padding: 6px 10px;
    border-radius: 7px;
    font-size: 11px;
    font-weight: 600;
}

#page-review .stellar-display-menu
summary::-webkit-details-marker {
    display: none;
}

#page-review .stellar-display-menu[open]
summary {
    background: #e4ebe5;
    border-color: #92aa9a;
}

#page-review .stellar-display-menu
.stellar-overlay-controls {
    position: absolute;
    bottom: calc(100% + 12px);
    right: 0;
    z-index: 40;

    width: min(310px, calc(100vw - 52px));
    box-sizing: border-box;

    display: grid;
    grid-template-columns: 1fr;
    gap: 14px;

    background: #fff;
    padding: 18px;
    margin: 0;
    border: 1px solid #dce3dd;
    border-radius: 12px;
    box-shadow: 0 8px 30px #14292326;
}

#page-review .stellar-display-menu:not([open])
.stellar-overlay-controls {
    display: none;
}

@media(max-width: 700px) {
    #page-review .map-head {
        padding: 10px 12px;
        padding-right: 170px;
    }

    #page-review .map-tools .icon-button {
        padding: 0 5px;
        min-width: 25px;
    }

    #page-review .map-tools .icon-button span {
        display: none;
    }

    #page-review .stellar-compact-swipe {
        gap: 8px;
    }

    #page-review .compare-box {
        padding: 8px;
        gap: 7px;
    }
}


/* STELLAR — WORKSPACE LAYOUT CORRECTION */

#page-review .map-area {
    display: flex !important;
    flex-direction: column;
    position: relative;
    min-width: 0;
    min-height: 0;
    overflow: hidden;
}

#page-review .map-head {
    position: relative !important;
    inset: auto !important;
    flex: 0 0 auto;
    width: 100%;
    min-width: 0;
    padding: 12px 16px !important;
    padding-right: 235px !important;
    box-sizing: border-box;
}

#page-review .map-head > div {
    width: 100%;
    max-width: none !important;
    min-width: 0;
}

#page-review #mapSubtitle {
    display: block;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}

#page-review #mapCanvas {
    position: relative !important;
    inset: auto !important;
    flex: 1 1 0;
    width: 100% !important;
    height: 0;
    min-height: 0;
    min-width: 0;
    display: block;
}

#page-review .compare-box {
    position: relative !important;
    inset: auto !important;
    flex: 0 0 auto;
    width: 100% !important;
    max-width: 100% !important;
    min-width: 0;
    box-sizing: border-box;
    display: flex !important;
    flex-direction: column;
    align-items: stretch;
    gap: 8px;
    padding: 10px 14px !important;
}

#page-review .stellar-compact-swipe {
    display: flex !important;
    align-items: center;
    width: 100%;
    min-width: 0;
    gap: 12px;
}

#page-review .stellar-compact-swipe > div {
    flex: 0 0 auto;
    width: auto !important;
    gap: 8px;
}

#page-review #compare {
    flex: 1 1 0;
    min-width: 0;
    width: 0 !important;
}

#page-review .stellar-compact-layers {
    display: flex !important;
    flex-wrap: wrap;
    justify-content: flex-start !important;
    align-items: center;
    gap: 6px;
    width: 100%;
    min-width: 0;
    box-sizing: border-box;
}

#page-review .stellar-layer-chip {
    flex: 0 0 auto;
    white-space: nowrap;
    padding: 5px 8px !important;
}

#page-review .stellar-display-menu {
    position: relative;
    align-self: flex-end;
    flex: 0 0 auto;
    margin: 0;
}

#page-review .stellar-display-menu summary {
    min-height: 26px;
    box-sizing: border-box;
}

#page-review .map-tools {
    top: 12px;
    right: 14px;
}

@media(max-width: 700px) {
    #page-review .map-head {
        padding-right: 150px !important;
    }

    #page-review .stellar-compact-swipe {
        gap: 8px;
    }

    #page-review .stellar-compact-layers {
        gap: 4px;
    }
}


/* STELLAR — MINIMAL LOCATION HEADER */

#page-review .map-head {
    min-height: 48px;
    padding-top: 9px !important;
    padding-bottom: 9px !important;
}

#page-review #mapTitle {
    font-size: 17px;
    font-weight: 600;
    letter-spacing: -.4px;
}

#page-review #mapSubtitle {
    font-size: 10px;
    color: #71817d;
    font-variant-numeric: tabular-nums;
    letter-spacing: .3px;
    margin-top: 3px;
}

#page-review #mapSubtitle[hidden] {
    display: none !important;
}



/* STELLAR_REVIEW_V2 */

/* Explicit workspace ordering */

#page-review .map-head {
    order: 0;
    padding: 9px 14px !important;
    padding-right: 270px !important;
    flex: 0 0 auto;
}

#page-review #mapCanvas {
    order: 1;
    flex: 1 1 0;
}

#page-review .compare-box {
    order: 2;
    flex: 0 0 auto;
    gap: 5px;
    padding: 8px 12px !important;
}

#page-review .map-tools {
    padding: 0;
    background: transparent;
    box-shadow: none;
    border: 0;
    top: 10px;
    right: 12px;
}

#page-review #mapTitle {
    font-size: 16px;
}

#page-review #mapSubtitle {
    font-size: 11px;
}

/* Consistent search and filter sizes */

#page-review .queue-search input,
#page-review .queue-search select {
    height: 42px !important;
    min-height: 42px;
    box-sizing: border-box;
    font-size: 13px;
}

/* Compact classification deck */

#page-review .stellar-bottom-row {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 8px;
    width: 100%;
    min-width: 0;
}

#page-review .stellar-bottom-row
.stellar-compact-layers {
    flex: 1;
    width: auto;
}

#page-review .stellar-display-menu {
    align-self: center;
    flex-shrink: 0;
}

#page-review .stellar-layer-chip {
    padding: 4px 7px !important;
    min-height: 24px;
    font-size: 11px;
}

/* Actual observation dates */

#page-review .stellar-observation-dates {
    position: absolute;
    left: 12px;
    right: 12px;
    z-index: 6;
    display: flex;
    justify-content: space-between;
    pointer-events: none;
}

#page-review .stellar-date {
    display: flex;
    flex-direction: column;
    gap: 3px;
    padding: 8px 11px;
    border-radius: 7px;
    color: #fff;
    background: #152123e8;
    border: 1px solid #ffffff24;
}

#page-review .stellar-date small {
    font-size: 9px;
    letter-spacing: .12em;
    color: #c2cfca;
}

#page-review .stellar-date strong {
    font-size: 12px;
    font-weight: 500;
}

/* Expanded map workspace */

body.stellar-fullscreen-active {
    overflow: hidden !important;
}

#page-review .stellar-map-fullscreen {
    position: fixed !important;
    inset: 12px !important;
    z-index: 1000 !important;
    width: auto !important;
    height: auto !important;
    max-width: none !important;
    max-height: none !important;
    box-shadow: 0 0 0 100vmax #10191d;
    border-radius: 12px;
}

#page-review #stellarFullscreen {
    margin-left: 2px;
}

/* Compact evidence panel */

#page-review .detail-top {
    padding: 12px 14px;
    flex-wrap: wrap;
    gap: 8px;
}

#page-review .stellar-candidate-nav {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 100%;
    gap: 10px;
}

#page-review .stellar-candidate-nav span {
    font-size: 11px;
    color: #687574;
    font-variant-numeric: tabular-nums;
}

#page-review .stellar-candidate-nav button {
    width: 30px;
    min-height: 30px;
    padding: 4px;
    display: grid;
    place-items: center;
}

#page-review .stellar-candidate-nav button:disabled {
    opacity: .35;
    cursor: default;
}

#page-review #detailContent h2 {
    font-size: 23px;
    letter-spacing: -.7px;
}

#page-review #detailContent .facts {
    gap: 7px;
}

#page-review #detailContent .fact {
    padding: 10px 12px;
    border-radius: 8px;
}

#page-review #detailContent .v40-evidence {
    padding: 12px;
    font-size: 12px;
}

#page-review #detailContent .detail-section {
    padding-top: 12px;
    margin-top: 12px;
}

#page-review .stellar-evidence-button {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 7px;
    width: 100%;
    padding: 9px 10px;
    background: #eef1ec;
    border: 1px solid #d7dfd7;
    color: #263c39;
    border-radius: 8px;
    cursor: pointer;
    font-size: 12px;
    margin: 10px 0;
}

/* Enlarged evidence dialog */

#stellarEvidenceViewer {
    width: min(1100px, 92vw);
    max-height: 92vh;
    padding: 22px;
    border: 1px solid #dce3dd;
    border-radius: 16px;
    color: #192526;
    background: #f9faf7;
    box-sizing: border-box;
    overflow: auto;
}

#stellarEvidenceViewer::backdrop {
    background: #081214cc;
    backdrop-filter: blur(5px);
}

.stellar-viewer-head {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 18px;
}

.stellar-viewer-head strong {
    display: block;
    font-size: 22px;
}

.stellar-viewer-head small {
    display: block;
    color: #71817d;
    margin-top: 4px;
}

.stellar-viewer-images {
    display: grid;
    grid-template-columns: repeat(2,minmax(0,1fr));
    gap: 14px;
}

.stellar-viewer-images figure {
    margin: 0;
    min-width: 0;
}

.stellar-viewer-images canvas {
    width: 100%;
    height: auto;
    display: block;
    border-radius: 8px;
    background: #202a2c;
}

.stellar-viewer-images figcaption {
    margin-top: 9px;
    font-size: 12px;
    font-weight: 500;
}

.stellar-viewer-note {
    color: #687574;
    font-size: 12px;
    line-height: 1.6;
    margin: 16px 0 0;
}

@media(max-width:700px) {
    #page-review .map-head {
        padding-right: 190px !important;
    }

    #page-review .stellar-date {
        padding: 6px 8px;
    }

    #page-review .stellar-date strong {
        font-size: 10px;
    }

    #page-review .stellar-bottom-row {
        align-items: flex-end;
    }

    #page-review .stellar-map-fullscreen {
        inset: 4px !important;
    }

    #stellarEvidenceViewer {
        padding: 12px;
    }

    .stellar-viewer-images {
        grid-template-columns: 1fr;
    }
}


/* STELLAR — ALIGNED TEMPORAL COMPARISON */

#page-review .stellar-compact-swipe {
    position: relative;
    display: flex !important;
    flex-direction: column;
    align-items: stretch;
    gap: 5px;
    width: 100%;
}

#page-review .stellar-compact-swipe > div {
    display: flex;
    justify-content: space-between;
    width: 100% !important;
}

#page-review #compare {
    flex: none;
    width: calc(100% + 24px) !important;
    margin: 6px -12px 8px !important;
    box-sizing: border-box;
}


/* STELLAR — SIDEBAR RESTORE ALIGNMENT */

#page-review .stellar-restore-queue {
    top: 30px;
    left: 30px;
    width: 34px;
    height: 34px;
    border-radius: 8px;
    box-shadow: none;
}

#page-review .stellar-restore-queue svg {
    width: 18px;
    height: 18px;
}

#page-review:has(#queuePanel.collapsed) .map-head,
#page-review:has(#queuePanel[hidden]) .map-head {
    padding-left: 62px !important;
}

#page-review .stellar-map-fullscreen .map-head {
    padding-left: 14px !important;
}

body.stellar-fullscreen-active
#stellarRestoreQueue {
    display: none !important;
}

@media(max-width:700px) {
    #page-review .map-head {
        padding-left: 14px !important;
    }
}


/* STELLAR — LOCATION HEADER ALIGNMENT */

#page-review .map-head > div {
    width: auto !important;
    max-width: none !important;
    min-width: 0;
}

#page-review #mapTitle {
    white-space: nowrap;
    font-size: 16px;
    line-height: 1.3;
}

#page-review #mapSubtitle {
    white-space: nowrap;
    overflow: visible !important;
    text-overflow: unset !important;
    font-size: 11px;
    letter-spacing: .1px;
}

#page-review .map-head {
    padding-right: 240px !important;
}

#page-review:has(#queuePanel.collapsed) .map-head {
    padding-left: 62px !important;
}

@media(max-width: 700px) {
    #page-review .map-head {
        padding-right: 14px !important;
        padding-bottom: 45px !important;
    }

    #page-review .map-tools {
        top: 52px;
    }
}



/* STELLAR — UNIFIED INSPECTION IDENTITY */

#page-review .detail-panel {
    background: #202a2c;
    color: #edf2ef;
    border: 1px solid #344143;
    box-shadow: none;
    border-radius: 18px;
    color-scheme: dark;
}

#page-review .detail-top {
    background: transparent;
    border-bottom: 1px solid #ffffff17;
    padding: 20px 16px 12px;
}

#page-review .detail-top > .eyebrow {
    color: #ffffff;
    font-size: 22px;
    font-weight: 600;
    letter-spacing: -.7px;
    text-transform: none;
}

#page-review .detail-panel .icon-button {
    background: #ffffff08;
    color: #e0e8e5;
    border-color: #ffffff25;
    box-shadow: none;
    border-radius: 8px;
}

#page-review .detail-panel .icon-button:hover {
    background: #ffffff15;
}

#page-review .stellar-candidate-nav span {
    color: #b6c3c1;
}

#page-review #detailContent {
    color: #e5ece9;
}

#page-review #detailContent > .eyebrow {
    color: #aebbb8;
    font-size: 10px;
    letter-spacing: .12em;
}

#page-review #detailContent h2 {
    color: #ffffff;
    font-size: 24px;
    margin: 9px 0 12px;
    font-weight: 600;
}

#page-review #detailContent h3,
#page-review #detailContent strong {
    color: #edf2ef;
}

#page-review #detailContent p,
#page-review #detailContent small {
    color: #b6c3c1;
}

#page-review #detailContent .status {
    background: #ffffff0c;
    color: #e9eeeb;
    border: 1px solid #ffffff20;
    border-radius: 6px;
    font-weight: 500;
    font-size: 12px;
}

/* Restrained information surfaces */

#page-review #detailContent .v40-evidence,
#page-review #detailContent .fact {
    background: #ffffff06;
    border: 1px solid #ffffff13;
    border-radius: 9px;
    box-shadow: none;
}

#page-review #detailContent .v40-evidence {
    padding: 12px;
    margin: 16px 0;
}

#page-review #detailContent .v40-evidence p {
    font-size: 12px;
    line-height: 1.6;
}

#page-review #detailContent .fact {
    padding: 11px 12px;
}

#page-review #detailContent .fact strong {
    font-size: 17px;
    font-weight: 500;
}

#page-review #detailContent .facts {
    gap: 7px;
}

#page-review #detailContent .detail-section {
    border-color: #ffffff18;
}

#page-review #detailContent .evidence-images canvas {
    border: 1px solid #ffffff18;
    border-radius: 8px;
}

#page-review #detailContent .evidence-images small {
    color: #b6c3c1;
    font-size: 10px;
}

/* Evidence actions */

#page-review .stellar-evidence-button,
#page-review .detail-panel .primary-button {
    background: #ffffff09;
    color: #e5ece9;
    border: 1px solid #ffffff28;
    border-radius: 8px;
    box-shadow: none;
    transition: background .2s;
}

#page-review .stellar-evidence-button:hover,
#page-review .detail-panel .primary-button:hover {
    background: #3c514e;
}

#page-review .detail-panel .caution {
    color: #e3d0ab;
    background: #cba46a0a;
    border-color: #cba46a38;
}

#page-review .detail-panel .review-notes {
    background: transparent;
    color: #dce5e1;
    border-color: #ffffff20;
}

#page-review .detail-panel input,
#page-review .detail-panel select,
#page-review .detail-panel textarea {
    background: #263335;
    color: #edf2ef;
    border-color: #ffffff25;
}

#page-review #detailContent {
    scrollbar-width: thin;
    scrollbar-color: #526361 transparent;
}

#page-review .detail-panel button:focus-visible,
#page-review .detail-panel a:focus-visible {
    outline: 2px solid #a2bbb3;
    outline-offset: 3px;
}

@media(prefers-reduced-motion: reduce) {
    #page-review .detail-panel * {
        transition: none !important;
    }
}



/* STELLAR_INSPECTION_REFINED */

#page-review .detail-top {
    padding: 15px 15px 11px;
}

#page-review #detailContent {
    padding: 15px;
    line-height: 1.5;
}

#page-review .stellar-inspection-heading {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 8px;
}

#page-review .stellar-inspection-heading h2 {
    font-size: 23px !important;
    margin: 0 !important;
}

#page-review .stellar-inspection-heading > span {
    color: #aebbb8;
    font-size: 11px;
}

#page-review .stellar-inspection-class {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    background: transparent !important;
    border: 0 !important;
    padding: 5px 0 !important;
    margin: 5px 0 10px;
    color: var(--class-color) !important;
}

#page-review .stellar-inspection-class::before {
    content: "";
    width: 7px;
    height: 7px;
    background: var(--class-color);
    border-radius: 50%;
}

#page-review #detailContent .facts {
    display: grid;
    grid-template-columns: minmax(0,.8fr) minmax(0,1.2fr);
    gap: 12px;
    margin: 8px 0 17px;
    padding: 12px 0;
    border-top: 1px solid #ffffff18;
    border-bottom: 1px solid #ffffff18;
}

#page-review #detailContent .fact {
    border: 0;
    background: transparent;
    padding: 0;
    min-width: 0;
}

#page-review #detailContent .fact small {
    font-size: 11px;
}

#page-review #detailContent .fact strong {
    font-size: 15px;
    line-height: 1.6;
    overflow-wrap: anywhere;
}

#page-review .stellar-section-heading {
    font-size: 13px;
    font-weight: 600;
    margin: 0 0 10px;
}

#page-review #detailContent .evidence-images {
    gap: 8px;
    margin: 0;
}

#page-review #detailContent .evidence-images canvas {
    border: 0;
    border-radius: 7px;
}

#page-review .stellar-evidence-button {
    background: #3c514e !important;
    margin: 10px 0 16px;
    padding: 9px;
    font-size: 12px;
}

#page-review #detailContent .v40-evidence {
    background: transparent;
    border: 0;
    border-top: 1px solid #ffffff18;
    border-bottom: 1px solid #ffffff18;
    border-radius: 0;
    padding: 13px 0;
    margin: 10px 0;
}

#page-review .stellar-score-chart {
    display: grid;
    gap: 10px;
    margin: 12px 0;
}

#page-review .stellar-score-label {
    display: flex;
    align-items: center;
    justify-content: space-between;
    color: #b6c3c1;
    font-size: 11px;
    margin-bottom: 5px;
}

#page-review .stellar-score-label strong {
    font-size: 12px;
    font-variant-numeric: tabular-nums;
}

#page-review .stellar-score-track {
    height: 4px;
    background: #ffffff15;
    border-radius: 8px;
    overflow: hidden;
}

#page-review .stellar-score-track > div {
    height: 100%;
    border-radius: 8px;
}

#page-review .stellar-technical-details,
#page-review #detailContent .review-notes {
    border: 0;
    border-bottom: 1px solid #ffffff18;
    border-radius: 0;
    padding: 10px 0;
    margin: 0;
}

#page-review .stellar-technical-details summary,
#page-review #detailContent .review-notes summary {
    cursor: pointer;
    font-size: 12px;
    font-weight: 500;
    color: #edf2ef;
}

#page-review #detailContent .stellar-external-reference {
    padding: 12px 0;
    margin: 0;
}

#page-review .stellar-external-reference .primary-button {
    background: #ffffff08 !important;
    color: #e5ece9 !important;
    border: 1px solid #ffffff28 !important;
    box-shadow: none;
    font-size: 12px;
}

#page-review .stellar-external-reference p {
    font-size: 11px;
    line-height: 1.5;
}



/* STELLAR_INSPECTION_LAYOUT_FIX */

/* Prevent overlapping header and content */

#page-review #detailPanel.open {
    display: flex !important;
    flex-direction: column !important;
    min-height: 0;
    overflow: hidden !important;
}

#page-review #detailPanel .detail-top {
    position: relative !important;
    inset: auto !important;

    display: grid !important;
    grid-template-columns: minmax(0, 1fr) auto;
    align-items: center;
    gap: 12px;

    flex: 0 0 auto;
    height: auto !important;
    min-height: 0;
    padding: 16px !important;

    background: #202a2c;
    border-bottom: 1px solid #ffffff18;
    box-sizing: border-box;
    z-index: 2;
}

#page-review .detail-top > .eyebrow {
    position: static !important;
    margin: 0;
    font-size: 21px;
    line-height: 1.3;
}

#page-review #closeDetail {
    position: static !important;
    width: 30px;
    height: 30px;
    min-height: 30px;
}

#page-review .stellar-candidate-nav {
    position: static !important;
    grid-column: 1 / -1;

    display: flex !important;
    align-items: center;
    justify-content: center;
    gap: 12px;

    width: 100%;
    height: auto;
    margin: 0;
    padding: 0;
}

#page-review .stellar-candidate-nav button {
    width: 28px;
    height: 28px;
    min-height: 28px;
    border-radius: 7px;
}

#page-review #detailContent {
    position: relative !important;
    inset: auto !important;

    flex: 1 1 0;
    min-height: 0;
    height: auto !important;

    overflow-y: auto !important;
    overflow-x: hidden;

    display: flex !important;
    flex-direction: column;
    gap: 0;

    padding: 16px !important;
    box-sizing: border-box;
}

#page-review #detailContent > * {
    position: relative !important;
    inset: auto !important;
    flex-shrink: 0;
}

/* Candidate identity */

#page-review .stellar-inspection-heading {
    order: 0;
    margin: 0 0 5px;
}

#page-review .stellar-inspection-heading h2 {
    font-size: 22px !important;
    line-height: 1.3;
    margin: 0 !important;
}

#page-review .stellar-inspection-class {
    order: 1;
    align-self: flex-start;
    margin: 0 0 12px !important;
    font-size: 12px;
}

/* Compact geographic information */

#page-review #detailContent .facts {
    order: 2;
    display: grid !important;
    grid-template-columns:
        minmax(0, .8fr) minmax(0, 1.2fr);

    gap: 12px;
    padding: 12px 0;
    margin: 0 0 16px;

    border-top: 1px solid #ffffff15;
    border-bottom: 1px solid #ffffff15;
}

#page-review #detailContent .fact {
    min-width: 0;
    padding: 0 !important;
    border: 0;
    background: transparent;
}

#page-review #detailContent .fact small {
    display: block;
    margin-bottom: 5px;
    font-size: 10px;
    color: #aebbb8;
}

#page-review #detailContent .fact strong {
    display: block;
    font-size: 13px;
    line-height: 1.5;
    font-variant-numeric: tabular-nums;
    overflow-wrap: anywhere;
}

/* Evidence hierarchy */

#page-review .stellar-section-heading {
    order: 3;
    font-size: 13px;
    margin: 0 0 10px;
}

#page-review #detailContent .evidence-images {
    order: 4;
    margin: 0;
}

#page-review #stellarOpenEvidence {
    order: 5;
    margin: 10px 0 16px;
    min-height: 34px;
}

#page-review #detailContent .v40-evidence {
    order: 6;
    margin: 0 0 14px;
    padding: 14px 0;
    border-top: 1px solid #ffffff15;
    border-bottom: 0;
}

#page-review .stellar-score-chart {
    gap: 9px;
    margin: 10px 0;
}

#page-review #detailContent .v40-evidence small {
    font-size: 10px;
    line-height: 1.5;
}

/* Simplified external reference */

#page-review #detailContent
.stellar-external-reference {
    order: 7;
    padding: 14px 0 !important;
    margin: 0 !important;

    border: 0;
    border-top: 1px solid #ffffff15;
}

#page-review .stellar-external-reference h3 {
    font-size: 13px;
    margin: 0 0 10px;
}

#page-review .stellar-external-reference
.primary-button {
    display: flex;
    align-items: center;
    justify-content: center;

    min-height: 35px;
    padding: 8px 10px;
    font-size: 12px;
    border-radius: 7px;

    background: #ffffff08 !important;
    color: #e5ece9 !important;
}

#page-review .stellar-external-reference p {
    margin: 9px 0 0;
    font-size: 10px;
    line-height: 1.6;
    color: #aebbb8;
}

/* Clean expandable sections */

#page-review .stellar-technical-details {
    order: 8;
}

#page-review #detailContent .review-notes {
    order: 10;
}

#page-review .stellar-technical-details,
#page-review #detailContent .review-notes {
    background: #ffffff04;
    border: 1px solid #ffffff12;
    border-radius: 8px;

    padding: 0 !important;
    margin: 4px 0 !important;
    overflow: hidden;
}

#page-review .stellar-technical-details summary,
#page-review #detailContent .review-notes summary {
    position: relative;
    display: flex;
    align-items: center;
    justify-content: space-between;

    padding: 12px;
    font-size: 12px;
    font-weight: 500;

    list-style: none;
    cursor: pointer;
    transition: background .2s ease;
}

#page-review .stellar-technical-details
summary::-webkit-details-marker,
#page-review .review-notes
summary::-webkit-details-marker {
    display: none;
}

#page-review .stellar-technical-details summary::after,
#page-review .review-notes summary::after {
    content: "+";
    font-size: 16px;
    color: #aebbb8;
}

#page-review .stellar-technical-details[open]
summary::after,
#page-review .review-notes[open]
summary::after {
    content: "−";
}

#page-review .stellar-technical-details summary:hover,
#page-review .review-notes summary:hover {
    background: #ffffff09;
}

#page-review .stellar-technical-details .detail-section {
    padding: 10px 12px !important;
    margin: 0 !important;
    border: 0;
}

#page-review #detailContent .review-notes > :not(summary) {
    margin: 10px 12px;
}

/* Restrained scientific caution */

#page-review #detailContent .caution {
    order: 9;

    background: #d4ad7208 !important;
    color: #dbc8a8 !important;

    border: 0 !important;
    border-left: 2px solid #b69765 !important;
    border-radius: 0 6px 6px 0;

    padding: 9px 11px !important;
    margin: 10px 0 !important;

    font-size: 11px;
    line-height: 1.6;
}

@media (prefers-reduced-motion: reduce) {
    #page-review .detail-panel * {
        transition: none !important;
    }
}

:root{font-family:Inter,ui-sans-serif,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;color:#1e3029;background:#f5f7f5;font-synthesis:none}
*{box-sizing:border-box}body{margin:0}button,input,select,textarea{font:inherit}button{cursor:pointer}button:disabled{opacity:.55;cursor:wait}button:focus-visible,a:focus-visible,input:focus-visible,select:focus-visible,textarea:focus-visible{outline:3px solid #87ae92;outline-offset:2px}a{color:inherit;text-decoration:none}[hidden]{display:none!important}
.topbar{height:72px;background:#fff;border-bottom:1px solid #e0e8e1;display:flex;align-items:center;justify-content:space-between;gap:18px;padding:0 26px}.brand{display:flex;align-items:center;gap:11px;min-width:263px}.brand-mark{display:grid;place-items:center;width:38px;height:38px;background:#245541;color:#fff;border-radius:11px;font-size:22px;font-weight:800}.brand strong,.brand small{display:block}.brand strong{font-size:16px;letter-spacing:-.02em}.brand small{font-size:11px;color:#839188;margin-top:2px}.primary-nav{height:100%;display:flex;align-items:stretch;gap:29px}.primary-nav button{background:none;border:0;border-bottom:3px solid transparent;color:#728478;padding:4px 0 0;font-size:13px;font-weight:600}.primary-nav button.active{color:#245541;border-bottom-color:#245541}.run-pill{display:flex;align-items:center;gap:8px;max-width:260px;white-space:nowrap;text-overflow:ellipsis;overflow:hidden;border:1px solid #e0e8e1;border-radius:10px;background:#f5f8f5;padding:10px 13px;font-size:12px;font-weight:700}.run-pill i{width:8px;height:8px;border-radius:50%;background:#5e9f77;flex:none}
.page{display:none;min-height:calc(100vh - 72px)}.page.active{display:block;animation:page-in .18s ease-out}.overview-page,.content-page{padding:40px max(24px,calc((100vw - 1292px)/2));}.page-heading{display:flex;justify-content:space-between;align-items:flex-start;gap:18px;margin-bottom:34px}.page-heading h1{font-size:31px;line-height:1.15;letter-spacing:-.035em;margin:0 0 12px}.page-heading p{margin:0;font-size:14px;color:#718477;line-height:1.5}.baseline-pill{white-space:nowrap;background:#f9f1e4;color:#a96e28;border-radius:30px;padding:9px 13px;font-weight:750;font-size:10px;letter-spacing:.04em}
.overview-grid{display:grid;grid-template-columns:minmax(0,2.1fr) minmax(300px,1fr);gap:20px}.hero-card,.priority-card,.metric-card,.content-card{background:#fff;border:1px solid #e0e8e1;border-radius:17px}.hero-card{overflow:hidden}.hero-preview{height:350px;position:relative;background:#e4eae4}.hero-preview canvas{width:100%;height:100%;display:block}.preview-date{position:absolute;top:15px;background:#fffffff0;border-radius:8px;padding:9px 11px;font-size:10px;color:#245541;font-weight:800;letter-spacing:.03em}.preview-date.left{left:15px}.preview-date.right{right:15px}.hero-bottom{display:flex;align-items:center;justify-content:space-between;gap:22px;padding:25px 22px 30px}.hero-bottom h2,.priority-card h2,.content-card h2{font-size:20px;letter-spacing:-.025em;margin:0 0 10px}.hero-bottom p,.priority-card p,.content-card p{font-size:12px;color:#728477;line-height:1.55;margin:0}.primary-button{border:0;border-radius:10px;padding:14px 18px;background:#245541;color:#fff;font-size:12px;font-weight:750;white-space:nowrap}.primary-button span{margin-left:10px}.primary-button:hover{background:#1b4231}.priority-card{padding:24px;display:flex;flex-direction:column}.featured-sites{display:grid;gap:12px;margin:24px 0 18px}.featured-site,.run-card{background:#f8faf8;border:1px solid #e0e8e1;border-radius:11px;padding:13px;text-align:left;width:100%;color:#1e3029}.featured-site:hover,.run-card:hover{background:#eef5ef;border-color:#bdd4c2}.featured-site strong,.featured-site small{display:block}.featured-site strong{font-size:13px}.featured-site small{font-size:11px;color:#718477;margin-top:8px}.featured-site .site-reason{font-size:11px;margin-top:7px;overflow:hidden;display:-webkit-box;-webkit-box-orient:vertical;-webkit-line-clamp:2;line-height:1.4}.featured-site .rank{float:right;color:#397a54;font-size:11px}.link-button{border:0;background:none;color:#245541;font-size:12px;font-weight:750;padding:8px 0;text-align:left;margin-top:auto}.overview-metrics{display:grid;grid-template-columns:repeat(3,1fr);gap:20px;margin-top:22px}.metric-card{padding:22px;min-height:124px}.metric-card strong,.metric-card b,.metric-card small{display:block}.metric-card strong{font-size:26px;letter-spacing:-.035em}.metric-card b{font-size:12px;margin-top:11px}.metric-card small{font-size:11px;color:#859489;margin-top:8px}
.review-page.active{display:flex;position:relative;overflow:hidden;height:calc(100vh - 72px);min-height:540px}.queue-panel{flex:0 0 292px;width:292px;background:#fff;border-right:1px solid #e0e8e1;display:flex;flex-direction:column;min-height:0;transition:width .22s ease,flex-basis .22s ease,transform .22s ease;z-index:2}.queue-panel.collapsed{width:0;flex-basis:0;overflow:hidden;border:0}.queue-heading{padding:27px 20px 17px;display:flex;justify-content:space-between;align-items:flex-start;white-space:nowrap}.queue-heading h1{font-size:22px;margin:0 0 7px;letter-spacing:-.035em}.queue-heading p{font-size:11px;color:#788a7d;margin:0}.icon-button{border:1px solid #e0e8e1;background:#fff;color:#29523b;border-radius:8px;min-width:32px;height:32px;font-size:14px;font-weight:700}.icon-button:hover{background:#f0f5f0}.queue-search{padding:0 18px 16px;display:grid;gap:9px}.queue-search input,.queue-search select{width:100%;border:1px solid #dce6de;border-radius:9px;padding:11px 12px;font-size:11px;color:#33483b;background:#fff}.queue-caption{padding:11px 20px;border-block:1px solid #e9efea;color:#86958a;font-size:10px;font-weight:650}.site-list{overflow:auto;flex:1}.site-row{display:block;text-align:left;width:100%;padding:15px 20px;border:0;border-bottom:1px solid #e9efea;background:#fff;color:#1e3029}.site-row:hover{background:#f7faf7}.site-row.active{background:#eaf4ec;border-left:4px solid #3f8060;padding-left:16px}.site-row .row-top,.site-row .row-bottom{display:flex;justify-content:space-between;gap:8px}.site-row strong{font-size:12px}.site-row .row-top span,.site-row .row-bottom{color:#788a7d;font-size:10px}.site-row .row-bottom{margin-top:8px}.site-row .risk{color:#a67031}.show-more{border:0;background:#fff;color:#245541;font-weight:700;padding:13px;font-size:11px}.map-area{position:relative;flex:1;min-width:0;min-height:0;background:#e6ece6;overflow:hidden;cursor:grab}.map-area.dragging{cursor:grabbing}.map-area canvas{display:block;width:100%;height:100%}.map-head,.map-tools,.compare-box{position:absolute;background:#fffffff2;border:1px solid #e1e9e2;box-shadow:0 5px 24px #1d392324;border-radius:11px}.map-head{top:20px;left:20px;padding:13px 17px;max-width:430px}.map-head strong,.map-head small{display:block}.map-head strong{font-size:14px}.map-head small{font-size:10px;color:#718477;margin-top:6px}.map-tools{top:20px;right:20px;display:flex;gap:5px;padding:6px}.compare-box{left:50%;bottom:22px;transform:translateX(-50%);width:min(375px,calc(100% - 36px));padding:12px 15px}.compare-box>div{display:flex;justify-content:space-between;gap:10px;font-size:11px;font-weight:700}.compare-box input[type=range]{width:100%;accent-color:#397a54;margin:10px 0}.outline-check{font-size:10px;color:#607366}.outline-check input{accent-color:#397a54}.mobile-queue-button{display:none}.detail-panel{position:absolute;z-index:4;right:0;top:0;bottom:0;width:360px;background:#fff;box-shadow:-13px 0 35px #1a342a2c;overflow:auto;transform:translateX(105%);visibility:hidden;transition:transform .22s ease,visibility .22s}.detail-panel.open{transform:translateX(0);visibility:visible}.detail-top{display:flex;align-items:center;justify-content:space-between;padding:19px 21px 0}.eyebrow{font-size:10px;color:#57916b;font-weight:800;letter-spacing:.11em}.detail-body{padding:10px 21px 27px}.detail-body h2{font-size:24px;margin:0 0 12px;letter-spacing:-.03em}.status{display:inline-block;border-radius:30px;background:#f9f1e4;color:#a76d26;padding:8px 10px;font-size:10px;font-weight:800}.evidence-images{display:grid;grid-template-columns:1fr 1fr;gap:9px;margin:20px 0 23px}.evidence-images canvas{display:block;width:100%;height:140px;object-fit:cover;border-radius:8px}.evidence-images small{display:block;color:#829186;font-size:10px;margin-top:7px}.fact-grid{display:grid;grid-template-columns:1fr 1fr;gap:10px;margin:0 0 19px}.fact-grid div{border:1px solid #e0e8e1;border-radius:9px;padding:11px;min-width:0}.fact-grid small,.fact-grid strong{display:block}.fact-grid small{font-size:10px;color:#859489}.fact-grid strong{font-size:13px;margin-top:7px;overflow-wrap:anywhere}.detail-section{border-top:1px solid #e8eee9;padding-top:18px;margin-top:18px}.detail-section h3{font-size:12px;margin:0 0 9px}.detail-section p{font-size:11px;line-height:1.6;color:#64766a;margin:0}.detail-section details{font-size:11px;color:#245541}.detail-section summary{font-weight:750;cursor:pointer}.detail-section details p{padding-top:10px}.annotation-form label{display:block;font-size:11px;font-weight:700;margin-bottom:7px}.annotation-form select,.annotation-form textarea{width:100%;border:1px solid #dce6de;border-radius:8px;padding:9px;font-size:11px;background:#fff;color:#243b2d}.annotation-form textarea{min-height:72px;resize:vertical;margin:9px 0}.annotation-form button{width:100%}.annotation-form .save-status{font-size:10px;margin:8px 0;color:#497457}.note-caveat{font-size:10px!important;color:#879287!important;margin-top:9px!important}
.content-page{max-width:1440px;margin:auto}.content-grid{display:grid;grid-template-columns:minmax(0,1.7fr) minmax(320px,1fr);gap:20px}.content-grid>aside{display:grid;align-content:start;gap:20px}.content-card{padding:26px}.content-card h3{font-size:13px;margin:28px 0 10px}.content-card p{line-height:1.6}.import-form{display:grid;gap:19px;margin-top:28px}.form-grid{display:grid;grid-template-columns:1fr 1fr;gap:19px}.import-form label{display:grid;gap:9px;font-size:11px;font-weight:750;color:#3e5546}.import-form input{width:100%;background:#fff;border:1px solid #dce6de;border-radius:9px;padding:11px;font-size:11px}.import-form details{border-top:1px solid #e6eee8;padding-top:17px;font-size:11px;color:#396e4e}.import-form details summary{cursor:pointer;font-weight:750}.import-form details .form-grid{margin-top:15px}.field-help{background:#f2f7f2;padding:13px;border-radius:9px}.form-actions{display:flex;align-items:center;justify-content:space-between;gap:15px}.form-actions span{color:#8a6939;font-size:11px;white-space:pre-wrap}.recent-runs{display:grid;gap:10px;margin-top:17px}.run-card strong,.run-card small{display:block}.run-card strong{font-size:12px}.run-card small{margin-top:8px;font-size:10px;color:#829186}.hint-card{background:#edf5ee;border-radius:15px;padding:24px}.hint-card h3{font-size:15px;margin:0 0 14px}.hint-card p{font-size:12px;color:#55705b;line-height:1.55;margin:0}.results-grid{margin-top:22px;grid-template-columns:minmax(0,1.6fr) minmax(340px,1fr)}.diagnostic-list{margin-top:22px}.diagnostic-row{display:flex;align-items:center;justify-content:space-between;border-bottom:1px solid #e6eee8;padding:12px 3px;font-size:12px}.diagnostic-row strong{font-size:13px}.diagnostic-row span:before{content:"";display:inline-block;width:9px;height:9px;background:#3f8060;border-radius:50%;margin-right:12px}.diagnostic-row.warning span:before{background:#b77a34}.diagnostic-row.uncertain span:before{background:#84978a}.download-list{display:grid;gap:10px;margin-top:20px}.download-list a{display:grid;grid-template-columns:1fr auto;gap:6px;border:1px solid #e0e8e1;background:#f8faf8;border-radius:9px;padding:12px}.download-list a:hover{background:#edf5ee}.download-list strong,.download-list small{display:block}.download-list strong{font-size:12px}.download-list small{grid-column:1;color:#869489;font-size:10px}.download-list span{grid-column:2;grid-row:1/3;color:#245541;align-self:center}.limitation{background:#f9f1e4;border-radius:13px;padding:19px 24px;margin-top:22px}.limitation h3{font-size:13px;margin:0 0 9px}.limitation p{font-size:11px;line-height:1.55;margin:0}.mobile-nav{display:none}@keyframes page-in{from{opacity:0;transform:translateY(5px)}to{opacity:1;transform:translateY(0)}}
@media(max-width:1100px){.run-pill{display:none}.overview-page,.content-page{padding:30px 24px}.overview-grid{grid-template-columns:minmax(0,1.4fr) minmax(280px,1fr)}.hero-bottom{align-items:flex-start;flex-direction:column}.hero-preview{height:320px}.detail-panel{width:min(360px,45vw)}}
@media(max-width:800px){.topbar{padding:0 16px}.brand{min-width:auto}.brand small{display:none}.primary-nav{gap:16px}.primary-nav button{font-size:11px}.overview-grid,.content-grid,.results-grid{grid-template-columns:1fr}.priority-card{gap:10px}.featured-sites{grid-template-columns:repeat(3,1fr)}.queue-panel{flex-basis:260px;width:260px}.detail-panel{width:min(360px,70vw)}}
@media(max-width:600px){.topbar{height:62px}.primary-nav{display:none}.brand strong{font-size:15px}.page{min-height:calc(100vh - 118px)}.overview-page,.content-page{padding:22px 16px 80px}.page-heading{margin-bottom:20px}.page-heading h1{font-size:25px}.baseline-pill{font-size:8px;padding:7px}.hero-preview{height:250px}.hero-bottom{padding:19px}.hero-bottom h2{font-size:18px}.featured-sites{grid-template-columns:1fr}.overview-metrics{gap:9px;margin-top:14px}.metric-card{padding:12px;min-height:99px}.metric-card strong{font-size:17px}.metric-card b{font-size:10px}.metric-card small{font-size:9px}.review-page.active{height:calc(100dvh - 118px);min-height:0}.map-area{width:100%}.map-head{top:14px;left:13px;right:80px;padding:10px 12px}.map-head strong{font-size:11px}.map-head small{font-size:9px}.map-tools{top:14px;right:13px;display:grid;grid-template-columns:repeat(2,32px)}.map-tools .icon-button{font-size:10px}.compare-box{bottom:72px;width:calc(100% - 28px);padding:9px 12px}.mobile-queue-button{display:block;position:absolute;bottom:12px;left:14px;right:14px;background:#fff;border:1px solid #dce6de;border-radius:10px;padding:12px;color:#245541;font-weight:750}.mobile-queue-button span{float:right;font-size:10px;color:#829186}.queue-panel{position:absolute;bottom:0;left:0;right:0;width:100%;height:45%;transform:translateY(103%);transition:transform .22s ease;border:0;border-radius:17px 17px 0 0;box-shadow:0 -12px 30px #1b342333;z-index:5}.queue-panel.mobile-open{transform:translateY(0)}.queue-panel.collapsed{width:100%;height:45%;flex-basis:auto}.queue-heading{padding:15px}.queue-heading h1{font-size:18px}.queue-search{grid-template-columns:1fr 1fr}.detail-panel{width:100%;z-index:6}.detail-top{padding-top:15px}.detail-body{padding-top:6px}.evidence-images canvas{height:180px}.form-grid{grid-template-columns:1fr}.form-actions{align-items:flex-start;flex-direction:column}.mobile-nav{position:fixed;z-index:10;bottom:0;left:0;right:0;height:56px;background:#fff;border-top:1px solid #e0e8e1;display:flex;justify-content:space-around}.mobile-nav button{border:0;background:none;color:#718477;font-size:11px;font-weight:650}.mobile-nav button.active{color:#245541}}
@media(prefers-reduced-motion:reduce){*,*:before,*:after{animation-duration:.01ms!important;transition-duration:.01ms!important;scroll-behavior:auto!important}}


/* STARKSTELLAR EXPERT WORKSPACE */

:root {
    --expert-green: #245541;
    --expert-text: #20352c;
    --expert-muted: #718278;
    --expert-border: #dfe7e0;
    --expert-surface: #f5f8f5;
}

*, *::before, *::after {
    box-sizing: border-box;
}

body {
    -webkit-font-smoothing: antialiased;
    text-rendering: optimizeLegibility;
}

/* Candidate evidence panel */

#detailPanel {
    min-width: 0;
    overflow-y: auto;
    overscroll-behavior: contain;
}

#detailContent {
    padding: 24px;
    min-width: 0;
    color: var(--expert-text);
}

#detailContent > .eyebrow {
    display: block;
    margin-bottom: 10px;
    font-size: 10px;
    font-weight: 700;
    letter-spacing: .09em;
    color: var(--expert-muted);
}

#detailContent h2 {
    margin: 0 0 12px;
    font-size: 26px;
    line-height: 1.2;
    letter-spacing: -.035em;
}

#detailContent .status {
    display: inline-flex;
    align-items: center;
    padding: 6px 10px;
    margin-bottom: 20px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 600;
}

/* Before and after evidence */

#detailContent .evidence-images {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 10px;
    margin: 0 0 20px;
}

#detailContent .evidence-images > div {
    min-width: 0;
}

#detailContent .evidence-images canvas {
    display: block;
    width: 100%;
    height: auto;
    aspect-ratio: 5 / 4;
    border-radius: 9px;
    background: #e8eee9;
}

#detailContent .evidence-images small {
    display: block;
    margin-top: 8px;
    font-size: 11px;
    line-height: 1.5;
    color: var(--expert-muted);
}

/* Structured numerical information */

#detailContent .facts {
    display: grid;
    grid-template-columns: minmax(0, 1fr);
    gap: 8px;
    margin: 0 0 20px;
}

#detailContent .fact {
    display: flex;
    flex-direction: column;
    gap: 5px;
    padding: 13px 15px;
    background: var(--expert-surface);
    border: 1px solid var(--expert-border);
    border-radius: 10px;
}

#detailContent .fact small {
    font-size: 11px;
    color: var(--expert-muted);
}

#detailContent .fact strong {
    display: block;
    font-size: 17px;
    font-weight: 650;
    overflow-wrap: anywhere;
    font-variant-numeric: tabular-nums;
}

/* Evidence sections */

#detailContent .detail-section {
    padding: 18px 0;
    border-top: 1px solid var(--expert-border);
}

#detailContent .detail-section h3 {
    margin: 0 0 10px;
    font-size: 13px;
    font-weight: 700;
    line-height: 1.4;
}

#detailContent .detail-section p {
    margin: 8px 0 0;
    font-size: 12px;
    line-height: 1.75;
    color: var(--expert-muted);
}

#detailContent .detail-section a.primary-button {
    display: flex;
    justify-content: center;
    align-items: center;
    width: 100%;
    min-height: 40px;
    padding: 10px 12px;
    margin: 12px 0;
    border: 1px solid #aabfaf;
    border-radius: 8px;
    background: white;
    color: var(--expert-green);
    text-decoration: none;
    font-size: 12px;
    font-weight: 650;
    line-height: 1.5;
    transition: background .15s ease;
}

#detailContent .detail-section a.primary-button:hover {
    background: #edf4ee;
}

/* Scientific and legal limitations */

#detailContent .caution {
    padding: 14px;
    margin: 12px 0 20px;
    background: #f7f4eb;
    border: 1px solid #e6deca;
    border-radius: 9px;
    font-size: 12px;
    line-height: 1.65;
    color: #786849;
}

/* Expert review form */

#detailContent .review-notes {
    margin: 16px 0;
    padding: 15px;
    border: 1px solid var(--expert-border);
    border-radius: 10px;
    background: #fafcf9;
}

#detailContent .review-notes summary {
    cursor: pointer;
    font-size: 13px;
    font-weight: 650;
    line-height: 1.5;
    color: var(--expert-green);
}

#annotationForm {
    display: grid;
    gap: 14px;
    margin-top: 16px;
}

#annotationForm label {
    display: grid;
    gap: 7px;
    font-size: 12px;
    font-weight: 600;
}

#annotationForm select,
#annotationForm textarea {
    width: 100%;
    padding: 10px;
    border: 1px solid var(--expert-border);
    border-radius: 7px;
    background: white;
    color: var(--expert-text);
    font: inherit;
}

#annotationForm textarea {
    min-height: 100px;
    resize: vertical;
}

#annotationForm button {
    min-height: 40px;
    border-radius: 8px;
}

#detailContent .review-notes > small {
    display: block;
    margin-top: 12px;
    font-size: 11px;
    line-height: 1.6;
    color: var(--expert-muted);
}

/* Candidate queue */

#siteList .site-row,
#featuredSites .site-row {
    width: 100%;
    text-align: left;
    padding: 14px 16px;
    transition: background .15s ease;
}

#siteList .row-top,
#siteList .row-bottom,
#featuredSites .row-top,
#featuredSites .row-bottom {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 8px;
}

#siteList .row-bottom,
#featuredSites .row-bottom {
    margin-top: 7px;
    font-size: 11px;
    line-height: 1.5;
}

#siteList .site-row:hover,
#featuredSites .site-row:hover {
    background: #f0f5f0;
}

#siteList .site-row.active {
    background: #e8f1eb;
    box-shadow: inset 3px 0 0 #39775a;
}

#search, #filter {
    width: 100%;
    min-height: 36px;
    border-radius: 7px;
}

/* Accessible keyboard controls */

button:focus-visible,
a:focus-visible,
input:focus-visible,
select:focus-visible,
textarea:focus-visible,
summary:focus-visible {
    outline: 2px solid #39775a;
    outline-offset: 3px;
}

/* Scrollbar treatment */

#detailPanel, #siteList {
    scrollbar-width: thin;
    scrollbar-color: #c0cfc3 transparent;
}

/* Smaller displays */

@media (max-width: 700px) {
    #detailContent {
        padding: 16px;
    }

    #detailContent h2 {
        font-size: 23px;
    }

    #detailContent .fact strong {
        font-size: 15px;
    }
}

@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        transition: none !important;
        animation: none !important;
    }
}


/* STARKSTELLAR WORKSPACE LAYOUT V3 */

:root {
    --header-height: 64px;
    --workspace-gap: 10px;
    --panel-border: #dfe7e0;
    --panel-radius: 12px;
}

.topbar {
    height: var(--header-height);
    padding: 0 22px;
    gap: 16px;
}

.brand {
    min-width: 220px;
}

.primary-nav {
    gap: 25px;
}

.page {
    min-height: calc(100dvh - var(--header-height));
}

.review-page.active {
    display: flex;
    gap: var(--workspace-gap);
    padding: var(--workspace-gap);
    height: calc(100dvh - var(--header-height));
    min-height: 0;
    background: #eff3ef;
    animation: none;
}

/* Independent workspace panels */

.queue-panel {
    flex: 0 0 clamp(220px, 17vw, 280px);
    width: auto;
    border: 1px solid var(--panel-border);
    border-radius: var(--panel-radius);
    overflow: hidden;
    min-width: 0;
}

.queue-panel.collapsed {
    display: none;
}

.queue-heading {
    padding: 20px 16px 14px;
}

.queue-heading h1 {
    font-size: 19px;
}

.queue-search {
    padding: 0 14px 14px;
}

.queue-caption {
    padding: 11px 14px;
}

.site-list {
    min-height: 0;
    overscroll-behavior: contain;
}

#siteList .site-row {
    border-left: 0;
    padding: 13px 16px;
}

#siteList .site-row strong {
    font-size: 13px;
}

.show-more {
    border-top: 1px solid var(--panel-border);
}

/* Map workspace */

.map-area {
    flex: 1 1 0;
    min-width: 0;
    display: grid;
    grid-template-columns: minmax(0, 1fr) auto;
    grid-template-rows: auto minmax(0, 1fr) auto;
    background: white;
    border: 1px solid var(--panel-border);
    border-radius: var(--panel-radius);
    overflow: hidden;
}

.map-area > canvas {
    grid-column: 1 / -1;
    grid-row: 2;
    width: 100%;
    height: 100%;
    min-height: 0;
    background: #e8eee9;
    touch-action: none;
}

.map-head {
    position: static;
    grid-column: 1;
    grid-row: 1;
    box-shadow: none;
    border: 0;
    border-radius: 0;
    padding: 15px;
    min-width: 0;
    background: white;
}

.map-head small {
    overflow-wrap: anywhere;
    line-height: 1.5;
}

.map-tools {
    position: static;
    grid-column: 2;
    grid-row: 1;
    align-self: center;
    box-shadow: none;
    border: 0;
    padding: 8px;
    gap: 4px;
}

.map-tools .icon-button {
    padding: 0 8px;
    min-width: 30px;
    font-size: 11px;
}

.compare-box {
    position: static;
    grid-row: 3;
    grid-column: 1 / -1;
    width: 100%;
    transform: none;
    box-shadow: none;
    border: 0;
    border-top: 1px solid var(--panel-border);
    border-radius: 0;
    padding: 12px 16px;
}

.compare-box input[type=range] {
    cursor: pointer;
}

/* Docked evidence panel */

#detailPanel {
    position: relative;
    inset: auto;
    flex: 0 0 clamp(300px, 24vw, 390px);
    width: auto;
    min-height: 0;
    transform: none;
    visibility: visible;
    box-shadow: none;
    border: 1px solid var(--panel-border);
    border-radius: var(--panel-radius);
    display: none;
    transition: none;
}

#detailPanel.open {
    display: block;
    transform: none;
}

.detail-top {
    position: sticky;
    top: 0;
    z-index: 2;
    background: white;
    padding: 13px 18px;
    border-bottom: 1px solid var(--panel-border);
}

#detailContent {
    padding: 20px;
}

#detailContent .detail-section {
    margin-top: 0;
}

#detailContent .facts {
    gap: 9px;
}

#detailContent .fact strong {
    font-size: 16px;
}

/* Overview, comparisons and results */

.overview-page,
.content-page {
    max-width: 1440px;
    margin-inline: auto;
    padding: 30px 26px;
}

.page-heading {
    margin-bottom: 25px;
}

.hero-preview {
    height: clamp(280px, 40vh, 440px);
}

#featuredSites {
    gap: 8px;
}

#featuredSites .site-row {
    border: 1px solid var(--panel-border);
    border-radius: 9px;
    background: #f8faf8;
}

#featuredSites .site-row:hover {
    background: #edf4ee;
}

#recentRuns a {
    display: grid;
    grid-template-columns: minmax(0, 1fr) auto;
    gap: 7px;
    padding: 15px;
    border: 1px solid var(--panel-border);
    border-radius: 9px;
    background: #f8faf8;
}

#recentRuns a:hover {
    background: #edf4ee;
}

#recentRuns a strong {
    font-size: 13px;
}

#recentRuns a small {
    grid-column: 1;
    color: #718278;
    font-size: 11px;
}

#recentRuns a span {
    grid-column: 2;
    grid-row: 1 / 3;
    align-self: center;
    color: #245541;
}

#validationStats > div {
    display: flex;
    flex-direction: row-reverse;
    align-items: center;
    justify-content: space-between;
    padding: 13px 2px;
    border-bottom: 1px solid var(--panel-border);
}

#validationStats strong {
    font-size: 16px;
    font-variant-numeric: tabular-nums;
}

#validationStats small {
    color: #718278;
    font-size: 12px;
}

.import-form input {
    min-width: 0;
    max-width: 100%;
}

.import-form input[type=file] {
    padding: 14px;
    background: #f8faf8;
}

.import-form input::file-selector-button {
    border: 1px solid #c5d5c8;
    background: white;
    color: #245541;
    border-radius: 6px;
    padding: 8px;
    margin-right: 9px;
    cursor: pointer;
}

.form-actions > button {
    margin-left: auto;
}

@media (max-width: 1200px) {
    .map-area {
        grid-template-rows: auto auto minmax(0, 1fr) auto;
    }

    .map-head {
        grid-column: 1 / -1;
        grid-row: 1;
    }

    .map-tools {
        grid-column: 1 / -1;
        grid-row: 2;
        justify-content: flex-end;
        border-bottom: 1px solid var(--panel-border);
    }

    .map-area > canvas {
        grid-row: 3;
    }

    .compare-box {
        grid-row: 4;
    }
}

@media (max-width: 1000px) {
    #detailPanel {
        position: absolute;
        top: 10px;
        bottom: 10px;
        right: 10px;
        width: min(370px, 90%);
        box-shadow: -8px 0 30px #20352c20;
    }

    .queue-panel {
        flex-basis: 235px;
    }
}

@media (max-width: 700px) {
    :root {
        --header-height: 58px;
    }

    .topbar {
        padding: 0 14px;
    }

    .brand {
        min-width: 0;
    }

    .primary-nav {
        display: none;
    }

    .mobile-nav {
        display: flex;
    }

    .overview-page,
    .content-page {
        padding: 22px 14px 80px;
    }

    .overview-metrics {
        grid-template-columns: 1fr;
    }

    .metric-card {
        min-height: 0;
        padding: 17px;
    }

    .review-page.active {
        height: calc(100dvh - var(--header-height) - 56px);
        padding: 5px;
    }

    .queue-panel {
        display: flex;
        position: absolute;
        inset: auto 5px 5px;
        width: auto;
        height: 58%;
        transform: translateY(110%);
        visibility: hidden;
        z-index: 5;
        background: white;
    }

    .queue-panel.mobile-open {
        visibility: visible;
        transform: translateY(0);
    }

    .queue-panel.collapsed {
        display: flex;
    }

    #detailPanel {
        position: absolute;
        inset: 5px;
        width: auto;
        z-index: 6;
    }

    .map-area {
        grid-template-rows: auto auto minmax(0, 1fr) auto auto;
    }

    .map-tools {
        display: flex;
        justify-content: flex-start;
    }

    .mobile-queue-button {
        display: block;
        position: static;
        grid-row: 5;
        grid-column: 1 / -1;
        margin: 7px 12px 12px;
    }

    .compare-box {
        padding: 10px 12px;
    }

    .form-actions > button {
        width: 100%;
    }
}

/* Research Studio: outer frame only; original Studio styling is untouched. */
.studio-page{padding:0;max-width:none;width:100%;}
#studioFrame{display:block;width:100%;height:calc(100dvh - 76px);min-height:460px;border:0;}
@media(max-width:700px){#studioFrame{height:calc(100dvh - 130px)}.mobile-nav button{font-size:10px;padding:0 3px}}


/* Native Research Studio integration */
#researchStudioHost{
    display:block;
    width:100%;
    min-width:0;
}
#page-studio.active{
    display:block;
    width:100%;
}

/* V4.0 */
.v40-bar{display:flex;justify-content:space-between;gap:12px;flex-wrap:wrap;padding:14px;background:#f6faf7;border:1px solid #dce6de;border-radius:12px;margin-bottom:16px}.v40-bar a{color:#245541;font-size:13px}.v40-metrics{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:12px;margin-bottom:18px}.v40-card{display:flex;flex-direction:column;align-items:flex-start;gap:8px;background:white;border:1px solid #dce6de;border-radius:14px;padding:16px;cursor:pointer;text-align:left;transition:transform .2s,border-color .2s}.v40-card:hover{transform:translateY(-2px);border-color:var(--category)}.v40-card strong{font-size:28px;color:var(--category)}.v40-card small{color:#66776d}.v40-layers{display:grid;gap:7px;margin-top:12px;padding-top:10px;border-top:1px solid #dde6df;font-size:12px}.v40-layers label{display:flex;align-items:center;gap:7px}.v40-layers i{width:9px;height:9px;border-radius:2px}.v40-layers input{accent-color:#245541}.v40-evidence{padding:12px;background:#f6faf7;border-radius:10px;margin:10px 0;font-size:12px}@media(max-width:900px){.v40-metrics{grid-template-columns:repeat(2,minmax(0,1fr))}}@media(prefers-reduced-motion:reduce){.v40-card{transition:none}}


/* V42_OVERVIEW_CLEANUP */

#page-overview .overview-grid > .hero-card {
    display: none;
}

#page-overview .overview-grid {
    grid-template-columns: minmax(0, 1fr);
}

#page-overview .priority-card {
    width: 100%;
    box-sizing: border-box;
}

#page-overview .orbital-pilot-anchor {
    margin-bottom: 20px;
}

#page-overview .overview-metrics {
    margin-top: 20px;
}

#page-overview > :not(#orbitalLanding) { display: none !important; }
