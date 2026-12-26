# Lumerical FDTD: power splitters with free-form junctions

Simulate many 1 x 2 silicon splitters whose junction outline follows a spline, and store the output powers.

![Output of the example](example.png)

## Background

This produces the training data for `power-splitter-inverse-design`. MATLAB writes the list of shapes; Lumerical draws each junction, runs it and saves the two powers.

## Requirements

- Ansys Lumerical FDTD (used in 2022; exact release not recorded). MATLAB to prepare the shapes.
- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

Run `run_example` in MATLAB to write `input.mat` (256 shapes), put it in the Lumerical working folder and run `run_splitters.lsf`.

## Files

| File | Content |
|---|---|
| `example.png` | figure made by the example |
| `input.mat` | data (MATLAB format) |
| `make_inputs.m` | Write the list of shapes for run_splitters.lsf. |
| `run_example.m` | example |
| `run_splitters.lsf` | Lumerical FDTD: output powers of 1 x 2 silicon splitters with spline-shaped junctions. |
| `splitter_shape.m` | Outline (n x 2 points per side, um) of the junction of a 1 x 2 splitter. |
| `test_tool.m` | automatic checks |
| `original/` | original scripts, kept unchanged for reference |

## Functions: inputs and outputs

```text
n = make_inputs(file,values,npoints)
  MAKE_INPUTS  Write the list of shapes for run_splitters.lsf.
     All combinations of 'values' (um) for npoints upper and npoints lower half widths.

v = splitter_shape(top,bottom,L,w,D,n)
  SPLITTER_SHAPE  Outline (n x 2 points per side, um) of the junction of a 1 x 2 splitter.
     top, bottom  half widths at equally spaced points between the ends (one or more)
     L length, w guide width, D gap between the outputs. The ends are fixed to w/2
     (input) and w + D/2 (outputs); a cubic spline joins the points.
```

## Checks

Spline passes through the control points; all combinations are listed once. The Lumerical script could not be run here (no licence); the original is in `original`.

## Limits

Each shape is one 3D run, so 256 shapes take many hours. Powers include the output S-bends.

## Origin

- Author: G. Alagappan
- Original codes: 2022-01-25
- Cleaned, documented and tested as far as stated above in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2022-01-25; rewritten or packaged in December 2026.

## Please cite

If you use this code in your work, please cite:

- G. Alagappan and C. E. Png, "Deep learning accelerated discovery of photonic power dividers", Nanophotonics 12, 1255 (2023). https://doi.org/10.1515/nanoph-2022-0715

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.

The scripts were written for Ansys Lumerical, which needs its own commercial licence.
