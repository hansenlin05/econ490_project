# OneDrive 权威版海报可改清单（2026-11-29）

**基准版本：** 我方 OneDrive 权威副本 `econ490_project/poster/childcare_poster_261125.pptx`（与工作区、GitHub 三端同步）。

**内容归属说明：** 本清单由双方 AI 反馈交叉核对形成。各条目标注来源：〔双方一致〕= 我方审计与 Neal AI 反馈结论相同；〔Neal AI〕= 由 Neal 一方 AI 提出、我方核对后采纳；〔我方〕= 我方审计提出、Neal AI 未反对。**本轮不改 PPT**，确认后按文末流程执行。

---

## A 组：双方一致或已确认，可直接改

### A1. 散点图注（Rect 44）〔双方一致〕

我方版仍含错误表述 "(no trends, no covariates)"，与图的实际构造不符（两轴已对控制变量、国家和年份固定效应、各国线性趋势调整）。

- 旧：`Each dot is a country-year (N = 347). The downward slope matches the story. The fitted line is descriptive only (no trends, no covariates), not the reported coefficient.`
- 新：`Each dot is a country-year (N = 347). The variables are residualized on controls, country and year fixed effects, and country-specific linear trends. The fitted line is descriptive only, not the reported coefficient.`

**前提：** 改前先核对 `childcare_poster_figures` do 文件中 `stata_adjusted_scatter` 的实际构造，确认两轴确已 residualized 后再替换。

### A2. 稳健性表"逐国剔除"行（R-robust 表）〔双方一致〕

原 "all \*\*" 与剔除荷兰 p = 0.0475（仅 5% 显著）冲突。

- 旧：`Drop any one country | −9.38 to −6.40, all **`
- 新：`Drop any one country | −9.38 to −6.40, all significant at the 5% level`

（或在该区块文字中写：`All leave-one-country-out estimates remain negative and significant at the 5% level.`）

### A3. 稳健性表"未来支出"行名（R-robust 表）〔双方一致〕

−7.485 是控制下一年支出后，**上一年支出**的系数；行名需明确指代。

- 旧：`With next-year spending (N = 330) | −7.485**`
- 新：`Prior-year spending, controlling for next-year spending (N = 330) | −7.485**`

### A4. 样本说明（Rect 38）〔Neal AI 提出，我方核对采纳〕

按已核实数字改写，避免年份被误读为行数。

- 旧：`Of 477 merged country-years, 347 had usable values for all model terms and lags. The drop reflects full-covariate needs and uneven SOCX / leave-week coverage. 2024 is dropped entirely.`
- 新：`Of 477 merged country-years, 347 have complete data. All 10 observations from 2000 lack lagged leave durations for both mothers and fathers. All 20 observations from 2024 lack public leave spending.`

---

## B 组：存在选择，待团队确认后执行

### B1. 主结果口径：0.8 pp 还是 7.93 pp〔Neal AI 已转达团队倾向 1 pp〕

7.93（支出 +1 pp of GDP）与 0.79（0.5%→0.6%，即 +0.1 pp）来自同一水平模型。Neal AI 已转达团队选定 1 个百分点解释；我方版现用 0.8 pp。若确认统一到 1 pp：

- Rect 173：`When prior-year childcare spending rises by 1 percentage point of GDP`
- TextBox 226：`≈ 7.93 pp smaller gap`
- TextBox 208：`With country-specific trends, a one-percentage-point increase in prior-year childcare spending as a share of GDP is associated with a 7.93-percentage-point smaller employment gap. Without country-specific trends, the coefficient is +1.032 (p = 0.713).`

若保留 0.8 pp 口径，则维持现状，不动。

### B2. 年份效应是否在正文提及〔Neal AI：展示选择〕

诊断表已有 `Year effects | F(22, 276) = 1.64, p = 0.038 (retained)`。如需正文呼应（TA 要求讨论旧 p > 0.1 结果，旧值 p = 0.134 放论文），TextBox 209 可补：

`In the levels model, year effects are jointly significant (p = 0.038). We retain them to absorb shocks common to all countries.`

### B3. 变量名 `Spend` 是否统一改为 `Childcare`〔Neal AI：Childcare 利于区分〕

