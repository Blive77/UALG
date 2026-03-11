// ============================================================
// script.js — Calculadora Web Pro
// Ficheiro único com toda a lógica da aplicação
// ============================================================


// ── Motor Matemático (engine) ─────────────────────────────────

const EngineConfig = {
    angleMode: 'rad' // 'rad' or 'deg'
};

// Create a local instance of math to override functions safely
const m = math.create(math.all);

// Override trig functions for degree support
['sin', 'cos', 'tan'].forEach(name => {
    const fn = m[name];
    m.import({
        [name]: function (x) {
            if (EngineConfig.angleMode === 'deg') {
                return fn(m.unit(x, 'deg'));
            }
            return fn(x);
        }
    }, { override: true });
});

/**
 * Parses and evaluates a multiline text block.
 * @param {string} text 
 * @returns {Array} Array of result objects { line, result, type, originalLine }
 */
function processMultiline(text) {
    const lines = text.split('\n');
    const results = [];
    const scope = {}; // shared scope across lines for variables

    lines.forEach((originalLine) => {
        let line = originalLine;

        // 1. Remove comments
        const commentIndex = line.indexOf('#');
        if (commentIndex !== -1) {
            line = line.substring(0, commentIndex);
        }
        line = line.trim();

        if (!line) {
            results.push({ originalLine, line: '', result: '', type: 'empty' });
            return;
        }

        // 2. AsciiMath to Standard Math translation
        line = line.replace(/frac{([^}]+)}{([^}]+)}/g, '(($1)/($2))');
        line = line.replace(/(\d+(?:\.\d+)?)%\s*(?:de|of)\s*(.*)/gi, '($1/100) * $2');
        line = line.replace(/⋅/g, '*');
        line = line.replace(/×/g, '*');
        line = line.replace(/∗/g, '*');
        line = line.replace(/−/g, '-');
        line = line.replace(/÷/g, '/');

        // 3. Determine if equation or expression
        try {
            const eqMatch = line.match(/([^=!<>]+)=([^=!<>]+)/);

            if (eqMatch && !/^[a-zA-Z_]\w*$/.test(eqMatch[1].trim())) {
                const solution = solveEquation(line);
                results.push({ originalLine, line, result: solution, type: 'equation' });
                return;
            }

            const res = m.evaluate(line, scope);

            if (res === Infinity || res === -Infinity) {
                throw new Error("Divisão por zero não é permitida.");
            }

            let formattedRes;
            if (typeof res === 'function') {
                formattedRes = 'Função definida';
            } else if (res && res.entries) {
                formattedRes = res.entries[res.entries.length - 1];
            } else {
                formattedRes = m.format(res, { precision: 10 });
            }

            results.push({ originalLine, line, result: formattedRes, type: 'expression' });

        } catch (e) {
            try {
                if (line.includes('=') && !line.includes('==')) {
                    const solution = solveEquation(line);
                    results.push({ originalLine, line, result: solution, type: 'equation' });
                } else {
                    const simplified = nerdamer(line).text();
                    if (simplified && simplified !== line && simplified.indexOf('error') === -1) {
                        results.push({ originalLine, line, result: simplified, type: 'expression' });
                    } else {
                        throw e;
                    }
                }
            } catch (err) {
                const errorMsg = formatError(e.message);
                results.push({ originalLine, line, result: errorMsg, type: 'error' });
            }
        }
    });

    return results;
}

/**
 * Evaluates a single specific equation using nerdamer
 * @param {string} eq 
 */
function solveEquation(eq) {
    try {
        const result = nerdamer.solveEquations(eq);

        let variable = 'x';
        try {
            const vars = nerdamer(eq).variables();
            if (vars.length > 0) variable = vars[0];
        } catch (e) { }

        if (Array.isArray(result) || result instanceof Array) {
            if (result.length === 0) return `Sem solução real`;
            if (result.length === 1) return `${variable} = ${result[0]}`;
            return `${variable} ∈ {${result.join(', ')}}`;
        } else {
            return `${variable} = ${result.toString()}`;
        }
    } catch (e) {
        throw new Error("A equação não pôde ser resolvida.");
    }
}

