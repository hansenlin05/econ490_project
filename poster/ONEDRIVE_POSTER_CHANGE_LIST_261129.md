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