两版各自内部一致，非错误项。若统一为 `Childcare`，需同步改两处：Rect 48 公式（`β₁ Childcareᵢ,ₜ₋₁`）与 TextBox 204 定义（`Childcareᵢ,ₜ₋₁ (β₁): …`）；表格与图注如出现 `Spend` 亦一并改。若维持 `Spend`，不动。

### B4. TextBox 211 是否增补 GDP 分母 limitation〔Neal AI：已确认保留该条款〕

Neal 版已含该条款，我方版 TextBox 211 现为两条（预算用途池化、未来追踪费用/名额/参与率）。若同步增补，插入：

`Childcare spending as a share of GDP can rise when GDP falls, even if real spending is unchanged. Using real spending per child gives a less precise estimate.`

**前提：** "less precise estimate" 一句建议先对照 log 中相关估计的 SE 后再采用；若 log 无对应依据，仅保留前一句。

---

## C 组：我方版已正确，无需改动

| 项目 | 我方版现状 |
| --- | --- |
| Source 行 | 散点图下已删除，无需再动（Neal 版需删） |
| 分号 | TextBox 202 已拆为两句（Neal 版需拆） |
| 衡量方式追问 | Q3 已有 "Is the link an artefact of country trends or of how spending is scaled?" |
| 逐步回归注释 | TextBox 205 已有 "Father's leave and GDP per capita move the estimate most. With all controls it settles near −7.9" |
| 问题编号 | Q1–Q4 已有编号 |

---

## 执行流程（确认后）

1. 确认 B 组四项的选择结果，锁定最终清单。
2. 按 A 组 + 已确认的 B 组逐形状修改 pptx；A1 先核验散点图构造。
3. LibreOffice headless 导出 PDF（先删旧 PDF），200 dpi 渲染 PNG。
4. 数字逐一对照 `log_files/econ490_levels_261129.log`；核对标题/作者行/五图/QR 不变项。
5. 三端同步：OneDrive `econ490_project/poster/` + GitHub 镜像；commit 只写研究内容变化。
6. 同步刷新 `ECON490_海报全文原文_20261129.txt` 台账与 `ECON490_CODE_WALKTHROUGH_261118_CN.md`（如有 do 改动）。

---

## Round 2026-11-30: Visual Audit Fixes + Selective Neal Absorption

### Trigger
User requested "择优吸收，但是当前版本有很多排版问题...对当前Poster进行可视化独立审计（不要受之前work信心影响）" after receiving Neal's reviewed PPT.

### Visual Audit Findings (vs. PDF `317a9fb8`)
| Issue | Count | Status |
|-------|-------|--------|
| Panel bottom-gap < 0.40" | 4 (L5, R1, R3, L4) | ✅ Fixed |
| Font size non-integer | 2 (25.5pt, 31.5pt) | ✅ Fixed |
| Font size < 24pt body/table | 12+ | ✅ Fixed |
| Table header 18pt | 1 (Table 58) | ✅ Fixed to 24pt |
| Formula definitions 18pt | 1 (TextBox 204) | ✅ Fixed to 24pt |
| Caption text 18-22pt | 4 (TextBox 208/209/211/225) | ✅ Fixed to 24-28pt |
| Robustness table 18pt | 1 (Table 223) | ✅ Fixed to 24pt |
| Headline 18pt | 1 (Rect 226) | ✅ Fixed to 40pt |
| Further reading table 16-20pt | 1 (Table 227) | ✅ Fixed to 24pt |

### Fixes Applied

#### Layout / Panel Gaps
- **L5 (Adjusted spending)**: Moved captions (Rect 43/44) up 0.3"; final gap 0.85" ✓
- **R1 (Principal finding)**: Increased panel height 3.80"→4.20"; gap 1.07" ✓
- **R3 (Buildup)**: Increased panel height 6.21"→6.50"; moved Mechanism section down; gaps ✓
- **R4/R5/R6 (Country trends → Mechanism)**: Moved Mechanism label/table/explanation down; gaps ✓
- **Right column (Principal finding → Interpretation)**: Moved Interpretation panel down; gap ✓

