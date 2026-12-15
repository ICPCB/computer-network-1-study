# Statistics

[Open Statistics](https://study-hub-opal-mu.vercel.app/subjects/statistics/) · [Revision PDF](docs/on-thi/Statistics_Revision_Guide.pdf)

Original study content organized around the 12 topics in the local 61CSE214 notes: role of statistics, descriptive statistics, probability, discrete distributions, continuous distributions, joint distributions, estimation and sampling, statistical intervals, one-sample tests, two-sample inference, regression and correlation, and one-way ANOVA.

- 96 flashcards (8 per lecture).
- 120 questions: 72 multiple-choice and 48 fill-in (10 per lecture).
- 24 written problems with step-by-step English model answers (2 per lecture).
- An original revision PDF with a method guide, lecture summaries and all written answers.
- English UI, questions and answers, with concise Vietnamese tips about common mistakes.

The problems and PDF are original revision materials, not official exam questions. No raw instructor slides, exam papers, textbooks, personal contact information or private source paths are included. The local course materials were used to identify scope; they are not copied into this subject.

`study.json` contains the recall content, questions, overviews and written solutions. `build_revision.py` generates `index.html` and the revision PDF from it. The normal site build consumes the committed HTML, JSON and PDF with `node build.mjs`; it does not require Python or fonts on Vercel.

To regenerate revision outputs, install ReportLab into a Python 3.10+ environment and run:

```sh
python build_revision.py --font /path/to/full-unicode.ttf --bold-font /path/to/bold.ttf
```

Defaults use macOS Arial Unicode and Arial Bold. The generator checks Unicode coverage and replaces a few unsupported math subscripts with readable `_i` notation in the PDF. Keep generated outputs together with `study.json`. Flashcard storage is automatically separated from other subjects by the shared runtime's route-based key. Statistics also opts into equivalent-decimal fill-in matching, such as `2`, `2.0` and `2.00`; the displayed rounding instruction still applies.

Run `python verify.py` to check content counts and structure and recalculate 83 quiz keys from independent formulas. Review conceptual keys and written interpretations as well as numerical results when editing content.
