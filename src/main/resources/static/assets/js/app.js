(function () {
    "use strict";
    const app = document.getElementById("app");
    const toast = document.getElementById("toast");
    const userIdInput = document.getElementById("userIdInput");
    const SLOT_LABELS = {
        mealTime: "用餐时间",
        mood: "心情状态",
        scene: "用餐场景",
        healthGoal: "健康目标",
        cuisine: "菜系偏好",
        taste: "口味偏好",
        convenience: "便利程度"
    };
    const INTENTS = [
        "MEAL_RECOMMENDATION",
        "CLARIFY_NEEDED",
        "MEAL_ADJUST",
        "MEAL_PLAN",
        "HEALTH_RISK",
        "OTHER"
    ];
    const SOURCE_LABELS = {
        PERSONAL: "个人菜单",
        PUBLIC: "公共餐库"
    };
    const state = {
        home: { loaded: false, personalCount: 0, publicCount: 0 },
        slotOptions: null,
        personalMeals: [],
        publicMeals: [],
        editingMeal: null,
        chat: {
            sourceMode: "PERSONAL",
            sessionId: null,
            sending: false,
            messages: [
                {
                    role: "assistant",
                    text: "你好，我会结合你的用餐时间、口味和场景，从选定的餐食库里给出推荐。今天想吃点什么？"
                }
            ]
        },
        traces: {
            rows: [],
            selected: null,
            loading: false,
            filters: defaultTraceFilters()
        },
        evaluation: {
            report: null,
            loading: false,
            form: defaultRangeForm()
        }
    };
    function defaultRangeForm() {
        const end = new Date();
        const start = new Date(end.getTime() - 24 * 60 * 60 * 1000);
        return {
            startAt: toLocalInputValue(start),
            endAt: toLocalInputValue(end),
            limit: 50,
            includeLlmJudge: false
        };
    }
    function defaultTraceFilters() {
        const range = defaultRangeForm();
        return {
            startAt: range.startAt,
            endAt: range.endAt,
            onlyUnlabeled: false,
            limit: 50,
            sessionId: ""
        };
    }
    function toLocalInputValue(date) {
        const pad = (value) => String(value).padStart(2, "0");
        return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())}T${pad(date.getHours())}:${pad(date.getMinutes())}`;
    }
    function escapeHtml(value) {
        return String(value ?? "")
            .replaceAll("&", "&amp;")
            .replaceAll("<", "&lt;")
            .replaceAll(">", "&gt;")
            .replaceAll('"', "&quot;")
            .replaceAll("'", "&#039;");
    }
    function safeJson(value) {
        if (value === null || value === undefined || value === "") {
            return "";
        }
        try {
            const parsed = typeof value === "string" ? JSON.parse(value) : value;
            return JSON.stringify(parsed, null, 2);
        } catch (error) {
            return String(value);
        }
    }
    function showToast(message, type) {
        toast.textContent = message;
        toast.className = `toast show ${type === "error" ? "error" : ""}`;
        window.clearTimeout(showToast.timer);
        showToast.timer = window.setTimeout(() => {
            toast.className = "toast";
        }, 3200);
    }
    function setLoading(button, loadingText) {
        if (!button) {
            return () => {};
        }
        const oldText = button.textContent;
        button.disabled = true;
        button.textContent = loadingText || "处理中...";
        return () => {
            button.disabled = false;
            button.textContent = oldText;
        };
    }
    async function guard(action, successMessage) {
        try {
            const result = await action();
            if (successMessage) {
                showToast(successMessage);
            }
            return result;
        } catch (error) {
            showToast(error.message || "操作失败", "error");
            throw error;
        }
    }
    function currentRoute() {
        return (location.hash || "#/diet").slice(1).split("?")[0] || "/diet";
    }
    function navigate(route) {
        location.hash = route;
    }
    function setActiveNav(route) {
        document.querySelectorAll("[data-nav]").forEach((item) => {
            item.classList.toggle("active", item.dataset.nav === route);
        });
    }
    function render() {
        const route = currentRoute();
        document.body.dataset.route = route.replace(/^\//, "").replaceAll("/", "-") || "diet";
        setActiveNav(route);
        if (route === "/diet") {
            renderHome();
        } else if (route === "/diet/chat") {
            renderChat();
        } else if (route === "/diet/meals/personal") {
            renderPersonalMeals();
        } else if (route === "/diet/meals/public") {
            renderPublicMeals();
        } else if (route === "/admin/traces") {
            renderTraces();
        } else if (route === "/admin/evaluations") {
            renderEvaluations();
        } else {
            navigate("/diet");
        }
        app.focus({ preventScroll: true });
    }
    function renderHome() {
        app.innerHTML = `
            <section class="hero">
                <div class="hero-panel">
                    <span class="eyebrow"><i></i> 双数据源 · 多 Agent 推荐</span>
                    <h1>从一顿饭的选择，<br><em>到一次推荐的迭代</em></h1>
                    <p>面向用户提供自然对话推荐与个人菜单维护，面向研发提供 Trace 排查、标注和批量评估。每一次使用和反馈，都能回到下一轮优化。</p>
                    <div class="hero-actions">
                        <a class="btn primary" href="#/diet/chat">开始推荐 <span aria-hidden="true">→</span></a>
                        <a class="btn secondary" href="#/diet/meals/personal">维护我的菜单</a>
                    </div>
                    <div class="hero-note"><span>PERSONAL</span><span>PUBLIC</span> 两套数据源随时切换</div>
                </div>
                <aside class="hero-aside">
                    <div class="hero-aside-head">
                        <span>推荐工作台</span>
                        <span class="live-dot">系统就绪</span>
                    </div>
                    <div class="grid stats">
                        ${statCard("我的菜单", state.home.loaded ? state.home.personalCount : "—", "条已维护餐食")}
                        ${statCard("公共餐库", state.home.loaded ? state.home.publicCount : "—", "条可用餐食")}
                        ${statCard("当前用户", DietApi.getUserId(), "独立数据视图")}
                    </div>
                    <div class="mini-conversation">
                        <p>晚餐想吃清淡一点，最好快手</p>
                        <div><span class="mini-avatar">食</span><p>收到，我会从当前餐食库里优先找清淡、快速的晚餐。</p></div>
                    </div>
                </aside>
            </section>
            <section class="loop-section">
                <div class="section-heading">
                    <div>
                        <span class="eyebrow"><i></i> 产品闭环</span>
                        <h2>四套能力，一条迭代链路</h2>
                    </div>
                    <p>把用户体验与研发评测连在同一套系统里</p>
                </div>
                <div class="workflow" aria-label="使用、反馈、标注、评估、迭代流程">
                    ${["使用", "反馈", "标注", "评估", "迭代"].map((step, index) => `<div><span>0${index + 1}</span><strong>${step}</strong></div>`).join('<b aria-hidden="true">→</b>')}
                </div>
                <div class="grid four feature-grid">
                    ${featureCard("01", "用户侧", "对话推荐", "在个人菜单和公共餐库间切换，按自然语言完成澄清、推荐与调整。", "#/diet/chat")}
                    ${featureCard("02", "用户侧", "个人餐食库", "用结构化标签维护常吃餐食，为个性化检索提供稳定的数据基础。", "#/diet/meals/personal")}
                    ${featureCard("03", "研发侧", "Trace 标注", "按请求或会话排查 Agent 链路，并沉淀意图、槽位与澄清标准答案。", "#/admin/traces")}
                    ${featureCard("04", "研发侧", "批量评估", "组合规则评分、反馈归因与可选 LLM Judge，观察整体推荐质量。", "#/admin/evaluations")}
                </div>
            </section>
        `;
        loadHomeStats();
    }
    function statCard(label, value, desc) {
        return `
            <div class="stat-card">
                <span class="muted">${escapeHtml(label)}</span>
                <strong>${escapeHtml(value)}</strong>
                <p class="muted">${escapeHtml(desc)}</p>
            </div>
        `;
    }
    function featureCard(index, eyebrow, title, desc, href) {
        return `
            <article class="card feature-card ${eyebrow === "研发侧" ? "feature-lab" : "feature-user"}">
                <div class="feature-card-top"><span>${escapeHtml(eyebrow)}</span><b>${escapeHtml(index)}</b></div>
                <h3>${escapeHtml(title)}</h3>
                <p>${escapeHtml(desc)}</p>
                <a class="text-link" href="${href}">进入工作台 <span aria-hidden="true">↗</span></a>
            </article>
        `;
    }
    async function loadHomeStats() {
        if (state.home.loaded) {
            return;
        }
        try {
            const [personal, publicMeals] = await Promise.all([
                DietApi.listPersonalMeals(),
                DietApi.listPublicMeals()
            ]);
            state.home = {
                loaded: true,
                personalCount: personal.length,
                publicCount: publicMeals.length
            };
            if (currentRoute() === "/diet") {
                renderHome();
            }
        } catch (error) {
            showToast(error.message || "首页数据加载失败", "error");
        }
    }
    function renderChat() {
        app.innerHTML = `
            <div class="page-heading compact-heading">
                <div>
                    <span class="eyebrow"><i></i> 用户侧 · 对话推荐</span>
                    <h1>今天想吃什么？</h1>
                    <p>说出你的餐次、口味、心情或场景，助手会在信息不足时自然追问。</p>
                </div>
                <button class="btn ghost" data-action="new-session">新建会话</button>
            </div>
            <section class="chat-layout">
                <div class="section chat-window">
                    <div class="chat-toolbar">
                        <div class="source-switch" role="group" aria-label="推荐数据源">
                            <button class="${state.chat.sourceMode === "PERSONAL" ? "active" : ""}" data-action="set-source" data-source="PERSONAL"><span class="source-dot personal"></span>个人菜单</button>
                            <button class="${state.chat.sourceMode === "PUBLIC" ? "active" : ""}" data-action="set-source" data-source="PUBLIC"><span class="source-dot public"></span>公共餐库</button>
                        </div>
                        <span class="session-status"><i></i>${state.chat.sessionId ? `会话 ${escapeHtml(state.chat.sessionId.slice(-8))}` : "发送后自动创建会话"}</span>
                    </div>
                    <div id="messages" class="messages">${state.chat.messages.map(renderMessage).join("")}</div>
                    <form id="chatForm" class="composer">
                        <div class="composer-input">
                            <textarea name="message" placeholder="例如：今晚想吃清淡一点，最好快手一些…" aria-label="输入饮食需求" required></textarea>
                            <small>当前使用 ${escapeHtml(SOURCE_LABELS[state.chat.sourceMode])}</small>
                        </div>
                        <button class="send-button" type="submit" aria-label="发送消息" ${state.chat.sending ? "disabled" : ""}>${state.chat.sending ? '<span class="loading-dot"></span>' : '<span aria-hidden="true">↑</span>'}</button>
                    </form>
                </div>
                <aside class="grid">
                    <div class="card context-card">
                        <span class="side-label">当前推荐范围</span>
                        <div class="context-source"><span class="source-icon">${state.chat.sourceMode === "PERSONAL" ? "私" : "公"}</span><div><strong>${escapeHtml(SOURCE_LABELS[state.chat.sourceMode])}</strong><p>${state.chat.sourceMode === "PERSONAL" ? "基于你维护的餐食标签进行个性化检索" : "基于系统预置餐食快速体验完整推荐"}</p></div></div>
                        <a class="text-link" href="${state.chat.sourceMode === "PERSONAL" ? "#/diet/meals/personal" : "#/diet/meals/public"}">查看数据源 <span>↗</span></a>
                    </div>
                    <div class="card prompt-card">
                        <div class="card-title">
                            <div>
                                <span class="side-label">试着这样问</span>
                                <h3>快捷问题</h3>
                            </div>
                        </div>
                        <div class="quick-prompts">
                            ${["早餐想吃方便一点", "晚饭推荐清淡低脂的", "今天有点累，想吃热乎的", "换一批，不想吃刚才那些"].map((text) => `<button data-action="quick-message" data-message="${escapeHtml(text)}"><span>↗</span>${escapeHtml(text)}</button>`).join("")}
                        </div>
                    </div>
                </aside>
            </section>
        `;
        scrollMessagesToBottom();
    }
    function renderMessage(message) {
        const mealCards = (message.meals || []).map((meal) => renderMealCard(meal, { feedback: true, sessionId: message.sessionId })).join("");
        const missingSlots = message.missingSlots && message.missingSlots.length
            ? `<div class="chips">${message.missingSlots.map((slot) => `<span class="chip selected">${escapeHtml(SLOT_LABELS[slot] || slot)}</span>`).join("")}</div>`
            : "";
        const trace = message.traceId
            ? `<span>traceId：<a href="#/admin/traces" data-action="open-trace" data-trace-id="${escapeHtml(message.traceId)}">${escapeHtml(message.traceId)}</a></span>`
            : "";
        return `
            <article class="message ${message.role}">
                <div class="message-avatar" aria-hidden="true">${message.role === "user" ? "我" : "食"}</div>
                <div class="message-content">
                    <span class="message-role">${message.role === "user" ? "你" : "食刻助手"}</span>
                    <div class="bubble">${escapeHtml(message.text)}</div>
                    ${missingSlots ? `<div class="missing-slots"><small>还需要了解</small>${missingSlots}</div>` : ""}
                    ${mealCards ? `<div class="grid recommendation-list">${mealCards}</div>` : ""}
                    ${trace ? `<div class="message-meta">${trace}</div>` : ""}
                </div>
            </article>
        `;
    }
    function scrollMessagesToBottom() {
        const messages = document.getElementById("messages");
        if (messages) {
            messages.scrollTop = messages.scrollHeight;
        }
    }
    async function submitChat(form) {
        const messageInput = form.elements.message;
        const message = messageInput.value.trim();
        if (!message || state.chat.sending) {
            return;
        }
        state.chat.messages.push({ role: "user", text: message });
        messageInput.value = "";
        state.chat.sending = true;
        renderChat();
        try {
            if (!state.chat.sessionId) {
                const session = await DietApi.createSession();
                state.chat.sessionId = session.sessionId;
            }
            const response = await DietApi.chat({
                sessionId: state.chat.sessionId,
                message,
                sourceMode: state.chat.sourceMode,
                context: {}
            });
            state.chat.sessionId = response.sessionId || state.chat.sessionId;
            state.chat.messages.push({
                role: "assistant",
                text: response.clarifyQuestion || response.speechText || "我已经处理完这轮请求。",
                responseType: response.responseType,
                meals: response.displayBlocks || [],
                missingSlots: response.missingSlots || [],
                traceId: response.traceId,
                sessionId: response.sessionId || state.chat.sessionId
            });
        } catch (error) {
            showToast(error.message || "聊天请求失败", "error");
            state.chat.messages.push({ role: "assistant", text: "这轮请求失败了，请稍后重试。" });
        } finally {
            state.chat.sending = false;
            renderChat();
        }
    }
    function resetChat() {
        state.chat.sessionId = null;
        state.chat.messages = [
            {
                role: "assistant",
                text: "已开启新会话。告诉我你的用餐时间、口味、场景或健康目标，我来推荐。"
            }
        ];
        renderChat();
    }
    async function renderPersonalMeals() {
        if (!state.slotOptions) {
            app.innerHTML = `<section class="section"><div class="empty">标签字典加载中...</div></section>`;
            await ensureSlotOptions();
            if (currentRoute() !== "/diet/meals/personal") {
                return;
            }
        }
        await ensurePersonalMeals();
        if (currentRoute() !== "/diet/meals/personal") {
            return;
        }
        app.innerHTML = `
            <div class="page-heading">
                <div>
                    <span class="eyebrow"><i></i> 用户侧 · 个人餐食库</span>
                    <h1>我的菜单</h1>
                    <p>把常吃的餐食整理成结构化标签，让每次推荐更贴近你的真实选择。</p>
                </div>
                <div class="heading-stat"><strong>${state.personalMeals.length}</strong><span>条餐食</span></div>
            </div>
            <section class="split">
                <div class="section">
                    <div class="card-title">
                        <div>
                            <h2>餐食列表</h2>
                            <p>最近更新的餐食会排在前面。</p>
                        </div>
                        <button class="btn primary" data-action="new-meal"><span>＋</span> 新增餐食</button>
                    </div>
                    <div id="personalMealList">${renderMealList(state.personalMeals, { editable: true })}</div>
                </div>
                <aside class="section meal-editor">
                    ${renderMealForm()}
                </aside>
            </section>
        `;
    }
    function renderMealForm() {
        const meal = state.editingMeal || emptyMeal();
        const title = meal.id ? "编辑餐食" : "新增餐食";
        return `
            <div class="card-title">
                <div>
                    <span class="side-label">${meal.id ? "编辑模式" : "创建模式"}</span>
                    <h3>${title}</h3>
                    <p>直接点击标签完成多选，用餐时间为必选项。</p>
                </div>
            </div>
            <form id="mealForm" class="form-grid">
                <input type="hidden" name="mealId" value="${escapeHtml(meal.id || "")}">
                <div class="field full">
                    <label for="mealName">餐食名称</label>
                    <input id="mealName" name="name" value="${escapeHtml(meal.name || "")}" placeholder="例如：番茄鸡蛋面" required>
                </div>
                ${Object.entries(SLOT_LABELS).map(([key, label]) => renderSlotPicker(key, label, meal[key] || [])).join("")}
                <div class="field full">
                    <div class="button-row">
                        <button class="btn primary" type="submit">${meal.id ? "保存修改" : "创建餐食"}</button>
                        <button class="btn ghost" type="button" data-action="cancel-edit">清空</button>
                    </div>
                </div>
            </form>
        `;
    }
    function renderSlotPicker(key, label, selected) {
        const options = state.slotOptions && state.slotOptions[key] ? state.slotOptions[key] : [];
        const selectedSet = new Set(selected || []);
        const required = key === "mealTime";
        return `
            <fieldset class="field slot-field full">
                <legend>${escapeHtml(label)}${required ? " <em>必选</em>" : ""}</legend>
                <div class="slot-checks">
                    ${options.map((option, index) => {
                        const isSelected = selectedSet.has(option);
                        const id = `slot-${key}-${index}`;
                        return `<label for="${escapeHtml(id)}"><input id="${escapeHtml(id)}" type="checkbox" name="${escapeHtml(key)}" value="${escapeHtml(option)}" ${isSelected ? "checked" : ""}><span>${escapeHtml(option)}</span></label>`;
                    }).join("")}
                </div>
            </fieldset>
        `;
    }
    function emptyMeal() {
        return {
            name: "",
            mealTime: [],
            mood: [],
            scene: [],
            healthGoal: [],
            cuisine: [],
            taste: [],
            convenience: []
        };
    }
    function renderMealList(meals, options) {
        if (!meals.length) {
            return `<div class="empty">暂无餐食。可以先新增几道常吃的菜。</div>`;
        }
        return `<div class="grid two">${meals.map((meal) => renderMealCard(meal, options || {})).join("")}</div>`;
    }
    function renderMealCard(meal, options) {
        const editable = options && options.editable;
        const feedback = options && options.feedback;
        const tags = mealTags(meal);
        return `
            <article class="meal-card">
                <header>
                    <div class="meal-title">
                        <span class="meal-initial" aria-hidden="true">${escapeHtml((meal.name || "餐").slice(0, 1))}</span>
                        <div>
                        <h3>${escapeHtml(meal.name)}</h3>
                            <p class="muted">${meal.sourceType === "PERSONAL" ? "个人菜单" : "公共餐库"}</p>
                        </div>
                    </div>
                    ${meal.matchScore ? `<span class="score">匹配 ${Math.round(meal.matchScore * 100)}%</span>` : ""}
                </header>
                <div class="chips meal-tags">${tags.slice(0, 7).map((tag) => `<span class="chip selected">${escapeHtml(tag)}</span>`).join("")}${tags.length > 7 ? `<span class="chip">+${tags.length - 7}</span>` : ""}</div>
                ${editable ? `
                    <div class="button-row meal-actions">
                        <button class="text-button" data-action="edit-meal" data-id="${escapeHtml(meal.id)}">编辑</button>
                        <button class="text-button danger-text" data-action="delete-meal" data-id="${escapeHtml(meal.id)}">删除</button>
                    </div>
                ` : ""}
                ${feedback ? `
                    <div class="button-row">
                        <button class="btn soft" data-action="feedback" data-action-value="LIKE" data-item-id="${escapeHtml(meal.id)}" data-session-id="${escapeHtml(options.sessionId || "")}">喜欢</button>
                        <button class="btn ghost" data-action="feedback" data-action-value="ADOPT" data-item-id="${escapeHtml(meal.id)}" data-session-id="${escapeHtml(options.sessionId || "")}">采纳</button>
                        <button class="btn ghost" data-action="feedback" data-action-value="DISLIKE" data-item-id="${escapeHtml(meal.id)}" data-session-id="${escapeHtml(options.sessionId || "")}">不合适</button>
                    </div>
                ` : ""}
            </article>
        `;
    }
    function mealTags(meal) {
        return Object.keys(SLOT_LABELS).flatMap((key) => (meal[key] || []).map((value) => `${SLOT_LABELS[key]}：${value}`));
    }
    async function ensurePersonalMeals(force) {
        if (!force && state.personalMeals.length) {
            return;
        }
        try {
            state.personalMeals = await DietApi.listPersonalMeals();
            state.home.loaded = false;
            if (currentRoute() === "/diet/meals/personal") {
                const list = document.getElementById("personalMealList");
                if (list) {
                    list.innerHTML = renderMealList(state.personalMeals, { editable: true });
                }
            }
        } catch (error) {
            showToast(error.message || "个人餐食加载失败", "error");
        }
    }
    async function ensureSlotOptions() {
        if (state.slotOptions) {
            return;
        }
        try {
            state.slotOptions = await DietApi.slotOptions();
        } catch (error) {
            showToast(error.message || "槽位字典加载失败", "error");
            throw error;
        }
    }
    async function saveMeal(form) {
        const { id, payload } = mealPayloadFromForm(form);
        if (!payload.name) {
            showToast("请填写餐食名称", "error");
            return;
        }
        if (!payload.mealTime.length) {
            showToast("请至少选择一个用餐时间标签", "error");
            return;
        }
        const restore = setLoading(form.querySelector("button[type=submit]"), "保存中...");
        try {
            await guard(async () => {
                if (id) {
                    return DietApi.updatePersonalMeal(id, payload);
                }
                return DietApi.createPersonalMeal(payload);
            }, id ? "餐食已更新" : "餐食已创建");
            state.editingMeal = null;
            await ensurePersonalMeals(true);
            renderPersonalMeals();
        } finally {
            restore();
        }
    }
    function mealPayloadFromForm(form) {
        const formData = new FormData(form);
        const payload = {
            name: String(formData.get("name") || "").trim()
        };
        Object.keys(SLOT_LABELS).forEach((key) => {
            payload[key] = formData.getAll(key).filter(Boolean);
        });
        return {
            id: String(formData.get("mealId") || "").trim(),
            payload
        };
    }
    function editMeal(id) {
        const meal = state.personalMeals.find((item) => String(item.id) === String(id));
        if (!meal) {
            showToast("没有找到要编辑的餐食", "error");
            return;
        }
        state.editingMeal = JSON.parse(JSON.stringify(meal));
        renderPersonalMeals();
    }
    async function deleteMeal(id) {
        const meal = state.personalMeals.find((item) => String(item.id) === String(id));
        if (!meal || !window.confirm(`确定删除“${meal.name}”？`)) {
            return;
        }
        await guard(async () => {
            await DietApi.deletePersonalMeal(id);
            await ensurePersonalMeals(true);
            renderPersonalMeals();
        }, "餐食已删除");
    }
    function renderPublicMeals() {
        app.innerHTML = `
            <div class="page-heading">
                <div>
                    <span class="eyebrow"><i></i> 用户侧 · 公共数据源</span>
                    <h1>公共餐库</h1>
                    <p>开箱即用的系统餐食数据，可快速体验从理解需求到推荐反馈的完整链路。</p>
                </div>
                <div class="heading-stat"><strong>${state.publicMeals.length || "—"}</strong><span>条餐食</span></div>
            </div>
            <section class="section">
                <div class="card-title">
                    <div>
                        <h2>餐食列表</h2>
                        <p>公共数据只读展示，在推荐对话中切换至公共餐库即可使用。</p>
                    </div>
                    <a class="btn primary" href="#/diet/chat">开始推荐 <span>→</span></a>
                </div>
                <div id="publicMealList">${renderMealList(state.publicMeals, {})}</div>
            </section>
        `;
        ensurePublicMeals();
    }
    async function ensurePublicMeals(force) {
        if (!force && state.publicMeals.length) {
            return;
        }
        try {
            state.publicMeals = await DietApi.listPublicMeals();
            state.home.loaded = false;
            if (currentRoute() === "/diet/meals/public") {
                renderPublicMeals();
            }
        } catch (error) {
            showToast(error.message || "公共餐食加载失败", "error");
        }
    }
    function renderTraces() {
        const selected = state.traces.selected;
        app.innerHTML = `
            <div class="page-heading admin-heading">
                <div>
                    <span class="eyebrow"><i></i> 研发侧 · 链路排查与标注</span>
                    <h1>Trace 工作台</h1>
                    <p>定位每一轮请求在意图、槽位、澄清、检索和应答阶段的真实路径，并沉淀评估标准。</p>
                </div>
                <a class="btn secondary" href="#/admin/evaluations">前往批量评估 <span>→</span></a>
            </div>
            <section class="split">
                <div class="section trace-list-section">
                    <div class="card-title">
                        <div>
                            <h2>请求记录</h2>
                            <p>按时间范围或会话 ID 筛选。</p>
                        </div>
                    </div>
                    <form id="traceFilterForm" class="form-grid">
                        <div class="field">
                            <label>开始时间</label>
                            <input type="datetime-local" name="startAt" value="${escapeHtml(state.traces.filters.startAt)}" required>
                        </div>
                        <div class="field">
                            <label>结束时间</label>
                            <input type="datetime-local" name="endAt" value="${escapeHtml(state.traces.filters.endAt)}" required>
                        </div>
                        <div class="field">
                            <label>会话 ID（可选）</label>
                            <input name="sessionId" value="${escapeHtml(state.traces.filters.sessionId)}" placeholder="填写后按会话查询">
                        </div>
                        <div class="field">
                            <label>数量上限</label>
                            <input type="number" min="1" max="500" name="limit" value="${escapeHtml(state.traces.filters.limit)}">
                        </div>
                        <div class="field">
                            <label>标注状态</label>
                            <select name="onlyUnlabeled">
                                <option value="false" ${!state.traces.filters.onlyUnlabeled ? "selected" : ""}>全部</option>
                                <option value="true" ${state.traces.filters.onlyUnlabeled ? "selected" : ""}>仅未标注</option>
                            </select>
                        </div>
                        <div class="field">
                            <span>&nbsp;</span>
                            <button class="btn primary" type="submit">${state.traces.loading ? "查询中..." : "查询 Trace"}</button>
                        </div>
                    </form>
                    <div class="subtle-divider"></div>
                    ${renderTraceTable()}
                </div>
                <aside class="section trace-detail-section">
                    ${selected ? renderTraceDetail(selected) : `<div class="empty">选择一条 Trace 查看详情和标注表单。</div>`}
                </aside>
            </section>
        `;
    }
    function renderTraceTable() {
        if (!state.traces.rows.length) {
            return `<div class="empty">暂无 Trace 数据。可以先在聊天页发起几轮对话。</div>`;
        }
        return `
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Trace ID</th>
                            <th>会话</th>
                            <th>状态</th>
                            <th>事件</th>
                            <th>耗时</th>
                            <th>创建时间</th>
                            <th>标注</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        ${state.traces.rows.map((row) => `
                            <tr>
                                <td><code class="inline-code">${escapeHtml(String(row.traceId || "").slice(-10))}</code></td>
                                <td><span class="table-secondary">${escapeHtml(String(row.sessionId || "").slice(-10))}</span></td>
                                <td><span class="status-pill ${(row.status || "").toLowerCase()}"><i></i>${escapeHtml(row.status || "-")}</span></td>
                                <td>${escapeHtml(row.eventCount ?? "-")}</td>
                                <td>${row.durationMs ? `${escapeHtml(row.durationMs)} ms` : "-"}</td>
                                <td>${escapeHtml(row.createdAt || "-")}</td>
                                <td>${row.expectedIntent ? `<span class="badge">${escapeHtml(row.expectedIntent)}</span>` : "<span class=\"muted\">未标注</span>"}</td>
                                <td><button class="btn soft" data-action="select-trace" data-trace-id="${escapeHtml(row.traceId)}">查看</button></td>
                            </tr>
                        `).join("")}
                    </tbody>
                </table>
            </div>
        `;
    }
    function renderTraceDetail(trace) {
        const traceData = parseJson(trace.traceJson);
        const events = traceData && Array.isArray(traceData.events) ? traceData.events : [];
        return `
            <div class="card-title">
                <div>
                    <span class="side-label">请求详情</span>
                    <h3><code>${escapeHtml(String(trace.traceId || "").slice(-14))}</code></h3>
                </div>
                <span class="status-pill ${(trace.status || "").toLowerCase()}"><i></i>${escapeHtml(trace.status || "UNKNOWN")}</span>
            </div>
            <div class="grid">
                <div class="trace-metrics">
                    <div><span>事件数</span><strong>${escapeHtml(trace.eventCount ?? "-")}</strong></div>
                    <div><span>总耗时</span><strong>${escapeHtml(trace.durationMs ?? "-")} <small>ms</small></strong></div>
                    <div><span>标注状态</span><strong>${trace.expectedIntent || trace.expectedSlots || trace.expectedClarifyAction ? "已标注" : "待标注"}</strong></div>
                </div>
                <div class="trace-session">Session <code>${escapeHtml(trace.sessionId || "-")}</code></div>
                ${renderTraceTimeline(events)}
                <details>
                    <summary>查看原始 Trace JSON</summary>
                    <pre class="json-box">${escapeHtml(safeJson(trace.traceJson))}</pre>
                </details>
                <form id="traceLabelForm" class="form-grid">
                    <div class="form-section-title full"><span>人工标注</span><p>为离线评估补充标准答案</p></div>
                    <input type="hidden" name="traceId" value="${escapeHtml(trace.traceId)}">
                    <div class="field">
                        <label>预期意图</label>
                        <select name="expectedIntent">
                            <option value="">不标注</option>
                            ${INTENTS.map((intent) => `<option value="${intent}" ${trace.expectedIntent === intent ? "selected" : ""}>${intent}</option>`).join("")}
                        </select>
                    </div>
                    <div class="field">
                        <label>澄清动作</label>
                        <select name="expectedClarifyAction">
                            <option value="">不标注</option>
                            <option value="ASK" ${trace.expectedClarifyAction === "ASK" ? "selected" : ""}>ASK</option>
                            <option value="READY" ${trace.expectedClarifyAction === "READY" ? "selected" : ""}>READY</option>
                        </select>
                    </div>
                    <div class="field full">
                        <label>预期槽位 JSON</label>
                        <textarea name="expectedSlots" placeholder='{"mealTime":["晚餐"],"taste":["清淡"]}'>${escapeHtml(safeJson(trace.expectedSlots))}</textarea>
                    </div>
                    <div class="field full">
                        <label>备注</label>
                        <textarea name="labelNote" placeholder="标注说明">${escapeHtml(trace.labelNote || "")}</textarea>
                    </div>
                    <div class="field full">
                        <button class="btn primary" type="submit">保存标注</button>
                    </div>
                </form>
            </div>
        `;
    }
    function parseJson(value) {
        if (!value) {
            return null;
        }
        try {
            return typeof value === "string" ? JSON.parse(value) : value;
        } catch (error) {
            return null;
        }
    }
    function renderTraceTimeline(events) {
        if (!events.length) {
            return `<div class="empty compact-empty">暂无事件明细</div>`;
        }
        return `
            <div class="trace-timeline">
                <div class="timeline-heading"><strong>执行链路</strong><span>${events.length} 个事件</span></div>
                ${events.map((event) => `
                    <details class="timeline-event">
                        <summary>
                            <span class="event-index">${String(event.stepOrder || 0).padStart(2, "0")}</span>
                            <span class="event-name"><strong>${escapeHtml(event.eventType || "EVENT")}</strong><small>${escapeHtml(event.phase || "-")}${event.agentName ? ` · ${escapeHtml(event.agentName)}` : ""}</small></span>
                            <span class="event-latency">${event.latencyMs === null || event.latencyMs === undefined ? "" : `${escapeHtml(event.latencyMs)} ms`}</span>
                        </summary>
                        <pre class="json-box">${escapeHtml(safeJson({ input: parseJson(event.inputPayload) || event.inputPayload, output: parseJson(event.outputPayload) || event.outputPayload, error: event.errorMessage }))}</pre>
                    </details>
                `).join("")}
            </div>
        `;
    }
    async function searchTraces(form) {
        const formData = new FormData(form);
        state.traces.filters = {
            startAt: formData.get("startAt"),
            endAt: formData.get("endAt"),
            sessionId: formData.get("sessionId").trim(),
            onlyUnlabeled: formData.get("onlyUnlabeled") === "true",
            limit: Number(formData.get("limit") || 50)
        };
        state.traces.loading = true;
        renderTraces();
        try {
            if (state.traces.filters.sessionId) {
                state.traces.rows = await DietApi.listSessionTraces(state.traces.filters.sessionId, state.traces.filters.limit);
            } else {
                state.traces.rows = await DietApi.listTraces({
                    startAt: state.traces.filters.startAt,
                    endAt: state.traces.filters.endAt,
                    onlyUnlabeled: state.traces.filters.onlyUnlabeled,
                    limit: state.traces.filters.limit
                });
            }
            state.traces.selected = state.traces.rows[0] || null;
        } catch (error) {
            showToast(error.message || "Trace 查询失败", "error");
        } finally {
            state.traces.loading = false;
            renderTraces();
        }
    }
    async function selectTrace(traceId) {
        await guard(async () => {
            state.traces.selected = await DietApi.getTrace(traceId);
            renderTraces();
        });
    }
    async function saveTraceLabel(form) {
        const formData = new FormData(form);
        const traceId = formData.get("traceId");
        const slotsText = formData.get("expectedSlots").trim();
        let expectedSlots = null;
        if (slotsText) {
            try {
                expectedSlots = JSON.parse(slotsText);
            } catch (error) {
                showToast("预期槽位必须是合法 JSON", "error");
                return;
            }
        }
        const payload = {
            expectedIntent: formData.get("expectedIntent") || null,
            expectedSlots,
            expectedClarifyAction: formData.get("expectedClarifyAction") || null,
            labelNote: formData.get("labelNote").trim()
        };
        await guard(async () => {
            await DietApi.labelTrace(traceId, payload);
            state.traces.selected = await DietApi.getTrace(traceId);
            const index = state.traces.rows.findIndex((row) => row.traceId === traceId);
            if (index >= 0) {
                state.traces.rows[index] = state.traces.selected;
            }
            renderTraces();
        }, "Trace 标注已保存");
    }
    function renderEvaluations() {
        app.innerHTML = `
            <div class="page-heading admin-heading">
                <div>
                    <span class="eyebrow"><i></i> 研发侧 · 离线批量评估</span>
                    <h1>评估中心</h1>
                    <p>用规则指标、用户反馈和可选 LLM Judge 复盘推荐质量，让问题可定位、优化可验证。</p>
                </div>
                <a class="btn secondary" href="#/admin/traces">返回 Trace 标注</a>
            </div>
            <section class="section evaluation-config">
                <div class="card-title">
                    <div>
                        <span class="side-label">评估配置</span>
                        <h2>选择样本范围</h2>
                        <p>基于已落库 Trace 生成评估报告，上限为 500 条。</p>
                    </div>
                </div>
                <form id="evaluationForm" class="form-grid">
                    <div class="field">
                        <label>开始时间</label>
                        <input type="datetime-local" name="startAt" value="${escapeHtml(state.evaluation.form.startAt)}" required>
                    </div>
                    <div class="field">
                        <label>结束时间</label>
                        <input type="datetime-local" name="endAt" value="${escapeHtml(state.evaluation.form.endAt)}" required>
                    </div>
                    <div class="field">
                        <label>数量上限</label>
                        <input type="number" min="1" max="500" name="limit" value="${escapeHtml(state.evaluation.form.limit)}">
                    </div>
                    <div class="field">
                        <label>LLM Judge</label>
                        <select name="includeLlmJudge">
                            <option value="false" ${!state.evaluation.form.includeLlmJudge ? "selected" : ""}>关闭</option>
                            <option value="true" ${state.evaluation.form.includeLlmJudge ? "selected" : ""}>开启</option>
                        </select>
                    </div>
                    <div class="field full evaluation-action">
                        <button class="btn primary" type="submit" ${state.evaluation.loading ? "disabled" : ""}>${state.evaluation.loading ? "评估生成中…" : "生成评估报告"} <span>${state.evaluation.loading ? "" : "→"}</span></button>
                        <small>规则评估始终开启；LLM Judge 会额外产生模型调用。</small>
                    </div>
                </form>
            </section>
            <section class="section evaluation-report">
                <div class="report-title"><span class="side-label">评估结果</span><h2>质量概览</h2></div>
                ${renderEvaluationReport()}
            </section>
        `;
    }
    function renderEvaluationReport() {
        const report = state.evaluation.report;
        if (!report) {
            return `<div class="empty">暂无报告。选择时间范围后生成评估。</div>`;
        }
        return `
            <div class="grid three report-stats">
                ${statCard("Trace 总数", report.totalTraces, "本次纳入评估的请求数")}
                ${statCard("已标注", report.labeledTraces, "有人工标签的 Trace 数")}
                ${statCard("平均分", report.avgScore === null || report.avgScore === undefined ? "-" : Number(report.avgScore).toFixed(2), "综合评分")}
            </div>
            <div class="subtle-divider"></div>
            <div class="grid two">
                <div class="metric-panel">
                    <h3>指标均值</h3>
                    ${renderMetrics(report.metricAverages)}
                </div>
                <div class="metric-panel">
                    <h3>报告范围</h3>
                    <p class="muted">${escapeHtml(report.startAt)} 至 ${escapeHtml(report.endAt)}</p>
                </div>
            </div>
            <div class="subtle-divider"></div>
            ${renderEvaluationTable(report.traceResults || [])}
        `;
    }
    function renderMetrics(metrics) {
        const entries = Object.entries(metrics || {});
        if (!entries.length) {
            return `<div class="empty">暂无指标</div>`;
        }
        return `<div class="metric-list">${entries.map(([key, value]) => `<div><span>${escapeHtml(key)}</span><strong>${Number(value).toFixed(2)}</strong><i style="--value:${Math.min(100, Math.max(0, Number(value) * 20))}%"></i></div>`).join("")}</div>`;
    }
    function renderEvaluationTable(rows) {
        if (!rows.length) {
            return `<div class="empty">暂无 Trace 明细</div>`;
        }
        return `
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Trace ID</th>
                            <th>会话</th>
                            <th>综合分</th>
                            <th>规则分</th>
                            <th>LLM 分</th>
                            <th>反馈分</th>
                            <th>指标 / 明细</th>
                        </tr>
                    </thead>
                    <tbody>
                        ${rows.map((row) => `
                            <tr>
                                <td>${escapeHtml(row.traceId)}</td>
                                <td>${escapeHtml(row.sessionId)}</td>
                                <td>${formatScore(row.score)}</td>
                                <td>${formatScore(row.ruleScore)}</td>
                                <td>${formatScore(row.llmJudgeScore)}</td>
                                <td>${formatScore(row.userFeedbackScore)}</td>
                                <td>
                                    <details>
                                        <summary>查看 JSON</summary>
                                        <pre class="json-box">${escapeHtml(JSON.stringify({ metrics: row.metrics, detail: row.detail }, null, 2))}</pre>
                                    </details>
                                </td>
                            </tr>
                        `).join("")}
                    </tbody>
                </table>
            </div>
        `;
    }
    function formatScore(value) {
        return value === null || value === undefined ? "-" : Number(value).toFixed(2);
    }
    async function runEvaluation(form) {
        const formData = new FormData(form);
        state.evaluation.form = {
            startAt: formData.get("startAt"),
            endAt: formData.get("endAt"),
            limit: Number(formData.get("limit") || 50),
            includeLlmJudge: formData.get("includeLlmJudge") === "true"
        };
        state.evaluation.loading = true;
        renderEvaluations();
        try {
            state.evaluation.report = await DietApi.evaluate(state.evaluation.form);
        } catch (error) {
            showToast(error.message || "评估失败", "error");
        } finally {
            state.evaluation.loading = false;
            renderEvaluations();
        }
    }
    async function saveFeedback(button) {
        await guard(async () => {
            await DietApi.saveFeedback({
                sessionId: button.dataset.sessionId || state.chat.sessionId,
                itemId: Number(button.dataset.itemId),
                action: button.dataset.actionValue,
                rating: button.dataset.actionValue === "DISLIKE" ? 2 : 5,
                reason: ""
            });
        }, "反馈已记录");
    }
    function handleClick(event) {
        const target = event.target.closest("[data-action]");
        if (!target) {
            return;
        }
        const action = target.dataset.action;
        if (action === "set-source") {
            state.chat.sourceMode = target.dataset.source;
            resetChat();
        } else if (action === "new-session") {
            resetChat();
        } else if (action === "quick-message") {
            const input = document.querySelector("#chatForm textarea[name=message]");
            if (input) {
                input.value = target.dataset.message;
                input.focus();
            }
        } else if (action === "feedback") {
            saveFeedback(target);
        } else if (action === "new-meal") {
            state.editingMeal = emptyMeal();
            renderPersonalMeals();
        } else if (action === "edit-meal") {
            editMeal(target.dataset.id);
        } else if (action === "delete-meal") {
            deleteMeal(target.dataset.id);
        } else if (action === "cancel-edit") {
            state.editingMeal = null;
            renderPersonalMeals();
        } else if (action === "select-trace") {
            selectTrace(target.dataset.traceId);
        } else if (action === "open-trace") {
            state.traces.filters.sessionId = "";
            navigate("/admin/traces");
            selectTrace(target.dataset.traceId);
        }
    }
    function handleSubmit(event) {
        const form = event.target;
        if (form.id === "chatForm") {
            event.preventDefault();
            submitChat(form);
        } else if (form.id === "mealForm") {
            event.preventDefault();
            if (!form.checkValidity()) {
                form.reportValidity();
                return;
            }
            saveMeal(form);
        } else if (form.id === "traceFilterForm") {
            event.preventDefault();
            searchTraces(form);
        } else if (form.id === "traceLabelForm") {
            event.preventDefault();
            saveTraceLabel(form);
        } else if (form.id === "evaluationForm") {
            event.preventDefault();
            runEvaluation(form);
        }
    }
    function initUserField() {
        userIdInput.value = DietApi.setUserId(DietApi.getUserId());
        userIdInput.addEventListener("change", () => {
            DietApi.setUserId(userIdInput.value);
            state.home.loaded = false;
            state.personalMeals = [];
            state.publicMeals = [];
            state.traces.rows = [];
            state.traces.selected = null;
            resetChat();
            showToast("用户 ID 已切换");
            render();
        });
    }
    window.addEventListener("hashchange", render);
    app.addEventListener("click", handleClick);
    app.addEventListener("submit", handleSubmit);
    initUserField();
    if (!location.hash) {
        navigate("/diet");
    } else {
        render();
    }
})();