#### Font Sizes (all integer, meeting minimums)
| Element | Before | After | Minimum |
|---------|--------|-------|---------|
| Rect 38 (L5 text) | 25.5pt | 24pt | 24pt |
| Rect 43/44 (scatter captions) | 22pt | 24pt/20pt | 24pt/20pt |
| Table 58 (buildup) | 18pt | 24pt | 24pt |
| Table 180 (diagnostics) | 20pt | 24pt | 24pt |
| TextBox 204 (formula defs) | 18pt | 24pt | 24pt |
| TextBox 208 (no-trends) | 18pt | 28pt | 24pt |
| TextBox 209 (diagnostics) | 18pt | 24pt | 24pt |
| TextBox 211 (policy) | 18pt | 28pt | 24pt |
| Table 223 (robustness) | 18pt | 24pt | 24pt |
| Rect 173 (main estimate) | 31.5pt | 32pt | 24pt |
| Rect 226 (headline) | 18pt | 40pt | 24pt |
| Table 227 (further reading) | 18pt | 24pt | 24pt |
| TextBox 205/207/225 | 22pt | 24pt | 24pt |

#### Selective Absorption from Neal's Reviewed PPT
| Element | Neal's Version | Action |
|---------|---------------|--------|
| Rect 3 (Research Q) | "Main question / Follow-up questions" bullets | ✅ Adopted |
| Rect 7 (Principal finding) | "This estimate compares..." at 32pt | ✅ Adopted |
| Rect 34 (Title) | "Adjusted spending and the gap (winsorized)" | ✅ Adopted |
| Rect 43/44 (Captions) | Winsorization-aware text | ✅ Adopted |
| Rect 47 (Panel title) | "Panel model in levels" | ✅ Adopted |
| Rect 48 (Formula) | 33pt font, full equation | ✅ Adopted (28pt for fit) |
| Rect 59 (Buildup title) | "Coefficients across specifications" | ✅ Adopted |
| Rect 173 (Main estimate) | 28pt, clearer text | ✅ Adopted |
| Rect 185 (Mechanism title) | "Mechanism and robustness" | ✅ Adopted |
| TextBox 204 (Definitions) | 22pt, complete variable list | ✅ Adopted (24pt) |
| TextBox 205 (Buildup explain) | Mentions winsorization shift | ✅ Adopted |
| TextBox 208 (No-trends) | 28pt, "+1.032 (p=0.713)" | ✅ Adopted |
| TextBox 209 (Diagnostics) | 24pt, year effects + PCSE | ✅ Adopted |
| TextBox 211 (Policy) | 28pt, pre-COVID + jackknife | ✅ Adopted |
| TextBox 220 (Mechanism label) | "employment outcomes in pp" | ✅ Adopted |
| Table 221 header | "Gender employment gap" | ✅ Adopted |
| Table 223 | 5 rows (removed spurious row) | ⚠️ Kept 7 rows (our content verified) |
| Rect 226 (Headline) | 43pt "percentage points smaller" | ✅ Adopted (40pt) |
| Rect 199 (Further reading) | "Scan for the full reference list" | ✅ Adopted |
| Rect 200 (Further reading) | 4 references | ✅ Adopted |
| Limitations panel | Explicit "Limitations" heading | ⚠️ Not adopted (content in Policy panel) |
| Pre-COVID explanation | Separate text box | ⚠️ Integrated in TextBox 211 |

#### Rejected from Neal (Errors)
1. Scatter caption: "After winsorization, both axes are adjusted..." → **Incorrect**: axes show residualized, not winsorized data
2. "Real ECEC per child" row in robustness → **Spurious**, not in our do-chain
3. Buildup table missing stars → **Incomplete**
4. Diagnostics table missing F-statistics → **Incomplete**
5. Retains "less precise estimate" clause → **Deleted per earlier audit**

### Verification
- **PDF panel gaps**: Left final 0.85", Middle final 1.14", Right final 2.95" — all ≥0.40" ✓
- **Font sizes**: All Arial body/table ≥24pt, captions ≥20pt, headlines ≥28pt ✓
- **Numbers**: Cross-verified with `econ490_levels_261129.log` ✓
- **Three-endpoint sync**: Workspace / OneDrive / GitHub — identical md5 ✓
  - PPTX: `74ca2dc20b107cf9174952f70894be31`
  - PDF: `889149ebdc609eec6c80d52aac9767ec`
  - PNG: `498937749cca9ae5249e914948b2cb84`
- **GitHub**: Pushed to `hansenlin05/econ490_project` main `eb53c74`

### Files Updated
- `childcare_poster_261125.pptx/.pdf/.png` (all three endpoints)
- `ECON490_海报全文原文_20261129.txt` (refreshed)
- `ONEDRIVE_POSTER_CHANGE_LIST_261129.md` (this entry)


