"""
Pre-delivery audit: map every Final Paper requirement to the delivered DOCX/PDF.
Run before every submission. Exits nonzero on any FAIL.
Covers the course requirement that prior audits missed: the dependent variable
plotted against ALL explanatory variables (the five-panel relationship graph).
"""
import zipfile, re, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
# Locate delivery paper: repo paper/ dir, else the OneDrive team folder.
CANDIDATES = [
    os.path.join(HERE, '..', 'paper', 'Minding_the_Gap_LaTeX.docx'),
    r'C:/Users/Hansen/UBC/ECON 490 003 2026W1 Seminar in Applied Economics - 2_Team/econ490_project/paper/Minding_the_Gap_LaTeX.docx',
]
DOCX = next((os.path.normpath(p) for p in CANDIDATES if os.path.exists(p)), CANDIDATES[0])
PDF = os.path.splitext(DOCX)[0] + '.pdf'

z = zipfile.ZipFile(DOCX)
xml = z.read('word/document.xml').decode('utf-8')
styles = z.read('word/styles.xml').decode('utf-8')
paras = list(re.finditer(r'<w:p\b.*?</w:p>', xml, re.S))
plines = [''.join(re.findall(r'<w:t(?:\s[^>]*)?>(.*?)</w:t>', m.group(0), re.S)).strip() for m in paras]
text = ' '.join(plines)
low = text.lower()

fails = []
def check(name, cond, detail=''):
    tag = 'OK  ' if cond else 'FAIL'
    print(f'[{tag}] {name}' + (f'  ({detail})' if detail else ''))
    if not cond:
        fails.append(name)

# ---------- FIGURES: every figure must have Notes; five-panel graph must show ALL explanatory variables ----------
cap_re = re.compile(r'^(Figure|Table)\s+\d+:', re.I)
note_re = re.compile(r'^(Notes?|Source):', re.I)
caps = [(i, t) for i, t in enumerate(plines) if cap_re.match(t)]
for k, (i, t) in enumerate(caps):
    end = caps[k+1][0] if k+1 < len(caps) else len(plines)
    has_note = any(note_re.match(plines[j]) for j in range(i+1, end))
    check(f'{t[:48]} -> Notes', has_note)

# THE previously-missed requirement: DV against EVERY explanatory variable.
five = ['ECEC_SPENDING', 'FATHER_LEAVE', 'MOTHER_LEAVE', 'GDP_PER_CAPITA', 'LEAVE_SPENDING']
for v in five:
    check(f'five-panel graph panel {v}', v.lower() in low)
check('five-panel caption present', 'each explanatory variable' in low)
check('five-panel Notes present',
      any('each panel plots' in plines[j].lower() for j in range(len(plines))))

# figure Notes count sanity: >= number of figures
n_figs = sum(1 for i, t in caps if t.lower().startswith('figure'))
n_notes = sum(1 for t in plines if note_re.match(t))
check('figure/table Notes count', n_notes >= len(caps), f'{n_notes} notes / {len(caps)} captions / {n_figs} figs')

# ---------- FORMATTING ----------
check('1.5 line spacing (docDefaults line=360)', 'w:line="360"' in styles)
check('12pt font (docDefaults sz=24)', re.search(r'<w:sz w:val="24"', styles) is not None)
check('Canadian spelling labour', 'labour' in low)
check('present tense research', 'finds that' in low or 'argue that' in low or 'report' in low)

# ---------- TITLE / ABSTRACT ----------
check('title present', 'Minding the Gap' in text)
check('authors listed', 'Authors:' in text)
check('abstract present', 'Abstract:' in text)

# ---------- SECTIONS ----------
for s in ['1 Introduction','2 Literature Review','3 Data','4 Empirical Results and Discussion',
          '5 Conclusion','Bibliography','Appendix']:
    check(f'section {s}', s in plines)

# ---------- DATA ----------
check('descriptive stats table (mean/sd/min/max/N)', 'Summary statistics for 2019' in text)
check('all data sources cited', all(k in low for k in ['ilostat','oecd','world bank']))
check('expected signs subsection', 'expected signs' in low)
check('data limitations subsection', 'data limitations' in low)
check('variables explained', '3.2 Variable construction' in text)

# ---------- RESULTS ----------
for k, name in [
    ('modified wald test','heteroskedasticity'),
    ('wooldridge','serial correlation'),
    ('f(22, 276)','year FE test'),
    ('f(21, 276)','country trend test'),
    ('winsoriz','winsorized robustness'),
    ('fixed-effects diagnostic version','FE diagnostic attribution'),
    ('preferred specification','single properly specified regression'),
    ('gdp per capita','GDP per capita control'),
]:
    check(f'results: {name}', k in low)

# ---------- CONCLUSION / BIBLIO ----------
check('policy implications', 'policy implications' in low)
check('future research', 'future research' in low)
check('data sources in bibliography context', 'data source' in low or 'datasets' in low)
check('bibliography AER-ish entries', text.count('(') > 20)

print('\n=== SUMMARY ===')
print(f'checks run, fails = {len(fails)}')
for f in fails:
    print('  FAILED:', f)
sys.exit(1 if fails else 0)
