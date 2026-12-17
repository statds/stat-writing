# TexPro audit of the pi tutorial

I applied the local TexPro instructions to the original draft and compared
the findings with the webinar's ten-item checklist. Locations below are
relative to this folder. The manuscript is the intentionally rough exercise.

| Webinar item | Finding and proposed edit |
|---|---|
| Equation punctuation | `demo.tex:27–42`: End the integral and indicator definitions with periods. Introduce the estimator display with “The resulting estimator is” and put its period inside the display. |
| Named operators | `demo.tex:50`: Use `\log` for logarithms. Since the plot uses logarithmic axes for the original values, “RMSE versus sample size on log-log axes” describes the plot directly. |
| Consistent notation | `demo.tex:46,50,57`: Use `$n$` wherever the variable appears and `$\text{RMSE}$` or upright prose throughout. |
| Math minus | `sim.R:16–21` and `results.tex:1–3`: Generate negative entries such as `$-0.5816$` so the signs render as math minus signs. |
| Missing parentheses | `demo.tex:46`: The relative-error formula divides only the benchmark by itself. Write `$(\hat\pi - \pi)/\pi$` to divide the entire difference by the benchmark. This example was added after the original audit and checked against the simulation code. The script reports signed errors and RMSE, so the proposed correction changes only the explanatory formula. |
| Table grids | `demo.tex:52–61` and `sim.R:16–21`: Use `booktabs`, remove the generated row rules, align numeric entries, and use consistent precision. Put a descriptive caption above the table. |
| Raster figures | `demo.tex:65` and `sim.R:30–36`: Include the existing vector `errors.pdf` exported by the plotting code. Explain the two panels and the zero line in the caption. |
| Hard-coded references | `demo.tex:23,50,79`: Add labels after headings and captions. Use live references such as `Section~\ref{sec:methods}` and `Table~\ref{tab:results}`. Check the rendered targets after rebuilding. |
| Swapped citations | `demo.tex:21`: Use `\citet{morris2019using}` for the subject of “outline.” At line 46 use `\citep{morris2019using}` after the complete sentence. At line 23 use a textual citation after “in.” |
| BibTeX capitalization | `refs.bib:3,12`: Protect `{STAT}` in the course title and use the journal name `Statistics in Medicine`. The compiled bibliography shows both capitalization problems. |

Additional findings:

- `demo.tex:46`: Give the RMSE definition a punctuated display to keep
  the nested fraction and sum out of the prose line.

- `demo.tex:17`: Replace repeated title keywords with alphabetized,
  complementary terms such as Bernoulli trials, convergence rate, and
  hit-or-miss integration.
- `demo.tex:14,50,71,75`: Lead with the measured result. Across 100 runs
  per size, RMSE fell from 0.188 at $n=100$ to 0.017 at $n=10{,}000$.
  Treat this as a result about RMSE for the simulated settings. Keep the
  abstract and conclusion within that scope.
- `demo.tex:27–37`: Use upright differentials and punctuate the cases.
  Drop “is given by” and “as follows.” The inequalities give the conditions.
- `demo.tex:21,23,46,50,71`: Wrap prose at about 80 columns, keep inline
  math together, and use two blank lines between paragraphs for source
  legibility. Reserve bold for meaningful emphasis. Add review line
  numbers if the venue permits them.

The original compiled with `latexmk -pdf` and the final log had no
undefined citations or overfull boxes. I checked the rendered citation
sentences, table values, captions, and bibliography. The proposed edits
remain for the exercise. This was a contextual audit by the current agent
using TexPro's instructions. It was one run on a draft whose teaching
intent was already known, so coverage is against the ten-item checklist.