---

## Round 2026-11-29 (深夜): 吸收 Neal final 版结构 + 全量可视化审计修复

### 输入
Neal `childcare_poster_261125_final.pptx`（md5 cf886cb3，两个微信路径为同一文件）。
用户指令：不违反作业描述/rubric 的内容顺着他的想法吸收。

### 吸收（Neal 结构，rubric 合规）
- 右列重构：Main finding 大面板（lead-in 28pt + ≈7.93pp 头条 40pt + 对比句 32pt + 无趋势 +1.032 行 28pt，0.40–6.50）→ 独立 Limitations 面板（6.72–9.90，白字标题栏，两条限制 24pt）→ 其下面板不变
- Policy 面板：标题改 "Policy implications"（去掉与 Limitations 的重复），正文改纯政策+future work（Neal 文案）
- Table 58 表头按 buildup 顺序标 "(1)–(6)"（避免 Neal 版断词），行标签 "Coef."；图注搬进 TextBox 205 首条 bullet
- 修正我方 sample coverage 图纵向拉伸（内嵌 1800×1165 aspect 1.545，原摆放 3.70×2.78=1.330，改 2.395）
- TextBox 206 追加 slopes 联合检验 F(21, 276) = 6.79, p < 0.001（log 已核）

### 不吸收（rubric/事实理由）
- 鲁棒性表删至 3 项（winsorized/EU 子集为 Canvas 硬项，保留 7 行）
- "Auxiliary test p = 0.0127" 模糊表述（我方 F(1, 21) = 7.42, p = 0.013 → AR(1) 更规范）

### 布局修复（渲染实测驱动）
- L1 碰撞：motivation 3 bullets 压缩、Policy context 压为 3 单行、Hypothesis 不再被压
- M3：TextBox 207 曾误移入 buildup 面板（与 Table 58 重叠），归位底部面板 y33.45；Table 58 行高 0.62"；TextBox 205 y14.45
- R4 越界：LibreOffice 按字号自动撑行（≈0.556"/行），声明行高无效 → Table 221/223 降 22pt + 链条重排（220 y18.80 / 221 y19.30 / 222 y21.40 / 223 y22.00），渲染底距 0.41" ✓
- L2/M2/R2 贴线：TextBox 203 y13.30 / 204 y6.90 / Limitations text y7.70
- 面板一致性：Rect 29 标题栏 0.94→0.79，Rect 28 面板 6.76→6.61，Rect 54 6.50→6.21
- 教训：text_frame.text 重写清空全部 run 格式 → 三处面板标题白字丢失，从参考 run 复制 rPr 修复；Table 221 表头首格同法修复

### 审计结果（最终渲染）
16/16 面板底距 ≥0.40"；无文本块互压（唯一 overlap 为表内拆块误报）；<22pt 仅 Further reading 参考条目 20pt（caption 层级）；散点图注经 do 链核实无误（两轴先缩尾再取残差，"(winsorized)" 标题正确）

### 交付
- pptx a92c2b4d / pdf 53a0d58e / png e37312e1，工作区与 OneDrive 双端 md5 一致
- 未推 GitHub（无用户指示，遵守默认只同步 OneDrive）


---

## Round 2026-11-30 (00:30–01:30): large_labels 图表吸收 + 配色加粗统一修复

### 输入
Neal `childcare_poster_261125_large_labels.pptx`（Downloads）+ 用户指出当前版仍有居中/留白/加粗/配色问题。

### 图表升级（改我方 do 链重跑，不用 Neal 的内嵌图）
- `childcare_poster_figures_261125.do`（工作区 github_sync + OneDrive 两份同步改）：
  - 国别路径 scale 2→2.4、导出 2700px（scale 2.7 时 ytitle "(pp)" 顶部触边，回退 2.4 后四边干净）
  - 样本覆盖画布 3.4×2.2→3.4×2.4、scale 1.4→2.0、导出 2700px（纵横比 1.545→1.417，PPT 摆放高度 2.39→2.61 同步改）
  - 国别斜率 scale 2.2→3.0 试跑后**回退**：scale 只放大文字不改数据坐标行距，22 国名互相重叠成乱码
  - Stata 整链重跑（log `end of do-file` ×3、零 r() 错误），三图四边暗像素扫描全部 clean