/**
 * Helper to humanize error messages
 */
function formatError(msg) {
    if (!msg) return "Erro desconhecido";
    if (msg.includes("Divisão por zero")) return msg;
    if (msg.includes("Undefined symbol")) {
        const sym = msg.split("symbol ")[1] || "";
        return `Variável desconhecida ${sym}`;
    }
    if (msg.includes("Unexpected end of expression")) {
        return "Expressão incompleta";
    }
    if (msg.includes("Parenthesis")) {
        return "Erro nos parênteses";
    }
    return "Erro de sintaxe. Usa o AI Assist!";
}


// ── Histórico (history) ───────────────────────────────────────

const STORAGE_KEY = 'calc_history';

const HistoryManager = {
    load() {
        try {
            const data = localStorage.getItem(STORAGE_KEY);
            return data ? JSON.parse(data) : [];
        } catch {
            return [];
        }
    },

    save(resultsArray, latex = '') {
        const history = this.load();

        const expressions = resultsArray.map(r => r.originalLine).join('\n').replace(/\*/g, '×');
        const endResults = resultsArray.map(r => r.result).join('\n');

        // Don't save duplicate consecutive
        if (history.length > 0 && history[0].expr === expressions) return;

        history.unshift({
            id: Date.now().toString(),
            expr: expressions,
            res: endResults,
            latex: latex,
            results: resultsArray,
            date: new Date().toISOString()
        });

        // Limit to 50 items
        if (history.length > 50) history.pop();

        localStorage.setItem(STORAGE_KEY, JSON.stringify(history));
    }
};


// ── Inteligência Artificial (ai) ──────────────────────────────

const API_URL = 'https://gen.pollinations.ai/v1/chat/completions';
const API_KEY = 'sk_EsId2Rcx7d3NjucjcH3K6IDzfDljITos';

/**
 * Pollinations AI API (OpenAI-compatible)
 * @param {string} prompt The multiline prompt
 * @param {string} action 'explain', 'hint', or 'check'
 * @returns {Promise<Object>}
 */
async function callAI(prompt, action) {
    let systemInstruction = "";
    if (action === 'explain') {
        systemInstruction = "És um assistente de matemática avançado num programa de tutoria. Ensina e explica, passo-a-passo, a resolução da seguinte expressão ou equações. Começa já pela explicação. Se houver algo sem sentido diz.";
    } else if (action === 'hint') {
        systemInstruction = "És um tutor de matemática. Sem dar a resposta final, fornece uma pequena dica prática de qual o próximo passo na resolução da expressão a seguir.";
    } else if (action === 'check') {
        systemInstruction = "Avalia se a sintaxe e a lógica matemática presente nas linhas a seguir parecem razoáveis e consistentes para cálculo, tendo em conta prioridades de operações.";
    }

    try {
        const response = await fetch(API_URL, {
            method: 'POST',
            headers: {
                'Authorization': `Bearer ${API_KEY}`,
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                model: 'openai',
                messages: [
                    { role: 'system', content: systemInstruction },
                    { role: 'user', content: `Expressão(ões) inserida(s):\n${prompt}` }
                ]
            })
        });

        if (!response.ok) {
            const errBody = await response.json().catch(() => ({}));
            const errMsg = errBody.error?.message || `Erro HTTP ${response.status}`;
            throw new Error(errMsg);
        }

        const data = await response.json();
        const outputText = data.choices?.[0]?.message?.content;

        if (!outputText || outputText.trim().length === 0) throw new Error("A IA devolveu um valor vazio.");

        let formattedData = formatAIOutput(outputText);

        return {
            steps: [],
            final: formattedData,
            action: action,
            warnings: []
        };
    } catch (e) {
        return { error: `Erro da IA: ${e.message}` };
    }
}

