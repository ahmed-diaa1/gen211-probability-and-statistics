# GEN211: Probability and Statistics

Coursework for GEN211 Probability and Statistics, Fall 2026. Ahmed Diaa Abdelaty, 230104887.

Three folders, each with the code, the report and the graphs for one assignment.

| Folder | What it is | Done in |
| --- | --- | --- |
| `Project1` | Lab 1: frequency distribution of 45 daily power readings | Python, pandas and matplotlib |
| `Project2` | Project 2: piecewise curve fit of a 10,000-point data set | MATLAB |
| `Lab1_MATLAB` | The same Lab 1 as `Project1`, rewritten in MATLAB | MATLAB |

## Run output

Screenshots of the actual runs, one per folder. Each one shows the command that was typed and what the terminal printed.

| Folder | Command | Screenshot |
| --- | --- | --- |
| `Project1` | `python3 Project1_Analysis.py` | [`Project1/screenshots/run.png`](Project1/screenshots/run.png) |
| `Project2` | `octave --no-gui -q Project2_CurveFit.m` | [`Project2/screenshots/run.png`](Project2/screenshots/run.png) |
| `Lab1_MATLAB` | `octave --no-gui -q Lab1_Analysis.m` | [`Lab1_MATLAB/screenshots/run.png`](Lab1_MATLAB/screenshots/run.png) |

The two `.m` files were run in GNU Octave 11.3, not in MATLAB; see [Octave](#octave) below.

## Project1: frequency distribution

45 daily power consumption readings in kWh, from 64 to 110, grouped into six classes of width 8, running from 64-71 up to 104-111.

- Mean 85.9333 kWh from the raw readings, 86.3444 kWh from the grouped table
- Variance 124.6400 (population) and 127.4727 (sample) from the raw data; 128.4425 and 131.3616 from the grouped table
- Fullest class 88-95 with 12 days, thinnest 104-111 with 4
- Output: the frequency table printed to the terminal, and six graphs. Histogram, frequency polygon and ogive, each drawn once with counts and once with relative frequencies.

`GEN211_Project1_Report.pdf` is the write-up and `figures/` holds the six graphs from my run.

Run it:

```bash
pip install pandas matplotlib
cd Project1
python Project1_Analysis.py
```

The script prints the table and writes the six PNGs into whatever folder you run it from, so run it inside `Project1` if you want the files next to the code.

![Project 1 run output](Project1/screenshots/run.png)

## Project2: curve fitting

`data_to_curve_fit.txt` holds 10,000 points: x from 1.0000 to 11.0000 in steps of about 0.001, y from 1.4314 to 114.3243. The shape changes character at x = 3, 6 and 8, so the model is four pieces, each fitted on its own points:

| Segment | Interval | Model | Equation |
| --- | --- | --- | --- |
| 1 | 1 <= x < 3 | straight line | y = -29.9944x + 110.0044 |
| 2 | 3 <= x < 6 | parabola | y = -34.8962x^2 + 313.9928x - 607.7273 |
| 3 | 6 <= x < 8 | straight line | y = 34.9770x - 189.8494 |
| 4 | 8 <= x <= 11 | exponential to a level | y = 69.7818 e^(-1.5216(x-8)) + 20.0334 |

The three polynomials come from `polyfit`; the three constants of the exponential from `fminsearch` on the sum of squared residuals, starting at [70, 1.5, 20].

- 2-norm of the residuals: 502.1727
- Squared error (SE): 252177.3932
- RMSE: 5.0217
- R^2: 0.9602

`project2_curve_fit.png` is the graph the code draws and `GEN211_Project2_Report.pdf` is the write-up.

Run it in MATLAB, from inside the folder so the data file is found:

```matlab
Project2_CurveFit
```

![Project 2 run output](Project2/screenshots/run.png)

## Lab1_MATLAB: Lab 1 in MATLAB

The same 45 readings and the same six classes as `Project1`, worked out in MATLAB instead of Python, so it gives the same numbers: mean 85.9333 kWh raw and 86.3444 grouped, variance 124.6400 and 127.4727 raw, 128.4425 and 131.3616 grouped, fullest class 88-95 with 12 days. It prints the frequency table and writes the same six graphs.

```matlab
Lab1_Analysis
```

![Lab 1 MATLAB run output](Lab1_MATLAB/screenshots/run.png)

## Octave

MATLAB is not available on this machine, so `Project2` and `Lab1_MATLAB` were run with GNU Octave 11.3 (`octave --no-gui -q`), and the screenshots above are from those runs. They use only `polyfit`, `polyval`, `fminsearch`, `bar`, `plot`, `print` and `fprintf`, so they also run in MATLAB unchanged.

The Octave run prints the same numbers as the two reports, with one last-digit difference in segment 4 of Project 2: the exponential constants come out as 69.7820 and 20.0333 where the report has 69.7818 and 20.0334. `fminsearch` stops at a slightly different point of the same minimum; the 2-norm, the squared error, the RMSE and R^2 are identical to four decimals.