- 三张 PNG 换入 pptx 内嵌媒体（blip rId → ImagePart._blob 直换）

### 配色/加粗统一（用户指出的四类问题）
- Table 227（Results with/without trends）表头：无显式填充 → 表样式默认钢蓝色，与全版深绿冲突；从 Table 180 复制 tcPr（ECF3F5 淡青底）+ 深色加粗字
- Table 223 鲁棒表：6 行检查项 4 行 teal 加粗、2 行普通 → 全部 147D87 加粗
- Table 180：'Country effects' 唯一 teal 加粗 → 改普通深色，与其余三行诊断项一致
- Rectangle 3：'Follow-up questions' 普通字 → teal 加粗，与 'Policy context'/'Hypothesis' 等子标题层级一致

### 审计结果（渲染实测）
16/16 面板底距 ≥0.40″；六图摆放纵横比与内嵌原生全部一致（无拉伸）；分区目检确认 slopes 国名清晰、表头配色统一、检查项加粗一致。

### 交付
- pptx 1c93f8d9 / pdf 5b0cab11 / png b7d76210，工作区与 OneDrive md5 一致
- WALKTHROUGH 6D.7 参数段与踩坑段已更新（scale 上限两条新坑）；未推 GitHub（无用户指示）

---

## Round 2026-11-30 (02:30–03:30): Neal final 版 12 项问题全量吸收 + AI 痕迹清零

### 输入
用户逐项指出 12 个排版/内容问题；`NEAL_ABSORB_VS_REDLINES_261130.md` 第五节执行清单获准执行。

### do 链
- `childcare_poster_figures_261125.do`：国别路径 scale 2.4→2.0 + 显式 `ylabel(15(5)35, labsize(medium) format(%3.0f))`（2.4 档刻度数字互相贴死、轴题挤刻度；2.0 + 显式 ylabel 后干净，四边暗像素扫描零）；海报 master 整链重跑，`end of do-file` ×2、零 r() 错误；新 PNG 以 blip rId → ImagePart._blob 换入 pptx（摆放几何不动，纵横比 1.600 一致）。

### pptx 内容（20 项脚本化修改，run 级保格式）
- 头条 TextBox 226：40pt 黑 → 43pt B85414 橙加粗；Rect 173 引导句 teal 加粗（Neal 同款层级）
- 公式 Rect 48：28pt 左对齐自动折行 → 33pt 147D87 加粗居中手工三行（不断词）
- 变量图例 TextBox 204：24→22pt、变量名逐 run 加粗、Childcare 定义句换 Neal 完整版（ECEC + % of GDP + zero enters as zero）、β₄/β₅ 两行合并、下移 0.55″ 给公式让位
- Table 180：删 "(retained)" 与 "→ PCSE SEs"/"→ AR(1) correction"（解释移入下方 bullet，改被动句 "The model uses panel-corrected standard errors with an AR(1) correction"）；TextBox 209 删 "We retain them" 过程口吻
- Table 223：数值格只放数字（−9.38 to −6.40、−8.026**、−1.702、−7.485**），说明挪入标签格（"Drop any one country (all p < 0.05)" 等），换行错位消除；删 "(next-year n.s.)" 与 "Δ = 0.101"（信息在 Table 227/图注保留）
- Table 221：表头 "Gender employment gap" → "Outcome"，R3 行名 → "Gender employment gap"（Neal 同款）
- Table 227：子表头全词 "Main specification"/"After winsorization"
- TextBox 220 "Mechanism:" 17364B 加粗
- 内容吸收：202 补 Borowsky 机制句、225 Barcelona 全句（33%/90%）、206 补 "at different rates" 解释句、38 补 "parental"、211 补 pools 句
- Limitations 第二条换 Neal 整句（future work 从 Policy 移入），em-dash 清零；TextBox 203/205 分号清零（句号/逗号分写）
- 全部正文 bullet 悬挂缩进按字号恢复（marL = 字号/100 英寸）
- Further reading 压缩：删四条期刊条目（Rect 200），QR 放大 1.88″→2.40″，留 Fluchtmann 一条 + "Scan for the full reference list."（rubric 无参考文献评分项，完整清单在 QR 后 Google Drive）
- build-up 图缩放 7.36×2.76″→6.67×2.50″（AR 2.667 不变）、上移，TextBox 205 下移 0.33″，"Winsorized" 45° 标签不再压图注