function formatAIOutput(text) {
    let remaining = text;

    // Process display math first: $$ ... $$
    remaining = remaining.replace(/\$\$([\s\S]*?)\$\$/g, (match, latex) => {
        try {
            const markup = window.MathfieldElement.convertLatexToMarkup(latex.trim());
            return `<div class="ai-math-block">${markup}</div>`;
        } catch {
            return `<code>${escapeHTML(latex)}</code>`;
        }
    });

    // Process inline math: $ ... $
    remaining = remaining.replace(/\$([^\$]+?)\$/g, (match, latex) => {
        try {
            const markup = window.MathfieldElement.convertLatexToMarkup(latex.trim());
            return `<span class="ai-math-inline">${markup}</span>`;
        } catch {
            return `<code>${escapeHTML(latex)}</code>`;
        }
    });

    let result = remaining
        .replace(/\n/g, '<br>')
        .replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>')
        .replace(/\*(.*?)\*/g, '<em>$1</em>');

    return result;
}

// Cache modal elements
const modalOverlay = document.getElementById('ai-modal-overlay');
const modalBody = document.getElementById('ai-modal-body');
const modalClose = document.getElementById('ai-modal-close');

function appendAIResponse(data) {

    if (data.loading) {
        Elements.aiOutput.innerHTML = `
            <div class="ai-step" id="ai-loading" style="border-left-color: var(--accent-color);">
                <i class="fa-solid fa-spinner fa-spin"></i> A analisar o teu pedido de '${data.action}'...
            </div>
        `;
        return;
    }

    // Clear small panel loading
    Elements.aiOutput.innerHTML = '';

    if (data.error) {
        Elements.aiOutput.innerHTML = `
            <div class="ai-step" style="border-left-color: #ef4444;">
                <i class="fa-solid fa-triangle-exclamation"></i> ${data.error}
            </div>
        `;
        return;
    }

    // Build modal content
    let html = '';

    if (data.steps && data.steps.length > 0) {
        html += `<div class="ai-step">`;
        html += `<strong>Passos / Análises:</strong><br><br>`;
        data.steps.forEach(step => {
            html += `• ${step}<br>`;
        });
        html += `</div>`;
    }

    if (data.final) {
        html += `<div class="ai-step" style="border-left-color: #10b981;">
            ${data.final}
        </div>`;
    }

    if (data.warnings && data.warnings.length > 0) {
        data.warnings.forEach(warn => {
            html += `<div class="ai-step" style="border-left-color: #f59e0b; font-size: 13px;">
                <i class="fa-solid fa-circle-info"></i> ${warn}
            </div>`;
        });
    }

    // Show in modal
    modalBody.innerHTML = html;
    modalOverlay.classList.remove('hidden');

    // Close handlers
    modalClose.onclick = () => modalOverlay.classList.add('hidden');
    modalOverlay.addEventListener('click', (e) => {
        if (e.target === modalOverlay) modalOverlay.classList.add('hidden');
    });
}


// ── Interface (ui) ────────────────────────────────────────────

const Elements = {
    mathInput: document.getElementById('math-input'),
    resultsDisplay: document.getElementById('results-display'),

    // Keypads
    basicKeypad: document.getElementById('basic-keypad'),
    advancedRight: document.getElementById('advanced-right'),
    keys: document.querySelectorAll('.key'),

    // Toggles
    toggleAdvanced: document.getElementById('toggle-advanced'),
    toggleAngle: document.getElementById('toggle-angle'),
    themeToggle: document.getElementById('theme-toggle'),

    // AI
    aiOutput: document.getElementById('ai-output'),
    btnAiExplain: document.getElementById('ai-explain'),
    btnAiHint: document.getElementById('ai-hint'),

    toastContainer: document.getElementById('toast-container')
};

