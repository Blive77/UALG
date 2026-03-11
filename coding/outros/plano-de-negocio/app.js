/* ============================
   Plano de Negócio — App Logic
   Plan CRUD, Tab Navigation, SWOT,
   EVEF Calculations, PDF Generation
   ============================ */

(function () {
    'use strict';

    // ============================
    // STATE
    // ============================
    const STORAGE_KEY = 'plano_negocios_plans';
    let plans = [];
    let currentPlanId = null;
    let currentTab = 0;
    const TAB_NAMES = ['Promotor', 'Mercado', 'Análise SWOT', 'EVEF', 'Finalização'];

    // ============================
    // DOM REFS
    // ============================
    const $ = id => document.getElementById(id);
    const $$ = sel => document.querySelectorAll(sel);

    const sidebar = $('sidebar');
    const plansItems = $('plansItems');
    const welcomeScreen = $('welcomeScreen');
    const planEditor = $('planEditor');
    const planNameEl = $('planName');
    const planDateEl = $('planDate');
    const progressFill = $('progressFill');
    const progressText = $('progressText');
    const tabsNav = $('tabsNav');
    const tabContent = $('tabContent');
    const btnPrev = $('btnPrev');
    const btnNext = $('btnNext');
    const toast = $('toast');

    // ============================
    // AUTH
    // ============================
    const AUTH_KEY = 'plano_auth_session';
    const CRED_USER = 'fabio';
    const CRED_PASS = 'estafacil';

    function checkAuth() {
        if (sessionStorage.getItem(AUTH_KEY) === 'true') {
            showApp();
            return;
        }
        $('loginOverlay').classList.remove('hidden');
    }

    async function showApp() {
        $('loginOverlay').classList.add('hidden');
        await init();
    }

    function bindLogin() {
        $('loginForm').addEventListener('submit', function (e) {
            e.preventDefault();
            const user = $('loginUser').value.trim();
            const pass = $('loginPass').value;
            if (user === CRED_USER && pass === CRED_PASS) {
                sessionStorage.setItem(AUTH_KEY, 'true');
                showApp();
            } else {
                $('loginError').style.display = 'block';
                $('loginPass').value = '';
                $('loginPass').focus();
            }
        });
    }

    // ============================
    // INIT
    // ============================
    async function init() {
        await loadPlans();
        await loadCaeData();
        renderPlansList();
        bindEvents();
        initCaeAutocomplete();

        // If plans exist, select the first one
        if (plans.length > 0) {
            selectPlan(plans[0].id);
        }
    }

    // ============================
    // STORAGE (Server API)
    // ============================
    const API_BASE = '/api/plans';

    async function loadPlans() {
        try {
            const resp = await fetch(API_BASE);
            if (resp.ok) {
                plans = await resp.json();
                // Update local cache
                localStorage.setItem(STORAGE_KEY, JSON.stringify(plans));
                return;
            }
        } catch (e) {
            console.warn('Servidor indisponível, a usar cache local:', e);
        }
        // Fallback to localStorage
        try {
            const data = localStorage.getItem(STORAGE_KEY);
            plans = data ? JSON.parse(data) : [];
        } catch {
            plans = [];
        }
    }

    function savePlans() {
        // Save to local cache immediately
        localStorage.setItem(STORAGE_KEY, JSON.stringify(plans));
    }

    async function savePlanToServer(plan) {
        if (!plan) return;
        try {
            await fetch(API_BASE, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(plan)
            });
        } catch (e) {
            console.warn('Erro ao gravar no servidor:', e);
        }
    }

    async function deletePlanFromServer(planId) {
        try {
            await fetch(API_BASE + '/' + planId, { method: 'DELETE' });
        } catch (e) {
            console.warn('Erro ao eliminar no servidor:', e);
        }
    }

    function getCurrentPlan() {
        return plans.find(p => p.id === currentPlanId);
    }

    // ============================
    // FILE PERSISTENCE
    // ============================
    function saveToFile() {
        const plan = getCurrentPlan();
        if (!plan) {
            showToast('Selecione um plano primeiro.', 'error');
            return;
        }
        saveFormData();
        const jsonStr = JSON.stringify(plan, null, 2);
        const blob = new Blob([jsonStr], { type: 'application/json' });
        const url = URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = (plan.name || 'plano') + '.json';
        document.body.appendChild(a);
        a.click();
        document.body.removeChild(a);
        URL.revokeObjectURL(url);
        showToast('Plano guardado em ficheiro!', 'success');
    }

    function loadFromFile(file) {
        if (!file) return;
        const reader = new FileReader();
        reader.onload = function (e) {
            try {
                const imported = JSON.parse(e.target.result);
                if (!imported.name || !imported.data) {
                    showToast('Ficheiro inválido — formato não reconhecido.', 'error');
                    return;
                }
                // Check if a plan with same id already exists
                const existing = plans.find(p => p.id === imported.id);
                if (existing) {
                    // Update existing plan data
                    Object.assign(existing, imported);
                    showToast('Plano "' + imported.name + '" atualizado!', 'success');
                } else {
                    // Ensure unique id
                    imported.id = imported.id || 'plan_' + Date.now();
                    plans.push(imported);
                    showToast('Plano "' + imported.name + '" importado!', 'success');
                }
                savePlans();
                savePlanToServer(imported);
                renderPlansList();
                selectPlan(imported.id);
            } catch (err) {
                showToast('Erro ao ler o ficheiro: ' + err.message, 'error');
            }
        };
        reader.readAsText(file);
    }

    // ============================
    // PLAN CRUD
    // ============================
    function createPlan(name) {
        const plan = {
            id: 'plan_' + Date.now(),
            name: name || 'Novo Plano ' + (plans.length + 1),
            createdAt: new Date().toISOString(),
            data: {
                socios: [],
                investimentos: [],
                swot: { strengths: [], weaknesses: [], opportunities: [], threats: [] }
            }
        };
        plans.push(plan);
        savePlans();
        savePlanToServer(plan);
        renderPlansList();
        selectPlan(plan.id);
        showToast('Plano criado com sucesso!', 'success');
    }

    function deletePlan(id) {
        plans = plans.filter(p => p.id !== id);
        savePlans();
        deletePlanFromServer(id);
        renderPlansList();
        if (currentPlanId === id) {
            currentPlanId = null;
            showWelcome();
        }
        showToast('Plano eliminado.', 'success');
    }

    function renamePlan(id, newName) {
        const plan = plans.find(p => p.id === id);
        if (plan) {
            plan.name = newName;
            savePlans();
            savePlanToServer(plan);
            renderPlansList();
            if (currentPlanId === id) {
                planNameEl.textContent = newName;
            }
            showToast('Plano renomeado.', 'success');
        }
    }

    // ============================
    // RENDER PLANS LIST
    // ============================
    function renderPlansList() {
        plansItems.innerHTML = '';
        if (plans.length === 0) {
            plansItems.innerHTML = '<p style="padding:0.75rem;color:var(--text-muted);font-size:0.8rem;">Nenhum plano criado.</p>';
            return;
        }
        plans.forEach(plan => {
            const item = document.createElement('div');
            item.className = 'plan-item' + (plan.id === currentPlanId ? ' active' : '');
            item.innerHTML = `
                <span class="plan-item-icon">📄</span>
                <span class="plan-item-name">${escapeHtml(plan.name)}</span>
            `;
            item.addEventListener('click', () => selectPlan(plan.id));
            plansItems.appendChild(item);
        });
    }

    // ============================
    // SELECT PLAN
    // ============================
    function selectPlan(id) {
        currentPlanId = id;
        currentTab = 0;
        const plan = getCurrentPlan();
        if (!plan) return;

        welcomeScreen.style.display = 'none';
        planEditor.style.display = 'block';
        planNameEl.textContent = plan.name;
        planDateEl.textContent = 'Criado em ' + new Date(plan.createdAt).toLocaleDateString('pt-PT');

        renderPlansList();
        loadFormData();
        switchTab(0);
        updateProgress();

        // Close sidebar on mobile
        sidebar.classList.remove('open');
    }

    function showWelcome() {
        welcomeScreen.style.display = 'flex';
        planEditor.style.display = 'none';
    }

    // ============================
    // TAB NAVIGATION
    // ============================
    function switchTab(index) {
        currentTab = index;

        // Update tab buttons
        $$('.tab-btn').forEach((btn, i) => {
            btn.classList.toggle('active', i === index);
        });

        // Update tab panes
        $$('.tab-pane').forEach((pane, i) => {
            pane.classList.toggle('active', i === index);
        });

        // Update nav buttons
        btnPrev.style.visibility = index === 0 ? 'hidden' : 'visible';
        btnNext.textContent = index === 4 ? '✓ Concluir' : 'Seguinte →';

        updateProgress();
    }

    function updateProgress() {
        const pct = Math.round(((currentTab + 1) / 5) * 100);
        progressFill.style.width = pct + '%';
        progressText.textContent = `Fase ${currentTab + 1} de 5 — ${pct}%`;
    }

    // ============================
    // FORM DATA (SAVE/LOAD)
    // ============================
    function saveFormData() {
        const plan = getCurrentPlan();
        if (!plan) return;

        // Save all input/textarea/select values
        $$('[data-field]').forEach(el => {
            const field = el.dataset.field;
            if (el.type === 'checkbox') {
                plan.data[field] = el.checked;
            } else {
                plan.data[field] = el.value;
            }
        });

        // Save socios table
        plan.data.socios = getTableData('tbodySocios', ['nome', 'habilitacoes', 'experiencia', 'participacao']);

        // Save investimentos table
        plan.data.investimentos = getTableData('tbodyInvestimentos', ['descricao', 'categoria', 'valor']);

        savePlans();
        savePlanToServer(plan);
    }

    function loadFormData() {
        const plan = getCurrentPlan();
        if (!plan) return;

        // Restore all fields
        $$('[data-field]').forEach(el => {
            const field = el.dataset.field;
            if (el.type === 'checkbox') {
                el.checked = !!plan.data[field];
            } else {
                el.value = plan.data[field] || '';
            }
        });

        // Restore socios
        renderSocios(plan.data.socios || []);

        // Restore investimentos
        renderInvestimentos(plan.data.investimentos || []);

        // Restore SWOT items
        renderSwotItems();

        // Restore organogram
        renderOrganogram();
        updateOrgParentDropdown();

        // Update EVEF calculations
        updateEVEFCalculations();
        updateInvestimentoTotal();
    }

    function getTableData(tbodyId, fields) {
        const rows = $(tbodyId).querySelectorAll('tr');
        const data = [];
        rows.forEach(row => {
            const inputs = row.querySelectorAll('input, select');
            const rowData = {};
            fields.forEach((f, i) => {
                rowData[f] = inputs[i] ? inputs[i].value : '';
            });
            data.push(rowData);
        });
        return data;
    }

    // ============================
    // SOCIOS TABLE
    // ============================
    function renderSocios(socios) {
        const tbody = $('tbodySocios');
        tbody.innerHTML = '';
        socios.forEach((s, i) => addSocioRow(s));
    }

    function addSocioRow(data) {
        const tbody = $('tbodySocios');
        const tr = document.createElement('tr');
        tr.innerHTML = `
            <td><input type="text" value="${escapeAttr(data?.nome || '')}" placeholder="Nome completo"></td>
            <td><input type="text" value="${escapeAttr(data?.habilitacoes || '')}" placeholder="Licenciatura, Mestrado..."></td>
            <td><input type="text" value="${escapeAttr(data?.experiencia || '')}" placeholder="Experiência relevante"></td>
            <td><input type="number" value="${data?.participacao || ''}" placeholder="%" min="0" max="100"></td>
            <td><button class="btn-remove-row" title="Remover">✕</button></td>
        `;
        tr.querySelector('.btn-remove-row').addEventListener('click', () => {
            tr.remove();
            saveFormData();
        });
        tr.querySelectorAll('input').forEach(inp => inp.addEventListener('change', saveFormData));
        tbody.appendChild(tr);
    }

    // ============================
    // INVESTIMENTOS TABLE
    // ============================
    function renderInvestimentos(items) {
        const tbody = $('tbodyInvestimentos');
        tbody.innerHTML = '';
        items.forEach(item => addInvestimentoRow(item));
    }

    function addInvestimentoRow(data) {
        const tbody = $('tbodyInvestimentos');
        const tr = document.createElement('tr');
        tr.innerHTML = `
            <td><input type="text" value="${escapeAttr(data?.descricao || '')}" placeholder="Ex: Equipamento informático"></td>
            <td>
                <select>
                    <option value="Corpóreo" ${data?.categoria === 'Corpóreo' ? 'selected' : ''}>Corpóreo</option>
                    <option value="Incorpóreo" ${data?.categoria === 'Incorpóreo' ? 'selected' : ''}>Incorpóreo</option>
                    <option value="Fundo de Maneio" ${data?.categoria === 'Fundo de Maneio' ? 'selected' : ''}>Fundo de Maneio</option>
                    <option value="Outro" ${data?.categoria === 'Outro' ? 'selected' : ''}>Outro</option>
                </select>
            </td>
            <td><input type="number" value="${data?.valor || ''}" placeholder="0" min="0"></td>
            <td><button class="btn-remove-row" title="Remover">✕</button></td>
        `;
        tr.querySelector('.btn-remove-row').addEventListener('click', () => {
            tr.remove();
            saveFormData();
            updateInvestimentoTotal();
        });
        tr.querySelectorAll('input, select').forEach(inp => {
            inp.addEventListener('change', () => {
                saveFormData();
                updateInvestimentoTotal();
            });
        });
        tbody.appendChild(tr);
    }

    function updateInvestimentoTotal() {
        const rows = $('tbodyInvestimentos').querySelectorAll('tr');
        let total = 0;
        rows.forEach(row => {
            const val = parseFloat(row.querySelectorAll('input')[1]?.value) || 0;
            total += val;
        });
        $('totalInvestimento').textContent = formatCurrency(total);
    }

    // ============================
    // SWOT
    // ============================
    function renderSwotItems() {
        const plan = getCurrentPlan();
        if (!plan) return;
        const swot = plan.data.swot || { strengths: [], weaknesses: [], opportunities: [], threats: [] };

        ['strengths', 'weaknesses', 'opportunities', 'threats'].forEach(key => {
            const container = $('swot' + key.charAt(0).toUpperCase() + key.slice(1));
            container.innerHTML = '';
            (swot[key] || []).forEach((item, i) => {
                const div = document.createElement('div');
                div.className = 'swot-item';
                div.innerHTML = `
                    <span>• ${escapeHtml(item)}</span>
                    <button class="swot-item-remove" title="Remover">✕</button>
                `;
                div.querySelector('.swot-item-remove').addEventListener('click', () => {
                    swot[key].splice(i, 1);
                    plan.data.swot = swot;
                    savePlans();
                    renderSwotItems();
                });
                container.appendChild(div);
            });
        });
    }

    function addSwotItem(category) {
        const plan = getCurrentPlan();
        if (!plan) return;
        if (!plan.data.swot) plan.data.swot = { strengths: [], weaknesses: [], opportunities: [], threats: [] };

        const inputMap = {
            strengths: 'inputStrength',
            weaknesses: 'inputWeakness',
            opportunities: 'inputOpportunity',
            threats: 'inputThreat'
        };
        const input = $(inputMap[category]);
        const value = input.value.trim();
        if (!value) return;

        plan.data.swot[category].push(value);
        savePlans();
        input.value = '';
        renderSwotItems();
    }

    // ============================
    // EVEF CALCULATIONS
    // ============================
    function updateEVEFCalculations() {
        for (let yr = 1; yr <= 3; yr++) {
            const vendas = parseFloat(document.querySelector(`[data-field="dr_vendas_${yr}"]`)?.value) || 0;
            const cmvmc = parseFloat(document.querySelector(`[data-field="dr_cmvmc_${yr}"]`)?.value) || 0;
            const fse = parseFloat(document.querySelector(`[data-field="dr_fse_${yr}"]`)?.value) || 0;
            const pessoal = parseFloat(document.querySelector(`[data-field="dr_pessoal_${yr}"]`)?.value) || 0;
            const dep = parseFloat(document.querySelector(`[data-field="dr_dep_${yr}"]`)?.value) || 0;
            const juros = parseFloat(document.querySelector(`[data-field="dr_juros_${yr}"]`)?.value) || 0;

            const ebit = vendas - cmvmc - fse - pessoal - dep;
            const ebt = ebit - juros;
            const irc = ebt > 0 ? ebt * 0.21 : 0;
            const rl = ebt - irc;

            $(`dr_ebit_${yr}`).textContent = formatCurrency(ebit);
            $(`dr_irc_${yr}`).textContent = formatCurrency(irc);
            $(`dr_rl_${yr}`).textContent = formatCurrency(rl);
        }
    }

    // ============================
    // PDF GENERATION
    // ============================
    function generatePhasePDF(phaseIndex) {
        const plan = getCurrentPlan();
        if (!plan) return;

        const { jsPDF } = window.jspdf;
        const doc = new jsPDF('p', 'mm', 'a4');

        // Colors
        const primary = [99, 102, 241];
        const dark = [15, 23, 42];
        const gray = [100, 116, 139];
        const white = [255, 255, 255];

        // Header
        function drawHeader(title, subtitle) {
            doc.setFillColor(...primary);
            doc.rect(0, 0, 210, 40, 'F');
            doc.setTextColor(...white);
            doc.setFontSize(20);
            doc.setFont('helvetica', 'bold');
            doc.text(title, 15, 20);
            doc.setFontSize(10);
            doc.setFont('helvetica', 'normal');
            doc.text(subtitle, 15, 30);
            doc.setTextColor(...dark);
        }

        // Section heading
        let yPos = 50;
        function addSection(title) {
            checkPageBreak(15);
            doc.setFontSize(13);
            doc.setFont('helvetica', 'bold');
            doc.setTextColor(...primary);
            doc.text(title, 15, yPos);
            yPos += 2;
            doc.setDrawColor(...primary);
            doc.setLineWidth(0.5);
            doc.line(15, yPos, 195, yPos);
            yPos += 8;
            doc.setTextColor(...dark);
        }

        function addField(label, value) {
            if (!value) return;
            checkPageBreak(12);
            doc.setFontSize(8);
            doc.setFont('helvetica', 'bold');
            doc.setTextColor(...gray);
            doc.text(label.toUpperCase(), 15, yPos);
            yPos += 5;
            doc.setFontSize(10);
            doc.setFont('helvetica', 'normal');
            doc.setTextColor(...dark);
            const lines = doc.splitTextToSize(value, 175);
            doc.text(lines, 15, yPos);
            yPos += lines.length * 5 + 4;
        }

        function checkPageBreak(neededSpace) {
            if (yPos + neededSpace > 280) {
                doc.addPage();
                yPos = 20;
            }
        }

        function addFooter() {
            const pageCount = doc.internal.getNumberOfPages();
            for (let i = 1; i <= pageCount; i++) {
                doc.setPage(i);
                doc.setFontSize(7);
                doc.setTextColor(...gray);
                doc.text(`${plan.name} — Página ${i} de ${pageCount}`, 105, 290, { align: 'center' });
            }
        }

        const d = plan.data;

        // --- Phase 0: Promotor ---
        if (phaseIndex === 0 || phaseIndex === -1) {
            drawHeader('1. Promotor', `${plan.name} — Apresentação e Caracterização`);
            addSection('Identificação da Empresa');
            addField('Denominação Social', d.empresa_nome);
            addField('C.A.E.', d.empresa_cae);
            addField('Localização', d.empresa_localizacao);
            addField('Capital Social', d.empresa_capital ? formatCurrency(parseFloat(d.empresa_capital)) : '');

            addSection('Missão, Visão e Valores');
            addField('Missão', d.empresa_missao);
            addField('Visão', d.empresa_visao);
            addField('Valores', d.empresa_valores);

            if (d.socios && d.socios.length > 0) {
                addSection('Sócios / Empreendedores');
                const sociosData = d.socios.map(s => [s.nome || '', s.habilitacoes || '', s.experiencia || '', (s.participacao || '') + '%']);
                doc.autoTable({
                    startY: yPos,
                    head: [['Nome', 'Habilitações', 'Experiência', 'Part. (%)']],
                    body: sociosData,
                    margin: { left: 15, right: 15 },
                    styles: { fontSize: 9, cellPadding: 3 },
                    headStyles: { fillColor: primary, textColor: white, fontStyle: 'bold' },
                    alternateRowStyles: { fillColor: [241, 245, 249] },
                    theme: 'grid'
                });
                yPos = doc.lastAutoTable.finalY + 10;
            }

            addField('Órgãos Sociais', d.empresa_orgaos);
        }

        // --- Phase 1: Mercado ---
        if (phaseIndex === 1 || phaseIndex === -1) {
            if (phaseIndex === -1) { doc.addPage(); yPos = 10; }
            drawHeader('2. Mercado', `${plan.name} — Marketing Mix (4 P's)`);
            yPos = 50;

            addSection('Produto / Serviço');
            addField('Descrição', d.prod_descricao);
            addField('Marca', d.prod_marca);
            addField('Embalagem / Design', d.prod_embalagem);
            addField('Diferenciação', d.prod_diferenciacao);
            addField('Garantias', d.prod_garantias);

            addSection('Preço');
            addField('Política de Preços', d.preco_politica);
            addField('Descontos', d.preco_descontos);
            addField('Prazos de Pagamento', d.preco_prazos);

            addSection('Distribuição');
            addField('Canais de Venda', d.dist_canais);
            addField('Logística', d.dist_logistica);

            addSection('Comunicação');
            addField('Website', d.com_website);
            addField('Redes Sociais', d.com_redes);
            addField('Estratégia de Comunicação', d.com_estrategia);
            addField('Identidade Visual', d.com_identidade);
        }

        // --- Phase 2: SWOT ---
        if (phaseIndex === 2 || phaseIndex === -1) {
            if (phaseIndex === -1) { doc.addPage(); yPos = 10; }
            drawHeader('3. Análise SWOT', `${plan.name} — Matriz Estratégica`);
            yPos = 50;

            const swot = d.swot || {};
            const swotData = [
                ['Pontos Fortes\n(Strengths)', (swot.strengths || []).map(s => '• ' + s).join('\n') || '—',
                    'Pontos Fracos\n(Weaknesses)', (swot.weaknesses || []).map(s => '• ' + s).join('\n') || '—'],
                ['Oportunidades\n(Opportunities)', (swot.opportunities || []).map(s => '• ' + s).join('\n') || '—',
                    'Ameaças\n(Threats)', (swot.threats || []).map(s => '• ' + s).join('\n') || '—']
            ];

            doc.autoTable({
                startY: yPos,
                head: [['', 'Fatores Positivos', '', 'Fatores Negativos']],
                body: [
                    ['Análise\nInterna', (swot.strengths || []).map(s => '• ' + s).join('\n') || '—', '', (swot.weaknesses || []).map(s => '• ' + s).join('\n') || '—'],
                    ['Análise\nExterna', (swot.opportunities || []).map(s => '• ' + s).join('\n') || '—', '', (swot.threats || []).map(s => '• ' + s).join('\n') || '—']
                ],
                margin: { left: 15, right: 15 },
                styles: { fontSize: 9, cellPadding: 5, valign: 'top' },
                headStyles: { fillColor: primary, textColor: white, fontStyle: 'bold' },
                columnStyles: { 0: { fontStyle: 'bold', cellWidth: 25 }, 2: { cellWidth: 5 } },
                theme: 'grid'
            });
            yPos = doc.lastAutoTable.finalY + 12;

            addSection('Estratégias Cruzadas');
            addField('S-O (Agressiva)', d.swot_so);
            addField('S-T (Diversificação)', d.swot_st);
            addField('W-O (Reestruturação)', d.swot_wo);
            addField('W-T (Defensiva)', d.swot_wt);
        }

        // --- Phase 3: EVEF ---
        if (phaseIndex === 3 || phaseIndex === -1) {
            if (phaseIndex === -1) { doc.addPage(); yPos = 10; }
            drawHeader('4. EVEF', `${plan.name} — Estudo de Viabilidade Económico-Financeira`);
            yPos = 50;

            if (d.investimentos && d.investimentos.length > 0) {
                addSection('Plano de Investimentos');
                const invData = d.investimentos.map(inv => [inv.descricao || '', inv.categoria || '', formatCurrency(parseFloat(inv.valor) || 0)]);
                const totalInv = d.investimentos.reduce((sum, inv) => sum + (parseFloat(inv.valor) || 0), 0);
                invData.push(['TOTAL', '', formatCurrency(totalInv)]);

                doc.autoTable({
                    startY: yPos,
                    head: [['Descrição', 'Categoria', 'Valor (€)']],
                    body: invData,
                    margin: { left: 15, right: 15 },
                    styles: { fontSize: 9, cellPadding: 3 },
                    headStyles: { fillColor: primary, textColor: white, fontStyle: 'bold' },
                    alternateRowStyles: { fillColor: [241, 245, 249] },
                    theme: 'grid',
                    didParseCell: function (data) {
                        if (data.row.index === invData.length - 1) {
                            data.cell.styles.fontStyle = 'bold';
                            data.cell.styles.fillColor = [230, 230, 250];
                        }
                    }
                });
                yPos = doc.lastAutoTable.finalY + 10;
            }

            addSection('Fontes de Financiamento');
            addField('Capital Próprio', d.fin_capital_proprio ? formatCurrency(parseFloat(d.fin_capital_proprio)) : '');
            addField('Empréstimo Bancário', d.fin_emprestimo ? formatCurrency(parseFloat(d.fin_emprestimo)) : '');
            addField('Subsídios / Incentivos', d.fin_subsidios ? formatCurrency(parseFloat(d.fin_subsidios)) : '');
            addField('Outros', d.fin_outros ? formatCurrency(parseFloat(d.fin_outros)) : '');

            addSection('Demonstração de Resultados Previsionais');
            const drRows = [];
            const fields = [
                { label: 'Vendas / Prestação de Serviços', key: 'dr_vendas' },
                { label: 'CMVMC', key: 'dr_cmvmc' },
                { label: 'FSE', key: 'dr_fse' },
                { label: 'Gastos com Pessoal', key: 'dr_pessoal' },
                { label: 'Depreciações e Amortizações', key: 'dr_dep' },
                { label: 'Juros e Encargos', key: 'dr_juros' },
            ];
            fields.forEach(f => {
                drRows.push([f.label, formatCurrency(parseFloat(d[f.key + '_1']) || 0), formatCurrency(parseFloat(d[f.key + '_2']) || 0), formatCurrency(parseFloat(d[f.key + '_3']) || 0)]);
            });

            // Calculate EBIT and RL for PDF
            for (let yr = 1; yr <= 3; yr++) {
                const v = parseFloat(d[`dr_vendas_${yr}`]) || 0;
                const c = parseFloat(d[`dr_cmvmc_${yr}`]) || 0;
                const f = parseFloat(d[`dr_fse_${yr}`]) || 0;
                const p = parseFloat(d[`dr_pessoal_${yr}`]) || 0;
                const dep = parseFloat(d[`dr_dep_${yr}`]) || 0;
                const j = parseFloat(d[`dr_juros_${yr}`]) || 0;
                const ebit = v - c - f - p - dep;
                const ebt = ebit - j;
                const irc = ebt > 0 ? ebt * 0.21 : 0;
                const rl = ebt - irc;
                if (yr === 1) {
                    drRows.push(['EBIT', formatCurrency(ebit), '', '']);
                    drRows.push(['IRC (21%)', formatCurrency(irc), '', '']);
                    drRows.push(['Resultado Líquido', formatCurrency(rl), '', '']);
                } else {
                    const idx = drRows.length - 3;
                    drRows[drRows.length - 3][yr] = formatCurrency(ebit);
                    drRows[drRows.length - 2][yr] = formatCurrency(irc);
                    drRows[drRows.length - 1][yr] = formatCurrency(rl);
                }
            }

            doc.autoTable({
                startY: yPos,
                head: [['Rubrica', 'Ano 1 (€)', 'Ano 2 (€)', 'Ano 3 (€)']],
                body: drRows,
                margin: { left: 15, right: 15 },
                styles: { fontSize: 8, cellPadding: 3 },
                headStyles: { fillColor: primary, textColor: white, fontStyle: 'bold' },
                alternateRowStyles: { fillColor: [241, 245, 249] },
                theme: 'grid',
                didParseCell: function (data) {
                    if (data.row.index >= drRows.length - 3) {
                        data.cell.styles.fontStyle = 'bold';
                    }
                    if (data.row.index === drRows.length - 1) {
                        data.cell.styles.fillColor = [230, 230, 250];
                    }
                }
            });
            yPos = doc.lastAutoTable.finalY + 10;

            addSection('Indicadores de Viabilidade');
            addField('VAL (Valor Atual Líquido)', d.ind_val ? formatCurrency(parseFloat(d.ind_val)) : '');
            addField('TIR (Taxa Interna de Rentabilidade)', d.ind_tir ? d.ind_tir + '%' : '');
            addField('Payback', d.ind_payback ? d.ind_payback + ' anos' : '');
            addField('Notas Cash-Flows', d.cf_notas);
        }

        // --- Phase 4: Finalização ---
        if (phaseIndex === 4 || phaseIndex === -1) {
            if (phaseIndex === -1) { doc.addPage(); yPos = 10; }
            drawHeader('5. Finalização', `${plan.name} — Resumo e Anexos`);
            yPos = 50;

            addSection('Resumo Executivo');
            addField('Resumo', d.resumo_exec);

            addSection('Checklist de Anexos');
            const anexos = [
                { key: 'anexo_cv', label: 'CVs dos promotores' },
                { key: 'anexo_orcamentos', label: 'Orçamentos de fornecedores' },
                { key: 'anexo_contratos', label: 'Contratos de promessa/arrendamento' },
                { key: 'anexo_inqueritos', label: 'Inquéritos / Estudos de mercado' },
                { key: 'anexo_plantas', label: 'Plantas do espaço' },
                { key: 'anexo_outros', label: 'Outros documentos' },
            ];
            anexos.forEach(a => {
                checkPageBreak(7);
                doc.setFontSize(10);
                doc.setFont('helvetica', 'normal');
                doc.text((d[a.key] ? '☑' : '☐') + ' ' + a.label, 20, yPos);
                yPos += 7;
            });

            yPos += 5;
            addField('Notas Finais', d.notas_finais);
        }

        addFooter();

        // Open in new tab (avoids Chrome blocking downloads over HTTP)
        const phaseName = phaseIndex === -1 ? 'Completo' : TAB_NAMES[phaseIndex];
        const pdfBlob = doc.output('blob');
        const blobUrl = URL.createObjectURL(pdfBlob);
        const win = window.open(blobUrl, '_blank');
        if (!win) {
            // Popup blocked fallback — force download via anchor
            const a = document.createElement('a');
            a.href = blobUrl;
            a.download = `${plan.name} - ${phaseName}.pdf`;
            document.body.appendChild(a);
            a.click();
            document.body.removeChild(a);
        }
        showToast(`PDF "${phaseName}" exportado com sucesso!`, 'success');
    }

    // ============================
    // EVENTS
    // ============================
    function bindEvents() {
        // New plan
        $('btnNewPlan').addEventListener('click', () => createPlan());
        $('btnWelcomeNew').addEventListener('click', () => createPlan());

        // Tabs
        tabsNav.addEventListener('click', e => {
            const btn = e.target.closest('.tab-btn');
            if (!btn) return;
            saveFormData();
            switchTab(parseInt(btn.dataset.tab));
        });

        // Next / Prev
        btnNext.addEventListener('click', () => {
            saveFormData();
            if (currentTab < 4) switchTab(currentTab + 1);
            else showToast('Plano concluído! Exporte o PDF final.', 'success');
        });

        btnPrev.addEventListener('click', () => {
            saveFormData();
            if (currentTab > 0) switchTab(currentTab - 1);
        });

        // Export phase PDF
        $('btnExportPhase').addEventListener('click', () => {
            saveFormData();
            generatePhasePDF(currentTab);
        });

        // Export full PDF
        $('btnExportFull').addEventListener('click', () => {
            saveFormData();
            generatePhasePDF(-1);
        });

        // Rename
        $('btnRenamePlan').addEventListener('click', () => {
            const plan = getCurrentPlan();
            if (!plan) return;
            $('renameInput').value = plan.name;
            $('renameModal').style.display = 'flex';
            $('renameInput').focus();
        });

        $('btnConfirmRename').addEventListener('click', () => {
            const newName = $('renameInput').value.trim();
            if (newName) {
                renamePlan(currentPlanId, newName);
                $('renameModal').style.display = 'none';
            }
        });

        $('btnCancelRename').addEventListener('click', () => {
            $('renameModal').style.display = 'none';
        });

        // Delete
        $('btnDeletePlan').addEventListener('click', () => {
            $('deleteModal').style.display = 'flex';
        });

        $('btnConfirmDelete').addEventListener('click', () => {
            deletePlan(currentPlanId);
            $('deleteModal').style.display = 'none';
        });

        $('btnCancelDelete').addEventListener('click', () => {
            $('deleteModal').style.display = 'none';
        });

        // File save/load
        $('btnSaveFile').addEventListener('click', () => {
            saveFormData();
            const plan = getCurrentPlan();
            if (!plan) { showToast('Selecione um plano primeiro.', 'error'); return; }
            savePlanToServer(plan).then(() => {
                showToast('Plano gravado no servidor!', 'success');
            });
        });
        $('btnLoadFile').addEventListener('click', () => $('fileInput').click());
        $('fileInput').addEventListener('change', e => {
            if (e.target.files[0]) {
                loadFromFile(e.target.files[0]);
                e.target.value = ''; // reset so same file can be loaded again
            }
        });

        // Add sócio
        $('btnAddSocio').addEventListener('click', () => {
            addSocioRow({});
            saveFormData();
        });

        // Add investimento
        $('btnAddInvestimento').addEventListener('click', () => {
            addInvestimentoRow({});
            saveFormData();
        });

        // SWOT add buttons
        $$('.btn-swot-add').forEach(btn => {
            btn.addEventListener('click', () => addSwotItem(btn.dataset.target));
        });

        // SWOT enter key
        $$('.swot-input').forEach(input => {
            input.addEventListener('keypress', e => {
                if (e.key === 'Enter') {
                    const target = input.parentElement.querySelector('.btn-swot-add').dataset.target;
                    addSwotItem(target);
                }
            });
        });

        // Auto-save on input change
        document.addEventListener('change', e => {
            if (e.target.matches('[data-field]')) {
                saveFormData();
            }
        });

        document.addEventListener('input', e => {
            if (e.target.matches('[data-field]')) {
                // Debounced save for text input
                clearTimeout(e.target._saveTimeout);
                e.target._saveTimeout = setTimeout(() => saveFormData(), 500);
            }
        });

        // EVEF calculations on input
        document.addEventListener('input', e => {
            if (e.target.dataset.field && e.target.dataset.field.startsWith('dr_')) {
                updateEVEFCalculations();
            }
        });

        // Sidebar toggle (mobile)
        $('sidebarToggle').addEventListener('click', () => {
            sidebar.classList.toggle('open');
        });

        // Close modals on overlay click
        $$('.modal-overlay').forEach(modal => {
            modal.addEventListener('click', e => {
                if (e.target === modal) modal.style.display = 'none';
            });
        });

        // Escape key closes modals
        document.addEventListener('keydown', e => {
            if (e.key === 'Escape') {
                $$('.modal-overlay').forEach(m => m.style.display = 'none');
            }
        });

        // Help buttons
        $$('.help-btn').forEach(btn => {
            btn.addEventListener('click', e => {
                e.stopPropagation();
                openHelpModal(btn.dataset.help);
            });
        });

        // Close help modal
        $('btnCloseHelp').addEventListener('click', () => closeHelpModal());

        // Organogram
        $('btnAddOrgMember').addEventListener('click', () => addOrgMember());
        $('orgNome').addEventListener('keypress', e => {
            if (e.key === 'Enter') addOrgMember();
        });
    }

    // ============================
    // HELP MODAL
    // ============================
    const HELP_TEXTS = {
        empresa: {
            title: 'Identificação da Empresa',
            body: '<ul>' +
                '<li>Nome (denominação social)</li>' +
                '<li>C.A.E. — Classificação das Atividades Económicas (consultar em ine.pt)</li>' +
                '<li>Localização geográfica (morada completa)</li>' +
                '<li>Capital social — montante total de dinheiro, bens ou ativos que os sócios investem para iniciar e manter a operação da empresa</li>' +
                '</ul>' +
                '<p>O capital social serve como garantia financeira inicial, cobrindo despesas antes da geração de lucro. Nas sociedades por quotas, o valor mínimo é de €1 por quota. Sociedades anónimas exigem um mínimo de €50.000.</p>'
        },
        missao: {
            title: 'Missão, Visão e Valores',
            body: '<ul>' +
                '<li><strong>Missão</strong> — Razão de ser da empresa. Qual é o propósito fundamental?</li>' +
                '<li><strong>Visão</strong> — O que a empresa quer ser. Onde se vê daqui a 5-10 anos?</li>' +
                '<li><strong>Valores</strong> — No que a empresa acredita. Princípios orientadores que guiam as decisões.</li>' +
                '</ul>'
        },
        socios: {
            title: 'Sócios / Empreendedores',
            body: '<p>Identifique cada sócio ou empreendedor com:</p>' +
                '<ul>' +
                '<li>Qualificações académicas (habilitações literárias)</li>' +
                '<li>Experiência profissional relevante</li>' +
                '<li>Características e qualidades como empreendedores</li>' +
                '<li>Percentagem de participação no capital social (%)</li>' +
                '</ul>'
        },
        estrutura: {
            title: 'Estrutura Organizativa',
            body: '<p>Descreva a estrutura organizacional e o modelo de gestão da empresa:</p>' +
                '<ul>' +
                '<li>Órgãos sociais (Assembleia Geral, Gerência, Conselho Fiscal)</li>' +
                '<li>Organograma — quem reporta a quem</li>' +
                '<li>Funções-chave e responsabilidades de cada cargo</li>' +
                '</ul>'
        },
        produto: {
            title: 'Produto / Serviço (Product)',
            body: '<p>O que é que vamos oferecer para satisfazer as necessidades ou desejos dos clientes?</p>' +
                '<ul>' +
                '<li>Que características físicas tem o produto?</li>' +
                '<li><strong>Marca:</strong> como identificar e diferenciar?</li>' +
                '<li><strong>Embalagem:</strong> como proteger e aumentar a agressividade comercial?</li>' +
                '<li><strong>Garantia</strong> e serviço pós-venda</li>' +
                '<li><strong>Design</strong> do produto/serviço</li>' +
                '<li>Qual o calendário de lançamento dos produtos/serviços?</li>' +
                '<li>Quando se iniciará a operação?</li>' +
                '<li>O que têm de especial para merecerem a preferência dos clientes?</li>' +
                '</ul>'
        },
        preco: {
            title: 'Preço (Price)',
            body: '<ul>' +
                '<li>Como é que vai ser fixado o preço? Que fatores serão tidos em conta?</li>' +
                '<li><strong>Adaptação por segmento:</strong> preços para individuais, para grupos, para empresas…</li>' +
                '<li><strong>Adaptação ao fator tempo:</strong> épocas alta/baixa, épocas especiais (Natal, Páscoa…)</li>' +
                '<li>Qual a estratégia inicial de preços e a sua evolução?</li>' +
                '<li>Quais são as opções de pagamento?</li>' +
                '</ul>'
        },
        distribuicao: {
            title: 'Distribuição (Place)',
            body: '<p>Como será feita a colocação dos produtos/serviços no mercado?</p>' +
                '<ul>' +
                '<li><strong>Distribuição física:</strong> Quais são os pontos de venda?</li>' +
                '<li>Será feito recurso a <strong>plataformas digitais</strong>? Quais?</li>' +
                '<li>Que valores estarão associados (custos de levar os produtos/serviços até aos clientes)?</li>' +
                '<li>Quem realizará o <strong>trabalho comercial</strong>? Alguém da empresa ou será contratado externamente?</li>' +
                '</ul>'
        },
        comunicacao: {
            title: 'Comunicação (Promotion)',
            body: '<ul>' +
                '<li>Qual a <strong>estratégia de comunicação</strong>?</li>' +
                '<li>Qual é a mensagem?</li>' +
                '<li><strong>Logotipo</strong> — design e criação de identidade</li>' +
                '<li><strong>Marca</strong> e registo da marca</li>' +
                '<li>Está prevista uma <strong>página Web</strong>? Quais as funcionalidades? Em que línguas?</li>' +
                '<li><strong>Redes sociais</strong> — Quais?</li>' +
                '<li>Que <strong>materiais de comunicação</strong> vão ser utilizados? (folhetos, brochuras…)</li>' +
                '<li>Participação em <strong>feiras, eventos</strong>…</li>' +
                '</ul>'
        },
        swot: {
            title: 'Análise SWOT',
            body: '<p>A análise SWOT combina a <strong>análise interna</strong> (pontos fortes e fracos) e a <strong>análise externa</strong> (oportunidades e ameaças) para determinar onde competir e como se diferenciar, criando uma vantagem competitiva sustentável.</p>' +
                '<ul>' +
                '<li><strong>Pontos Fortes (Strengths)</strong> — vantagens internas da empresa</li>' +
                '<li><strong>Pontos Fracos (Weaknesses)</strong> — limitações internas</li>' +
                '<li><strong>Oportunidades (Opportunities)</strong> — fatores externos favoráveis</li>' +
                '<li><strong>Ameaças (Threats)</strong> — fatores externos desfavoráveis</li>' +
                '</ul>'
        },
        estrategias: {
            title: 'Estratégias Cruzadas',
            body: '<ul>' +
                '<li><strong>S-O (Agressivas):</strong> Alavancar com os pontos fortes as oportunidades detetadas, gerando boas condições para o crescimento sustentado da empresa.</li>' +
                '<li><strong>S-T (Diversificação):</strong> Utilizar os pontos fortes para fazer face às ameaças.</li>' +
                '<li><strong>W-O (Reestruturação):</strong> Corrigir os pontos fracos que estão a impedir o aproveitamento das oportunidades que se deparam à empresa.</li>' +
                '<li><strong>W-T (Defensivas):</strong> Eliminar os pontos fracos da empresa em áreas nas quais se enfrenta ameaças.</li>' +
                '</ul>'
        },
        investimentos: {
            title: 'Plano de Investimentos',
            body: '<p>Elaboração do mapa de investimento:</p>' +
                '<ul>' +
                '<li>Componentes do investimento, calendarização, valores e impostos</li>' +
                '<li><strong>Corpóreo:</strong> equipamentos, viaturas, mobiliário, infraestruturas</li>' +
                '<li><strong>Incorpóreo:</strong> software, licenças, patentes, desenvolvimento</li>' +
                '<li><strong>Fundo de Maneio:</strong> capital necessário para as operações correntes</li>' +
                '</ul>'
        },
        financiamento: {
            title: 'Fontes de Financiamento',
            body: '<p>Elaboração do mapa de financiamento:</p>' +
                '<ul>' +
                '<li><strong>Capitais próprios:</strong> capital social, suprimentos dos sócios</li>' +
                '<li><strong>Capitais alheios:</strong> empréstimos bancários, leasing, financiamentos</li>' +
                '<li><strong>Subsídios/Incentivos:</strong> Portugal 2030, IAPMEI, StartUP Portugal</li>' +
                '<li>Calendarização e valores previstos para cada fonte</li>' +
                '</ul>'
        },
        resultados: {
            title: 'Demonstração de Resultados Previsionais',
            body: '<p>Projeções financeiras para 3 anos incluindo:</p>' +
                '<ul>' +
                '<li><strong>Vendas / Prestação de Serviços</strong> — receitas previstas</li>' +
                '<li><strong>CMVMC</strong> — Custos das Mercadorias Vendidas e Matérias Consumidas</li>' +
                '<li><strong>FSE</strong> — Fornecimentos e Serviços Externos</li>' +
                '<li><strong>Gastos com Pessoal</strong> — salários e encargos sociais</li>' +
                '<li><strong>Depreciações e Amortizações</strong></li>' +
                '<li><strong>EBIT</strong> — Resultado Operacional (calculado automaticamente)</li>' +
                '<li><strong>Resultado Líquido</strong> — após juros e IRC a 21%</li>' +
                '</ul>'
        },
        cashflows: {
            title: 'Mapa de Cash-Flows',
            body: '<p>Fluxos de caixa previsionais para 3 anos. Explique as assunções utilizadas:</p>' +
                '<ul>' +
                '<li>Projeções de receitas e despesas</li>' +
                '<li>Crescimento projetado de clientes/utilizadores</li>' +
                '<li>Taxa de conversão e ARPU (receita média por utilizador)</li>' +
                '<li>Taxa de atualização utilizada</li>' +
                '<li>Custos de aquisição de cliente (CAC) e valor do ciclo de vida (LTV)</li>' +
                '</ul>'
        },
        indicadores: {
            title: 'Indicadores de Viabilidade',
            body: '<ul>' +
                '<li><strong>VAL (Valor Atual Líquido)</strong> — soma dos cash-flows atualizados. O projeto é viável se VAL &gt; 0.</li>' +
                '<li><strong>TIR (Taxa Interna de Rentabilidade)</strong> — taxa de rentabilidade do projeto. Viável se TIR &gt; taxa de atualização.</li>' +
                '<li><strong>Payback</strong> — período de recuperação do investimento. Tempo necessário para recuperar o capital investido.</li>' +
                '</ul>'
        },
        resumo: {
            title: 'Resumo Executivo',
            body: '<p>Normalmente é a <strong>última parte a ser escrita, mas a primeira a ser lida</strong>. Deve incluir:</p>' +
                '<ul>' +
                '<li>Promotor do projeto</li>' +
                '<li>Síntese do negócio (em que consiste o modelo de negócio)</li>' +
                '<li>Principais objetivos</li>' +
                '<li>Proposta de valor</li>' +
                '<li>Mercado-alvo</li>' +
                '<li>Calendarização</li>' +
                '<li>Elementos financeiros-chave</li>' +
                '<li>Resultados esperados</li>' +
                '</ul>'
        },
        anexos: {
            title: 'Checklist de Anexos',
            body: '<p>Documentação de suporte que deve acompanhar o plano de negócio:</p>' +
                '<ul>' +
                '<li>Currículos (CVs) dos promotores</li>' +
                '<li>Orçamentos reais de fornecedores</li>' +
                '<li>Contratos de promessa ou arrendamento</li>' +
                '<li>Inquéritos ou estudos de mercado</li>' +
                '<li>Plantas do espaço / localização</li>' +
                '<li>Outros documentos relevantes</li>' +
                '</ul>'
        },
        notas: {
            title: 'Notas Finais',
            body: '<p>Observações adicionais ao trabalho:</p>' +
                '<ul>' +
                '<li>Notas metodológicas e fontes consultadas</li>' +
                '<li>Benchmarks utilizados para as projeções</li>' +
                '<li>Limitações e pressupostos do plano</li>' +
                '<li>Estado atual do projeto (fase de desenvolvimento)</li>' +
                '</ul>'
        },
        organograma: {
            title: 'Organograma',
            body: '<p>O organograma representa a <strong>estrutura organizacional e modelo de gestão</strong> da empresa de forma visual.</p>' +
                '<ul>' +
                '<li>Adicione cada membro com o seu <strong>nome</strong> e <strong>cargo/função</strong></li>' +
                '<li>Defina a <strong>hierarquia</strong> escolhendo o superior de cada membro</li>' +
                '<li>Membros sem superior ficam no topo do organograma</li>' +
                '<li>O organograma é guardado automaticamente com o plano</li>' +
                '</ul>'
        }
    };

    function openHelpModal(key) {
        const data = HELP_TEXTS[key];
        if (!data) return;
        $('helpModalTitle').textContent = data.title;
        $('helpModalBody').innerHTML = data.body;
        $('helpModal').style.display = 'flex';
    }

    function closeHelpModal() {
        $('helpModal').style.display = 'none';
    }

    // ============================
    // ORGANOGRAM
    // ============================
    function getOrgMembers() {
        const plan = getCurrentPlan();
        if (!plan) return [];
        return plan.data.organograma || [];
    }

    function setOrgMembers(members) {
        const plan = getCurrentPlan();
        if (!plan) return;
        plan.data.organograma = members;
        savePlans();
        savePlanToServer(plan);
    }

    function addOrgMember() {
        const nome = $('orgNome').value.trim();
        const cargo = $('orgCargo').value.trim();
        const parentId = $('orgPai').value;
        if (!nome) return;

        const members = getOrgMembers();
        const member = {
            id: 'org_' + Date.now(),
            nome: nome,
            cargo: cargo || '',
            parentId: parentId || ''
        };
        members.push(member);
        setOrgMembers(members);

        $('orgNome').value = '';
        $('orgCargo').value = '';
        $('orgPai').value = '';

        renderOrganogram();
        updateOrgParentDropdown();
    }

    function removeOrgMember(id) {
        let members = getOrgMembers();
        // Remove the member and reassign children to have no parent
        members = members.filter(m => m.id !== id);
        members.forEach(m => {
            if (m.parentId === id) m.parentId = '';
        });
        setOrgMembers(members);
        renderOrganogram();
        updateOrgParentDropdown();
    }

    function updateOrgParentDropdown() {
        const select = $('orgPai');
        const members = getOrgMembers();
        const currentVal = select.value;
        select.innerHTML = '<option value="">— Topo (sem superior) —</option>';
        members.forEach(m => {
            const opt = document.createElement('option');
            opt.value = m.id;
            opt.textContent = m.nome + (m.cargo ? ' (' + m.cargo + ')' : '');
            select.appendChild(opt);
        });
        select.value = currentVal;
    }

    function renderOrganogram() {
        const canvas = $('orgchartCanvas');
        const members = getOrgMembers();

        if (members.length === 0) {
            canvas.innerHTML = '<div class="orgchart-empty">Sem membros. Adicione o primeiro membro abaixo.</div>';
            return;
        }

        // Build tree
        function buildTree(parentId) {
            const children = members.filter(m => (m.parentId || '') === parentId);
            if (children.length === 0) return '';

            let html = '<div class="org-children">';
            children.forEach(child => {
                const subtree = buildTree(child.id);
                html += '<div class="org-branch">';
                if (parentId !== '') {
                    html += '<div class="org-connector"></div>';
                }
                html += '<div class="org-node" data-org-id="' + child.id + '">';
                html += '<button class="org-node-remove" title="Remover">✕</button>';
                html += '<div class="org-node-name">' + escapeHtml(child.nome) + '</div>';
                if (child.cargo) {
                    html += '<div class="org-node-role">' + escapeHtml(child.cargo) + '</div>';
                }
                html += '</div>';
                if (subtree) {
                    html += '<div class="org-connector"></div>';
                    html += subtree;
                }
                html += '</div>';
            });
            html += '</div>';
            return html;
        }

        canvas.innerHTML = buildTree('');

        // Bind remove buttons
        canvas.querySelectorAll('.org-node-remove').forEach(btn => {
            btn.addEventListener('click', e => {
                e.stopPropagation();
                const node = btn.closest('.org-node');
                if (node) removeOrgMember(node.dataset.orgId);
            });
        });
    }

    // ============================
    // CAE AUTOCOMPLETE
    // ============================
    let caeData = [];

    async function loadCaeData() {
        try {
            const resp = await fetch('/data/cae_rev3.json');
            if (resp.ok) {
                caeData = await resp.json();
            }
        } catch (e) {
            console.warn('Erro ao carregar dados CAE:', e);
        }
    }

    function initCaeAutocomplete() {
        const input = $('empresa_cae');
        const dropdown = $('caeDropdown');
        if (!input || !dropdown) return;

        input.addEventListener('input', () => {
            const query = input.value.trim().toLowerCase();
            if (query.length < 2) {
                dropdown.classList.remove('show');
                return;
            }
            const results = caeData.filter(c =>
                c.code.includes(query) ||
                c.desc.toLowerCase().includes(query)
            ).slice(0, 15);

            if (results.length === 0) {
                dropdown.innerHTML = '<div class="cae-no-results">Nenhum CAE encontrado</div>';
            } else {
                dropdown.innerHTML = results.map(c =>
                    `<div class="cae-option" data-code="${c.code}" data-desc="${escapeAttr(c.desc)}">` +
                    `<span class="cae-option-code">${c.code}</span>` +
                    `<span class="cae-option-desc">${escapeHtml(c.desc)}</span></div>`
                ).join('');
            }
            dropdown.classList.add('show');

            dropdown.querySelectorAll('.cae-option').forEach(opt => {
                opt.addEventListener('click', () => {
                    input.value = opt.dataset.code + ' — ' + opt.dataset.desc;
                    dropdown.classList.remove('show');
                    saveFormData();
                });
            });
        });

        input.addEventListener('focus', () => {
            if (input.value.trim().length >= 2) {
                input.dispatchEvent(new Event('input'));
            }
        });

        document.addEventListener('click', e => {
            if (!e.target.closest('#caeAutocomplete')) {
                dropdown.classList.remove('show');
            }
        });
    }

    // ============================
    // UTILITIES
    // ============================
    function escapeHtml(str) {
        const div = document.createElement('div');
        div.textContent = str || '';
        return div.innerHTML;
    }

    function escapeAttr(str) {
        return (str || '').replace(/"/g, '&quot;').replace(/'/g, '&#39;');
    }

    function formatCurrency(val) {
        return new Intl.NumberFormat('pt-PT', { style: 'currency', currency: 'EUR' }).format(val || 0);
    }

    function showToast(msg, type) {
        toast.textContent = msg;
        toast.className = 'toast ' + (type || '') + ' show';
        clearTimeout(toast._timeout);
        toast._timeout = setTimeout(() => {
            toast.classList.remove('show');
        }, 3000);
    }

    // ============================
    // BOOT
    // ============================
    document.addEventListener('DOMContentLoaded', function () {
        bindLogin();
        checkAuth();
    });
})();
