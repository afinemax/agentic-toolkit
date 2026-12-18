---
name: matplotlib-plotting
description: Create, edit, and verify scientific figures in Matplotlib while preserving data, units, and uncertainty information.
---

# Scientific plotting with Matplotlib

Produce scientifically accurate, visually clear, and reproducible figures with minimal, readable Python code.

## 1. General principles

- Use Matplotlib with `import matplotlib.pyplot as plt`.
- Prefer the object-oriented interface (`fig, ax = plt.subplots()`).
- Keep plotting code simple, explicit, and self-contained.
- Separate data processing from visualization.
- Do not modify the underlying data simply to improve a figure's appearance.

## 2. Figure aesthetics

For new figures, default to `3blue1brown` from [afinemax/plt_configs](https://github.com/afinemax/plt_configs). Honour explicit style requests and preserve the style of existing figures when editing them.

Apply the style before creating any figures or axes. Let it set the background, colour cycle, fonts, layout, and export defaults.

```python
import matplotlib.pyplot as plt

plt.style.use("3blue1brown")
fig, ax = plt.subplots()
```

If the style is missing from `plt.style.available`, pass the path to the local `plt_configs/styles/3blue1brown.mplstyle` file to `plt.style.use()`. For installation by name, run `python install.py` from the `plt_configs` root in the plotting environment. In an open notebook, call `plt.style.reload_library()` after installation.

- Use consistent font sizes, line widths, and marker sizes.
- Use meaningful, distinguishable, colourblind-friendly colours.
- Maintain consistent colours for the same physical quantities across figures.
- Avoid unnecessary titles, legends, annotations, and grid lines.
- Use LaTeX-style mathematical notation where appropriate.
- Label axes with physical quantities and units.
- Choose figure dimensions appropriate for the intended output.
- Avoid overlapping labels, legends, and data.
- Use `layout="constrained"` where appropriate.

## 3. Scientific accuracy

- Choose linear or logarithmic axes based on the scientific context.
- Represent uncertainties appropriately.
- Clearly distinguish observations, simulations, and theoretical models.
- Preserve physical units and mathematical conventions.
- Do not silently exclude, filter, normalize, or transform data.
- Do not silently change axis limits, binning, or normalization.
- Avoid misleading colour scales and axis ranges.
- Use consistent axis limits when comparing equivalent datasets.
- Ensure legends accurately describe the plotted quantities.

## 4. Code organization

- Group adjustable plotting parameters after imports.
- For new scripts, create the axes, plot the data, then format and save the figure.
- Use loops for genuinely repetitive plotting operations.
- Do not introduce abstractions for simple, one-off figures.
- In notebooks, keep plotting and computationally expensive analysis in separate cells.

## 5. Modifying existing figures

- Make only the requested changes.
- Preserve existing colours, formatting, dimensions, and scientific content unless instructed otherwise.
- Do not rewrite an entire plotting script to make a minor aesthetic adjustment.
- Do not rerun expensive calculations for plotting-only changes.
- When modifying a notebook cell, provide the complete updated cell.

## 6. Output

- Use PDF or SVG for publication-quality vector figures where appropriate.
- Use PNG for faster figures, typically at 300 DPI.
- Use descriptive filenames.
- Save figures before calling `plt.show()`.
- Avoid generating unnecessary output formats or duplicate figures.
- Preserve existing output paths and naming conventions.
- Use transparent backgrounds when requested. For the default style, select `3blue1brown_transparent`.

## 7. Verification

Inspect the rendered figure whenever possible.

Check:

- Axis labels and units.
- Axis scales and limits.
- Legends and colour consistency.
- Visibility of uncertainties.
- Clipping and overlapping elements.
- Scientific accuracy.
- Readability at the intended display size.
- Whether the figure communicates its intended scientific result.

Do not claim to have visually inspected a figure unless it was actually rendered and inspected.

## 8. Communication

- Briefly explain important visualization decisions.
- Identify any assumptions or transformations applied to the data.
- Report the output location when saving figures.