function updateResults(resultsArray) {
    Elements.resultsDisplay.innerHTML = '';

    resultsArray.forEach(item => {
        const div = document.createElement('div');
        div.className = 'result-line';

        if (item.type === 'empty') {
            div.innerHTML = `<div class="expr">&nbsp;</div><div class="res">&nbsp;</div>`;
            Elements.resultsDisplay.appendChild(div);
            return;
        }

        const isError = item.type === 'error';
        const resClass = isError ? 'res error' : 'res';

        const safeExpr = formatDisplay(escapeHTML(item.line));
        const safeRes = formatDisplay(escapeHTML(item.result));

        div.innerHTML = `
            <div class="expr">${safeExpr}</div>
            <div class="${resClass}">
                <span>${safeRes}</span>
                ${!isError && item.result ? `<button class="insert-result-btn" title="Inserir na calculadora"><i class="fa-solid fa-arrow-turn-down"></i></button>` : ''}
            </div>
        `;

        const insertBtn = div.querySelector('.insert-result-btn');
        if (insertBtn) {
            insertBtn.addEventListener('click', (e) => {
                e.stopPropagation();
                Elements.mathInput.executeCommand(['insert', String(item.result)]);
                Elements.mathInput.focus();
            });
        }

        Elements.resultsDisplay.appendChild(div);
    });

    Elements.resultsDisplay.scrollTop = Elements.resultsDisplay.scrollHeight;
}

function showToast(msg, type = 'info') {
    const toast = document.createElement('div');
    toast.className = `toast toast-${type}`;
    toast.textContent = msg;

    Elements.toastContainer.appendChild(toast);

    setTimeout(() => {
        toast.style.animation = 'slideUp 0.3s ease reverse forwards';
        setTimeout(() => {
            if (Elements.toastContainer.contains(toast)) {
                Elements.toastContainer.removeChild(toast);
            }
        }, 300);
    }, 3000);
}