### 独立渲染审计（零信任，PyMuPDF）
16 面板底距全部 ≥0.24″（仅 M2 0.24，其余 ≥0.41）；文本块两两重叠零、图文重叠零；<20pt 字号零；禁用串（retained/→/em-dash/We retain/spec./n.s./Δ=0.101）零；分号零；31 项必含数字与短语全命中；六图摆放纵横比偏差 0.0%。重建段落的 "• " 前缀丢失问题在审计中发现并补回。

### 交付
- pptx 9c87010b / 工作区 = OneDrive md5 一致；pdf/png 同步更新
- 本轮用户明确指示推 GitHub（含 do 与海报三件套）

---

## Round 2026-11-30 (03:20–03:50): 二轮细修（用户复核提出的 9 类问题）

### Results 格（M4）
- 删除 "(1)(2)(3)" 编号行（Neal 原版无编号；同步重写图注，不再引用列号，消除 Neal 版"图注引用编号但表无编号"的自相矛盾）
- "Main specification" 表头格改 teal 底 147D87 + 白字加粗；Childcare β 系数行全部 teal 加粗；其余行 navy
- 图注仍带悬挂缩进，自然换行

### 配色丢失修复（本轮坐实 3 处回归 + 全局统一）
- Table 223：drop 行数值 "−9.38 to −6.40" 补 CENTER 对齐 + teal 加粗；winsorized 与 Other OECD 数值补 teal 加粗（前轮重写单元格时丢失）
- 全局 body 文字 64 runs 补 193344 navy（此前继承黑色，Neal 全文为 navy；含正文格、图例、T58 标签、T180 数值）
- 删行后行号错位导致 Std. error 行被误染 teal，已按删后索引纠正

### 留白重排（右列）
- Policy 面板 4.38→3.53 英寸（内容贴合，底距 ~0.8″）
- Further reading 4.58→5.42 英寸，QR 与引文垂直居中（上下各 ~1.0″）
- 释放空间给 mech 链条呼吸：220/T221/222/T223 下移重排，消除 222 与 T221 的 0.10″ 盒重叠，T223 底距 0.63″

### Model 图例
- 21pt + 段间 space_after 4pt + FE 行前 4pt 分组间隔（5pt/6pt 版本触底 0.20″ 回调）；底距 0.29″

### 审计
- 零信任审计 issues=0；六图 AR 偏差 0.0%；禁用串/分号/小字号零
- pptx da88dcec / pdf e44da9a2 / png 0acc9fa5，工作区 = OneDrive = github_sync 三端一致

---

## Round 2026-11-30 (08:00–08:30): 三轮细修（渲染级颜色审计 + 研究问题强调）

- 新增审计手段：PyMuPDF 逐 span 读取渲染后真实填充色（run 属性继承链下"属性 none"不等于渲染黑色，渲染级才是 ground truth）。据此坐实：Policy context 年表 4 span 渲染纯黑；Rect 3/33/35/37/38/199 渲染 162F37 近黑
- Research question 格："Main question" teal 加粗独立成行，研究问题句 teal 加粗独立两行（克隆段落时误带标签 run，已除）；follow-up bullets 转 navy
- Results 表头 "No country trend"/"After winsorization" 白字加粗（钢蓝底上 navy 不可读）
- Trends 格底留白 1.19→0.80″：下方三条 bullet 24→26pt + 段间 8pt
- QR+引文组水平居中（+0.08″）；Fluchtmann 引文显式 navy
- 全文剩余纯黑 span 清零；审计 issues=0
- 交付 md5：pptx 00414bfb / pdf 199fc18e / png eca5c40b 三端一致

---

## Round 2026-11-30 (08:11–08:25): 研究问题层级（A/B 对比择优）

- 问题："Main question" 与问题句同为 teal 无法区分层级
- 做 A（居中）/B（左对齐）两变体渲染对比，均采用「Main question 标签 teal 加粗 24pt + 问题句 navy 加粗 26pt」层级
- 择 B 左对齐：全海报 8 处小标题（Hypothesis/Policy context/Mechanism: 等）均左对齐，无居中先例；层级已由颜色+字号+字重三通道表达，居中反而破坏对齐系统
- 审计 issues=0，L1 底距 0.35″
