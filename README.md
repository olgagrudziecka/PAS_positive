# PAS: stained area quantification in Fiji
 
Two ImageJ/Fiji macros that measure PAS-positive area and tissue area in brightfield images of sections stained with periodic acid–Schiff (PAS) and haematoxylin.
 
| Macro | What it measures |
|---|---|
| `PAS_batch.ijm` | PAS-positive area as a percentage of the image |
| `PAS_TISSUE.ijm` | Tissue area as a percentage of the image |
 
Together, the two values give the PAS-positive area **relative to tissue**, so images with different amounts of empty background can be compared.

## How it works
 
### `PAS_batch.ijm`
 
1. Separates the stains by colour deconvolution with the built-in `H PAS` vectors.
2. Keeps the PAS component (`Colour_2`) and closes the others.
3. Converts it to 8-bit and applies a fixed threshold of 0–36, where low values mean strong staining.
4. Converts the result to a binary mask and measures the entire field.
 
### `PAS_TISSUE.ijm`
 
1. Duplicates the image, splits it into red, green and blue, and keeps the green channel.
2. Selects tissue, which is darker than the background, with the automatic `Triangle` threshold.
3. Measures the entire field.

## Output
 
Both macros add a row to the Results table. The value to use is **%Area**:
 
| Macro | Meaning of `%Area` |
|---|---|
| `PAS_batch.ijm` | Percentage of the image that is PAS-positive |
| `PAS_TISSUE.ijm` | Percentage of the image covered by tissue |
 
Calculate the PAS-positive share of tissue from two measurements of the same image:
 
```
PAS+ (% of tissue) = %Area (PAS) / %Area (tissue) × 100
```