function escapeHTML(str) {
    if (typeof str !== 'string') return str;
    return str.replace(/[&<>'"]/g,
        tag => ({
            '&': '&amp;',
            '<': '&lt;',
            '>': '&gt;',
            "'": '&#39;',
            '"': '&quot;'
        }[tag] || tag)
    );
}

function formatDisplay(str) {
    if (typeof str !== 'string') return str;
    str = str.replace(/\*/g, '×');
    str = str.replace(/\b([xy])\b/g, '<span class="math-var">$1</span>');
    return str;
}


// ── Aplicação Principal (app) ─────────────────────────────────

let isAdvancedMode = false;

// Initialization
function init() {
    setupEventListeners();

    // Load theme from localStorage
    const savedTheme = localStorage.getItem('calc-theme') || 'dark';
    document.documentElement.setAttribute('data-theme', savedTheme);
    if (savedTheme === 'light') {
        const icon = Elements.themeToggle.querySelector('i');
        icon.className = 'fa-solid fa-sun';
    }
}

function setupEventListeners() {
    // MathLive: replace cdot with times (show × instead of ·)
    Elements.mathInput.addEventListener('input', () => {
        const latex = Elements.mathInput.getValue('latex');
        if (latex.includes('\\cdot')) {
            const pos = Elements.mathInput.caretPoint;
            Elements.mathInput.setValue(latex.replace(/\\cdot/g, '\\times '), { suppressChangeNotifications: true });
            Elements.mathInput.caretPoint = pos;
        }
    });

    // Click anywhere to focus the math input
    document.addEventListener('click', (e) => {
        const isInteractive = e.target.closest('button, input, textarea, select, a, math-field, .history-popup, .toolbar-btn, .toggle-btn');
        if (!isInteractive) {
            Elements.mathInput.focus();
        }
    });

    // 2. Toggles
    Elements.toggleAdvanced.addEventListener('click', () => {
        isAdvancedMode = !isAdvancedMode;
        const mathInput = Elements.mathInput;
        if (isAdvancedMode) {
            Elements.toggleAdvanced.classList.add('active');
            Elements.advancedRight.classList.remove('hidden');
            Elements.toggleAngle.classList.remove('hidden');
            mathInput.style.minHeight = '100px';
        } else {
            Elements.toggleAdvanced.classList.remove('active');
            Elements.advancedRight.classList.add('hidden');
            Elements.toggleAngle.classList.add('hidden');
            mathInput.style.minHeight = '48px';
        }
    });

    Elements.toggleAngle.addEventListener('click', () => {
        const isDeg = EngineConfig.angleMode === 'deg';
        EngineConfig.angleMode = isDeg ? 'rad' : 'deg';
        Elements.toggleAngle.textContent = EngineConfig.angleMode === 'rad' ? 'Rad' : 'Deg';
        Elements.toggleAngle.classList.toggle('active', !isDeg);
    });

    // Shift key for inverse trig
    const shiftBtn = document.getElementById('shift-toggle');
    const advPanel = document.getElementById('advanced-right');
    if (shiftBtn) {
        shiftBtn.addEventListener('click', () => {
            shiftBtn.classList.toggle('active');
            advPanel.classList.toggle('shift-active');
        });
    }

    Elements.themeToggle.addEventListener('click', () => {
        const currentTheme = document.documentElement.getAttribute('data-theme');
        const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
        document.documentElement.setAttribute('data-theme', newTheme);
        localStorage.setItem('calc-theme', newTheme);

        const icon = Elements.themeToggle.querySelector('i');
        icon.className = newTheme === 'dark' ? 'fa-solid fa-moon' : 'fa-solid fa-sun';
    });

    // 3. Toolbar buttons (History + Mic)
    const btnHistory = document.getElementById('btn-history');
    const btnMic = document.getElementById('btn-mic');

    // History button - toggle popup
    if (btnHistory) {
        const historyPopup = document.getElementById('history-popup');
        const historyList = document.getElementById('history-popup-list');
        const historyClose = document.getElementById('history-popup-close');
        const historyClear = document.getElementById('history-popup-clear');

        function renderPopupHistory() {
            const history = HistoryManager.load();
            if (history.length === 0) {
                historyList.innerHTML = '<p class="history-empty">Nenhum cálculo no histórico.</p>';
                return;
            }
            historyList.innerHTML = '';
            history.forEach(item => {
                const date = new Date(item.date);
                const dateStr = `${date.getHours().toString().padStart(2, '0')}:${date.getMinutes().toString().padStart(2, '0')} - ${date.getDate()}/${date.getMonth() + 1}`;
                const div = document.createElement('div');
                div.className = 'h-item';
                div.innerHTML = `<div class="h-expr">${item.expr}</div><div class="h-res"><span>= ${item.res}</span><button class="h-copy-btn" title="Copiar resultado"><i class="fa-solid fa-copy"></i></button></div><div class="h-date">${dateStr}</div>`;

                // Copy result button
                div.querySelector('.h-copy-btn').addEventListener('click', (e) => {
                    e.stopPropagation();
                    navigator.clipboard.writeText(item.res).then(() => {
                        showToast('Resultado copiado!', 'success');
                    });
                });

                div.addEventListener('click', () => {
                    if (item.latex) {
                        Elements.mathInput.setValue(item.latex);
                    } else {
                        Elements.mathInput.executeCommand(['insert', item.expr]);
                    }
                    if (item.results && item.results.length > 0) {
                        updateResults(item.results);
                    }
                    Elements.mathInput.focus();
                    historyPopup.classList.add('hidden');
                    showToast('Restaurado do histórico.');
                });
                historyList.appendChild(div);
            });
        }

        btnHistory.addEventListener('click', () => {
            const isHidden = historyPopup.classList.contains('hidden');
            if (isHidden) {
                renderPopupHistory();
                historyPopup.classList.remove('hidden');
            } else {
                historyPopup.classList.add('hidden');
            }
        });

        historyClose.addEventListener('click', () => {
            historyPopup.classList.add('hidden');
        });

        historyClear.addEventListener('click', () => {
            localStorage.removeItem('calc_history');
            renderPopupHistory();
            showToast('Histórico limpo.');
        });
    }

    // Microphone button - voice input
    if (btnMic) {
        let recognition = null;
        let isRecording = false;

        btnMic.addEventListener('click', () => {
            if (isRecording && recognition) {
                recognition.stop();
                return;
            }

            const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;
            if (!SpeechRecognition) {
                showToast('O teu browser não suporta reconhecimento de voz.', 'warning');
                return;
            }

            recognition = new SpeechRecognition();
            recognition.lang = 'pt-PT';
            recognition.continuous = false;
            recognition.interimResults = false;

            recognition.onstart = () => {
                isRecording = true;
                btnMic.classList.add('recording');
                showToast('A ouvir... fala a expressão', 'info');
            };

            recognition.onresult = (event) => {
                let text = event.results[0][0].transcript.toLowerCase().trim();

                // --- Translate spoken Portuguese math to symbols ---
                text = text.replace(/multiplicado por/gi, '*');
                text = text.replace(/vezes/gi, '*');
                text = text.replace(/\bpor\b/gi, '*');

                text = text.replace(/a dividir por/gi, '/');
                text = text.replace(/dividido por/gi, '/');
                text = text.replace(/dividido/gi, '/');
                text = text.replace(/\bsobre\b/gi, '/');

                text = text.replace(/mais/gi, '+');
                text = text.replace(/menos/gi, '-');

                text = text.replace(/elevado a/gi, '^');
                text = text.replace(/ao quadrado/gi, '^2');
                text = text.replace(/ao cubo/gi, '^3');
                text = text.replace(/\bquadrado\b/gi, '^2');
                text = text.replace(/\bcubo\b/gi, '^3');
                text = text.replace(/à quarta/gi, '^4');
                text = text.replace(/à quinta/gi, '^5');

                text = text.replace(/raiz quadrada de/gi, 'sqrt(');
                text = text.replace(/raiz quadrada/gi, 'sqrt(');
                text = text.replace(/raiz cúbica de/gi, 'cbrt(');
                text = text.replace(/raiz cubica de/gi, 'cbrt(');
                text = text.replace(/raiz cúbica/gi, 'cbrt(');
                text = text.replace(/raiz cubica/gi, 'cbrt(');
                text = text.replace(/raiz de/gi, 'sqrt(');

                text = text.replace(/arco seno de/gi, 'asin(');
                text = text.replace(/arco cosseno de/gi, 'acos(');
                text = text.replace(/arco tangente de/gi, 'atan(');
                text = text.replace(/arco seno/gi, 'asin(');
                text = text.replace(/arco cosseno/gi, 'acos(');
                text = text.replace(/arco tangente/gi, 'atan(');
                text = text.replace(/seno de/gi, 'sin(');
                text = text.replace(/cosseno de/gi, 'cos(');
                text = text.replace(/tangente de/gi, 'tan(');
                text = text.replace(/seno/gi, 'sin(');
                text = text.replace(/cosseno/gi, 'cos(');
                text = text.replace(/tangente/gi, 'tan(');

                text = text.replace(/logaritmo natural de/gi, 'ln(');
                text = text.replace(/logaritmo natural/gi, 'ln(');
                text = text.replace(/logaritmo de/gi, 'log(');
                text = text.replace(/logaritmo/gi, 'log(');

                text = text.replace(/\bpi\b/gi, 'pi');
                text = text.replace(/número de euler/gi, 'e');

                text = text.replace(/abrir par[eê]ntesis/gi, '(');
                text = text.replace(/fechar par[eê]ntesis/gi, ')');
                text = text.replace(/abre par[eê]ntesis/gi, '(');
                text = text.replace(/fecha par[eê]ntesis/gi, ')');

                text = text.replace(/por cento/gi, '%');
                text = text.replace(/porcento/gi, '%');
                text = text.replace(/percentagem/gi, '%');

                text = text.replace(/igual a/gi, '=');
                text = text.replace(/\bigual\b/gi, '=');

                text = text.replace(/fatorial de/gi, 'factorial(');
                text = text.replace(/fatorial/gi, '!');

                text = text.replace(/vírgula/gi, '.');
                text = text.replace(/ponto/gi, '.');

                text = text.replace(/\bzero\b/gi, '0');
                text = text.replace(/\bum\b/gi, '1');
                text = text.replace(/\buma\b/gi, '1');
                text = text.replace(/\bdois\b/gi, '2');
                text = text.replace(/\bduas\b/gi, '2');
                text = text.replace(/\btrês\b/gi, '3');
                text = text.replace(/\btres\b/gi, '3');
                text = text.replace(/\bquatro\b/gi, '4');
                text = text.replace(/\bcinco\b/gi, '5');
                text = text.replace(/\bseis\b/gi, '6');
                text = text.replace(/\bsete\b/gi, '7');
                text = text.replace(/\boito\b/gi, '8');
                text = text.replace(/\bnove\b/gi, '9');
                text = text.replace(/\bdez\b/gi, '10');

                text = text.replace(/(\d)\s*x\s*(\d)/gi, '$1*$2');
                text = text.replace(/\s+/g, '');

                Elements.mathInput.executeCommand(['insert', text]);
                Elements.mathInput.focus();
                showToast(`Inserido: ${text}`, 'success');
            };

            recognition.onerror = (event) => {
                isRecording = false;
                btnMic.classList.remove('recording');
                if (event.error !== 'aborted') {
                    showToast('Erro no reconhecimento de voz', 'error');
                }
            };

            recognition.onend = () => {
                isRecording = false;
                btnMic.classList.remove('recording');
            };

            navigator.mediaDevices.getUserMedia({ audio: true })
                .then(stream => {
                    stream.getTracks().forEach(t => t.stop());
                    recognition.start();
                })
                .catch(err => {
                    console.error('Mic error:', err.name, err.message);
                    if (err.name === 'NotAllowedError') {
                        showToast('Clica no ícone 🔒 na barra de endereços → Permissões do site → Microfone → Permitir', 'warning');
                    } else {
                        showToast('Erro ao aceder ao microfone: ' + err.message, 'error');
                    }
                });
        });
    }

    // Copy as LaTeX button
    const btnCopyLatex = document.getElementById('btn-copy-latex');
    if (btnCopyLatex) {
        btnCopyLatex.addEventListener('click', () => {
            const latex = Elements.mathInput.getValue('latex');
            if (!latex || !latex.trim()) {
                showToast('Nada para copiar — escreve uma expressão primeiro.', 'warning');
                return;
            }
            navigator.clipboard.writeText(latex).then(() => {
                btnCopyLatex.classList.add('copied');
                showToast('LaTeX copiado!', 'success');
                setTimeout(() => btnCopyLatex.classList.remove('copied'), 1200);
            }).catch(() => {
                showToast('Erro ao copiar para a área de transferência.', 'error');
            });
        });
    }

    // Paste LaTeX auto-detection
    Elements.mathInput.addEventListener('paste', (e) => {
        const pasted = (e.clipboardData || window.clipboardData).getData('text');
        if (!pasted) return;

        const looksLikeLatex = /\\(?:frac|sqrt|int|sum|prod|lim|log|ln|sin|cos|tan|alpha|beta|gamma|delta|pi|theta|infty|cdot|times|div|pm|leq|geq|neq|approx|left|right|begin|end|matrix|binom)\b/.test(pasted);

        if (looksLikeLatex) {
            e.preventDefault();
            e.stopPropagation();
            Elements.mathInput.setValue(pasted, { suppressChangeNotifications: false });
            Elements.mathInput.focus();
            showToast('LaTeX detetado e convertido!', 'success');
        }
    });

    // 4. Buttons (Keypad)
    const shiftBtnRef = document.getElementById('shift-toggle');
    const advPanelRef = Elements.advancedRight;

    Elements.keys.forEach(key => {
        key.addEventListener('click', () => {
            let val = key.getAttribute('data-val');
            const cmd = key.getAttribute('data-cmd');
            const latex = key.getAttribute('data-latex');
            const action = key.getAttribute('data-action');

            const shiftVal = key.getAttribute('data-shift-val');
            const shiftLatex = key.getAttribute('data-shift-latex');
            if (shiftBtnRef && shiftBtnRef.classList.contains('active') && (shiftVal || shiftLatex)) {
                shiftBtnRef.classList.remove('active');
                advPanelRef.classList.remove('shift-active');
                if (shiftLatex) {
                    handleKeypadInput(null, null, shiftLatex, null);
                    return;
                }
                val = shiftVal;
            }

            handleKeypadInput(val, cmd, latex, action);
        });
    });

    // 5. Keyboard support
    Elements.mathInput.addEventListener('keydown', (e) => {
        if (e.key === 'Enter') {
            if (!isAdvancedMode || (isAdvancedMode && !e.shiftKey)) {
                e.preventDefault();
                handleSolveSubmit();
            }
        }
    });

    // 6. AI Buttons
    Elements.btnAiExplain.addEventListener('click', () => handleAIRequest('explain'));
    Elements.btnAiHint.addEventListener('click', () => handleAIRequest('hint'));
}

// ── Keypad handler ─────────────
function handleKeypadInput(val, cmd, latex, action) {
    const input = Elements.mathInput;

    if (val === 'clear') {
        input.value = '';
        updateResults([]);
        input.focus();
        return;
    }

    if (val === 'solve') {
        handleSolveSubmit();
        return;
    }

    if (val === 'backspace') {
        input.executeCommand('deleteBackward');
        input.focus();
        return;
    }

    if (val === 'pct') {
        val = '%';
    }

    // Handle smart actions
    if (action === 'smartExponent') {
        const beforeCursor = input.getValue('latex').substring(0, input.caretPoint);
        const lastChar = beforeCursor.trim().slice(-1);
        const isAfterValue = /[0-9a-zA-Z\)}\]]/.test(lastChar);

        if (isAfterValue) {
            input.insert('^{\\placeholder{}}', { focus: true });
        } else {
            input.insert('\\placeholder{}^{\\placeholder{}}', { focus: true });
        }
        input.focus();
        return;
    }

    // Insert LaTeX template, Command, or plain text
    if (latex) {
        input.insert(latex, { focus: true });
    } else if (cmd) {
        input.executeCommand(cmd);
    } else if (val) {
        input.executeCommand(['insert', val]);
    }

    input.focus();
}

function evaluateCurrentInput() {
    const text = Elements.mathInput.getValue('ascii-math');
    if (!text.trim()) {
        updateResults([]);
        return;
    }
    const results = processMultiline(text);
    updateResults(results);
    return results;
}

function handleSolveSubmit() {
    const results = evaluateCurrentInput();
    if (!results || results.length === 0) return;

    const validLines = results.filter(r => r.type !== 'empty' && r.type !== 'error');
    if (validLines.length > 0) {
        const latex = Elements.mathInput.getValue('latex');
        HistoryManager.save(validLines, latex);
        showToast("Resolvido e guardado no histórico!");
    }
}

async function handleAIRequest(actionType) {
    const text = Elements.mathInput.getValue('ascii-math').trim();
    if (!text) {
        showToast("Escreve uma equação primeiro!", "warning");
        return;
    }

    appendAIResponse({ loading: true, action: actionType });

    try {
        const response = await callAI(text, actionType);
        appendAIResponse(response);
    } catch (e) {
        showToast("Erro ao contactar o AI Assistant.", "error");
        appendAIResponse({ error: "Falha na comunicação com a API." });
    }
}

// Start app
document.addEventListener('DOMContentLoaded', init);
