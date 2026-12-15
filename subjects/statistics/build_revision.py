"""Rebuild the original revision PDF and static subject page from study.json.

Requires Python 3.10+ and ReportLab. Font paths may be passed for other systems.
The normal site build uses the committed outputs and needs only Node.js.
"""
import argparse
import json
import re
from html import escape
from pathlib import Path

from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle, getSampleStyleSheet
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import PageBreak, Paragraph, SimpleDocTemplate, Spacer

ROOT = Path(__file__).resolve().parent
DATA = json.loads((ROOT / 'study.json').read_text())
PDF_NAME = 'Statistics_Revision_Guide.pdf'
PDF_URL = f'/subjects/statistics/pdf/{PDF_NAME}'


def rich(text):
    return re.sub(r'\*\*([^*]+)\*\*', r'<strong>\1</strong>', escape(text))


def build_pdf(font, bold_font):
    pdfmetrics.registerFont(TTFont('Revision', font))
    pdfmetrics.registerFont(TTFont('RevisionBold', bold_font))
    pdfmetrics.registerFontFamily('Revision', normal='Revision', bold='RevisionBold')
    # Superscript y and the integral fraction slash are not in every Unicode font.
    replacements = {'∫₀ʸ⁄²': 'integral from 0 to y/2', '∫₀¹': 'integral from 0 to 1', '∫₀²': 'integral from 0 to 2',
                    'ᵢ': '_i', 'ᵧ': '_y', 'ₓ': '_x', 'ₚ': '_p', 'ⱼ': '_j'}
    styles = getSampleStyleSheet()
    styles.add(ParagraphStyle('BodyRevision', fontName='Revision', fontSize=9.5, leading=14, spaceAfter=6, textColor=colors.HexColor('#221b30')))
    styles.add(ParagraphStyle('TipRevision', parent=styles['BodyRevision'], fontSize=8.7, leading=12, textColor=colors.HexColor('#61576d')))
    styles.add(ParagraphStyle('TitleRevision', fontName='RevisionBold', fontSize=28, leading=34, spaceAfter=18, textColor=colors.HexColor('#30214b')))
    styles.add(ParagraphStyle('HeadingRevision', fontName='RevisionBold', fontSize=17, leading=22, spaceAfter=12, textColor=colors.HexColor('#4c3286')))
    styles.add(ParagraphStyle('SubRevision', fontName='Revision', fontSize=10.5, leading=14, textColor=colors.HexColor('#4c3286'), spaceBefore=8, spaceAfter=5, keepWithNext=True))
    story = []

    def para(text, style='BodyRevision'):
        for old, new in replacements.items():
            text = text.replace(old, new)
        # Body stays in the full Unicode face, including emphasized formulas.
        text = escape(text.replace('**', ''))
        available = pdfmetrics.getFont('Revision').face.charToGlyph
        missing = {c for c in text if ord(c) not in available and c not in '\n\r\t'}
        if missing:
            raise ValueError(f'Font missing characters: {missing}')
        return Paragraph(text, styles[style])

    story += [Spacer(1, 60), para('Statistics', 'TitleRevision'), para('Original revision guide · 12 lectures', 'HeadingRevision'),
              para('61CSE214 · Study Hub'),
              para('A compact course review with 96 recall prompts and 24 original written problems with worked answers. The companion website has 120 multiple-choice and fill-in questions.'),
              para('Questions, answers and worked solutions are in English. Concise Vietnamese notes highlight common mistakes. This is independent study material, not an official examination or an instructor slide collection.'),
              Spacer(1, 12), para('How to study', 'SubRevision'),
              para('1. Recall each answer before reading it. 2. Work each problem on paper. 3. Compare the assumptions, method, substitution, result and interpretation. 4. Retry missed online questions.'),
              para('Rounding: retain intermediate precision; probabilities generally use four decimals. A provided rounded critical value may cause a small last-digit difference.'),
              para('Online practice: https://study-hub-opal-mu.vercel.app/subjects/statistics/'), PageBreak()]
    story += [para('Choose the method', 'HeadingRevision')]
    for text in [
        'One mean: known population SD → z; unknown SD → t with n−1 df under the appropriate normality or large-sample conditions.',
        'One variance: normal population → chi-square with n−1 df. Quantiles here are lower-tail percentiles unless explicitly stated otherwise.',
        'One proportion: large-sample z with adequate expected counts; use p₀ in a test SE and p̂ in an approximate CI SE. Sparse counts need another method.',
        'Two means: paired observations → one-sample t on pair differences. Independent samples → Welch unless a common population variance is justified for pooling.',
        'Two proportions: equality test uses pooled p̂; the usual CI uses separate p̂ values. Two normal variances → F with numerator and denominator df in the correct order.',
        'Several means: one-way ANOVA with independent normal equal-variance errors. A significant omnibus F identifies at least one difference, not every pair.',
        'Response versus predictor: simple linear regression. Error df=n−2. A mean-response CI and a prediction interval answer different questions.',
        'Category counts: goodness of fit has df=k−1−m; contingency-table independence has df=(r−1)(c−1). Verify expected counts.',
        'Continuous paired differences with a median question: a sign test can avoid normality; remove zero differences and use Binomial(n,0.5) under H₀.'
    ]:
        story.append(para(text))
    story += [para('A complete written answer', 'SubRevision'), para('Define the target and hypotheses if needed. State assumptions. Identify the distribution or pivot and degrees of freedom. Substitute the actual numbers. Give units, rounding and a conclusion in the question’s context.'),
              para('Common traps', 'SubRevision'), para('Variance is not SD; SD is not SE. A p-value is not P(H₀ is true). A confidence level describes a repeated-sampling method. n=30 is a heuristic for normal approximation, not a universal theorem. Correlation is not causation. Round planned sample sizes upward.'), PageBreak()]
    for ch in DATA:
        story.append(para(f'Lecture {ch["chapter"]} · {ch["title"]}', 'HeadingRevision'))
        story.append(para(ch['overview']))
        for _, prompt, definition, note, _ in ch['cards']:
            story += [para(prompt, 'SubRevision'), para(definition), para(note, 'TipRevision')]
        story.append(PageBreak())
        story.append(para(f'Lecture {ch["chapter"]} · Worked problems', 'HeadingRevision'))
        for i, item in enumerate(ch['problems'], 1):
            story += [para(f'{i}. {item["title"]}', 'SubRevision'), para(item['prompt'])]
            for step, text in enumerate(item['steps'], 1):
                story.append(para(f'{step}. {text}'))
            story.append(para(f'Lưu ý: {item["tip"]}', 'TipRevision'))
        if ch is not DATA[-1]:
            story.append(PageBreak())

    def footer(canvas, doc):
        canvas.setFont('Revision', 8)
        canvas.setFillColor(colors.HexColor('#61576d'))
        canvas.drawString(42, 25, 'Study Hub · Statistics · Original revision')
        canvas.drawRightString(A4[0] - 42, 25, str(doc.page))

    path = ROOT / 'docs' / 'on-thi' / PDF_NAME
    path.parent.mkdir(parents=True, exist_ok=True)
    doc = SimpleDocTemplate(str(path), pagesize=A4, leftMargin=42, rightMargin=42, topMargin=38, bottomMargin=42,
                            title='Statistics · Original Revision Guide', author='Study Hub', subject='12-lecture revision and original worked problems')
    doc.build(story, onFirstPage=footer, onLaterPages=footer)
    return doc.page


def build_html(pages):
    count = sum(len(c['quiz']) for c in DATA)
    options = '<option value="">All lectures (120 questions)</option>' + ''.join(f'<option value="{c["chapter"]}">Lecture {c["chapter"]} · {escape(c["title"])}</option>' for c in DATA)
    tabs = '<button type="button" class="chapter-tab" data-chapter="" aria-pressed="true">All <span>120</span></button>' + ''.join(f'<button type="button" class="chapter-tab" data-chapter="{c["chapter"]}" aria-pressed="false" title="{escape(c["title"])}">L{c["chapter"]} <span>{len(c["quiz"])}</span></button>' for c in DATA)
    notes = ''.join(f'<details class="panel lecture-note"><summary>Lecture {c["chapter"]} · {escape(c["title"])}</summary><p>{escape(c["overview"])}</p><ul>' + ''.join(f'<li>{rich(card[2])}</li>' for card in c['cards']) + '</ul></details>' for c in DATA)
    problems = ''.join(f'<article class="essay panel" data-chapter="{c["chapter"]}"><span class="tag">Lecture {c["chapter"]}</span><h3>{escape(p["title"])}</h3><p>{escape(p["prompt"])}</p><details><summary>Show worked answer</summary><ol>' + ''.join(f'<li>{escape(s)}</li>' for s in p['steps']) + f'</ol><p class="source" lang="vi"><strong>Lưu ý:</strong> {escape(p["tip"])}</p></details></article>' for c in DATA for p in c['problems'])
    html = f'''<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <meta name="description" content="Statistics revision across 12 lectures: original study PDF, 96 flashcards, 120 questions and 24 worked problems, with Vietnamese study tips.">
  <meta name="theme-color" content="#f7f6fb">
  <title>Statistics · Study Hub</title>
  <link rel="icon" href="/mark.svg" type="image/svg+xml">
  <link rel="stylesheet" href="/style.css">
</head>
<body class="statistics" data-chapter-label="Lecture" data-numeric-answers="true">
  <a class="skip" href="#main">Skip to content</a>
  <header class="site-header"><div class="shell head-inner"><a class="brand" href="/"><img src="/mark.svg" width="34" height="34" alt="">Study Hub</a><span class="head-label">VGU <span>·</span> CSE</span></div></header>
  <main class="shell subject" id="main" tabindex="-1">
    <a class="back" href="/">← All subjects</a>
    <section class="hero subject-hero"><div><p class="eyebrow">STATISTICS <span>·</span> Lectures 1–12</p><h1>Statistics</h1><p>From describing data and probability models to estimation, hypothesis tests, regression and ANOVA. Recall, calculate, then explain your answer.</p></div><dl class="exam"><div><dt>Flashcards</dt><dd>96</dd></div><div><dt>Questions</dt><dd>{count}</dd></div><div><dt>Worked problems</dt><dd>24</dd></div></dl></section>
    <nav class="sections" aria-label="Study sections"><a href="#tai-lieu">Study PDF</a><a href="#lecture-map">Lecture map</a><a href="#flashcards">Flashcards</a><a href="#quiz">Quiz (120)</a><a href="#tu-luan">Written problems (24)</a></nav>
    <section id="tai-lieu" class="study-section"><div class="section-head"><span class="section-num">01</span><div><h2>Study PDF</h2><p>Read in your browser or download for offline revision.</p></div></div>
      <div class="panel pdf-list"><article class="pdf-row"><div class="pdf-symbol" aria-hidden="true">PDF</div><div class="pdf-title"><h3>Statistics Revision Guide · {pages} pages</h3><p>Original summaries for all 12 lectures, a method guide and all 24 worked problems. English answers with concise Vietnamese tips.</p></div><div class="actions"><button type="button" class="quiet pdf-open" data-pdf="{PDF_URL}" data-title="Statistics Revision Guide" aria-controls="pdf-preview" aria-expanded="false" hidden>Preview here</button><a class="button quiet" href="{PDF_URL}" target="_blank" rel="noopener">Open in new tab ↗</a><a class="button quiet" href="{PDF_URL}" download>Download PDF ↓</a></div></article></div>
      <div id="pdf-preview" class="panel pdf-preview" hidden><div class="preview-head"><h3 id="pdf-heading"></h3><button type="button" class="quiet" id="pdf-close">Close preview ×</button></div><div id="pdf-frame"></div><p class="preview-hint">If the PDF does not display, use “Open in new tab” or “Download PDF”.</p></div>
    </section>
    <section id="lecture-map" class="study-section"><div class="section-head"><span class="section-num">02</span><div><h2>Lecture map &amp; key formulas</h2><p>Open a lecture for its method choices and recall checklist. N(μ, σ²) uses variance as its second parameter; Φ is the standard-normal left-tail CDF.</p></div></div><div class="lecture-list">{notes}</div></section>
    <div class="filter panel" hidden id="chapter-filter"><div><label for="chapter">Practice scope</label><p>Select a lecture for flashcards, quizzes and written problems. Switching starts a new quiz round; flashcard progress is saved for this subject.</p></div><select id="chapter">{options}</select></div>
    <noscript><p class="panel empty">Enable JavaScript for flashcards and quizzes. The PDF, lecture map and worked answers remain available.</p></noscript>
    <section id="flashcards" class="study-section"><div class="section-head"><span class="section-num">03</span><div><h2>Flashcards</h2><p>Recall before flipping. Mark cards as known or still learning; progress stays in this browser.</p></div></div><div class="panel practice" id="deck" aria-live="polite" aria-atomic="false"><p>Loading flashcards…</p></div></section>
    <section id="quiz" class="study-section"><div class="section-head"><span class="section-num">04</span><div><h2>Quiz &amp; Fill-in-the-Blank</h2><p>72 multiple-choice and 48 fill-in questions. Enter decimals as requested, without units; equivalent decimal forms are accepted. Check the explanation and retry missed questions.</p></div></div><div class="chapter-tabs" id="quiz-chapters" role="group" aria-label="Filter practice by lecture" hidden>{tabs}</div><div class="panel practice" id="quiz-body"><p>Loading quiz…</p></div></section>
    <section id="tu-luan" class="study-section"><div class="section-head"><span class="section-num">05</span><div><h2>Written Problems &amp; Worked Answers</h2><p>Write the assumptions, method, substitution, result and interpretation before revealing the answer. Keep intermediate precision; round probabilities to four decimals unless directed otherwise.</p></div></div><div class="essay-list">{problems}</div><p id="essays-empty" class="panel empty" hidden>No written problems in this lecture.</p></section>
    <aside class="legend">Original revision practice organized by the 12 course lecture topics. These are self-authored learning questions, not official exam papers. English questions and model answers include brief Vietnamese explanations of common mistakes. Numerical approximations and rounded table values can differ in the final digit.</aside>
    <script src="/study.js" type="module"></script>
  </main>
  <footer class="shell footer"><span>Study Hub <span>·</span> VGU CSE</span><a href="#main">Back to top ↑</a></footer>
</body>
</html>
'''
    (ROOT / 'index.html').write_text(html)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--font', default='/Library/Fonts/Arial Unicode.ttf')
    parser.add_argument('--bold-font', default='/System/Library/Fonts/Supplemental/Arial Bold.ttf')
    args = parser.parse_args()
    pages = build_pdf(args.font, args.bold_font)
    build_html(pages)
    print(f'Generated {PDF_NAME} ({pages} pages) and index.html')
