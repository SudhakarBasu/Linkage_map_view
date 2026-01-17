# LinkageMapView Examples

Comprehensive examples demonstrating the **LinkageMapView** R package for creating publication-ready linkage group maps and QTL (Quantitative Trait Loci) maps.

## 📦 Installation

```r
install.packages("LinkageMapView")
install.packages("qtl")
install.packages("pdftools")  # For PDF to PNG conversion
```

## 🚀 Quick Start

```r
source("linkage_maps_view.R")
```

This will generate:
- PDF files in `output_maps/` directory (publication quality)
- PNG files in `images/` directory (for web/presentations)

---

## 📊 Examples Gallery

### Example 1: Basic Linkage Map

Simple linkage map from qtl cross object (hyper dataset) showing chromosomes 1, 4, 6, and 15.

**Features:**
- Default formatting
- Position labels on left
- Locus names on right
- Automatic spacing

![Basic Linkage Map](images/01_hyper_basic.png)

**Code:**
```r
data(hyper)
lmv.linkage.plot(hyper, "output.pdf", mapthese = c(1, 4, 6, 15))
```

---

### Example 2: Duplicate Loci Handling

When multiple loci are at the same position, the `dupnbr` parameter shows only the first locus with a count of additional loci.

**Features:**
- `dupnbr = TRUE` - Shows "## more" for duplicates
- Cleaner visualization
- Reduces label clutter

![Duplicate Loci Handling](images/02_hyper_dupnbr.png)

**Code:**
```r
lmv.linkage.plot(hyper, "output.pdf", mapthese = c(1, 4, 6, 15), dupnbr = TRUE)
```

---

### Example 3: Custom Formatting

Demonstrates custom colors, fonts, and selective locus display.

**Features:**
- Green positions (2× magnification, bold font)
- Red loci (2× magnification, italic font)
- `showonly` parameter - Display only specific loci
- All other positions still marked with lines

![Custom Formatting](images/03_hyper_showonly.png)

**Code:**
```r
lmv.linkage.plot(
  hyper, "output.pdf", mapthese = c(1, 4, 6, 15),
  lcol = "green", lcex = 2, lfont = 2,      # Position formatting
  rcol = "red", rcex = 2, rfont = 3,        # Locus formatting
  showonly = c("D1Mit123", "D4Mit80", "D6Mit135", "D15Mit156")
)
```

---

### Example 4: Custom Titles

Custom main title and linkage group titles with different colors.

**Features:**
- Blue linkage group titles (2× size)
- Red main title
- Custom title positioning

![Custom Titles](images/04_hyper_titles.png)

**Code:**
```r
lmv.linkage.plot(
  hyper, "output.pdf", mapthese = c(1, 4, 6, 15),
  col.lgtitle = "blue", cex.lgtitle = 2,
  col.main = "red", main = "Overall Title for the Output Map"
)
```

---

### Example 5: Carrot Comparative Map with QTL

Complex comparative map demonstrating QTL markers, custom marker formatting, and reversed chromosome orientation.

**Features:**
- **QTL markers** with confidence intervals (red bar)
- **Ruler** instead of position labels
- **Reversed chromosome** (70349LG3)
- **Light blue chromosome** background
- **Custom marker formatting:**
  - Bold: BSSR-094, K0149, K0627, K2161, ESSR-087, ESSR-057
  - Bold italic: F3H, FLS1
  - Red italic: P3, P1, Raa1

![Carrot Comparative Map](images/05_carrot_qtl.png)

**Code:**
```r
data(carrot)

# Define QTL
qtldf <- data.frame(
  chr = "70349LG3", qtl = "RTPE-Q1",
  so = 36.6, si = 37, ei = 37, eo = 38,
  col = "red", stringsAsFactors = FALSE
)

# Custom marker formatting
flist <- list()
flist[[1]] <- list(locus = c("BSSR-094", "K0149", "K0627", "K2161", "ESSR-087", "ESSR-057"), font = 2)
flist[[2]] <- list(locus = c("F3H", "FLS1"), font = 4)
flist[[3]] <- list(locus = c("P3", "P1", "Raa1"), font = 3, col = "red")

lmv.linkage.plot(
  carrot, outfile = "output.pdf", ruler = TRUE,
  lgtitle = c("2170", "70349", "10117"),
  maxnbrcolsfordups = 2, markerformatlist = flist,
  lg.col = "lightblue1", pdf.height = 16, pdf.width = 10,
  revthese = c("70349LG3"), qtldf = qtldf
)
```

**Reference:** Cavagnaro et al. (2014) BMC Genomics 15:1118

---

### Example 6: Density Map

Marker density visualization with color-coded regions showing marker distribution.

**Features:**
- **Density coloring** - Shows marker concentration
- **Custom ruler** with tick marks every 1 cM
- **Labels every 10 cM**
- Oat linkage groups Mrg01 and Mrg02

![Density Map](images/06_oat_denmap.png)

**Code:**
```r
data(oat)

# Create custom ruler
maxpos <- floor(max(oat$Position[oat$Group == "Mrg01" | oat$Group == "Mrg02"]))
at.axis <- seq(0, maxpos)
axlab <- sapply(0:maxpos, function(lab) if (lab %% 10 == 0) lab else NA)

lmv.linkage.plot(
  oat, "output.pdf", mapthese = c("Mrg01", "Mrg02"),
  denmap = TRUE, cex.axis = 1,
  at.axis = at.axis, labels.axis = axlab
)
```

---

## 🎨 Customization Options

### PDF Options
| Parameter | Description | Default |
|-----------|-------------|---------|
| `pdf.width` | Width in inches | Auto-calculated |
| `pdf.height` | Height in inches | Auto-calculated |
| `pdf.family` | Font family | "Helvetica" |
| `pdf.fg` | Foreground color | "black" |
| `pdf.bg` | Background color | "transparent" |

### Position & Loci Formatting
| Parameter | Description | Default |
|-----------|-------------|---------|
| `lcex` | Position magnification | 1 |
| `lcol` | Position color | "black" |
| `lfont` | Position font (1=plain, 2=bold, 3=italic, 4=bold italic) | 1 |
| `rcex` | Locus magnification | 1 |
| `rcol` | Locus color | "black" |
| `rfont` | Locus font | 1 |
| `roundpos` | Decimal places for positions | 1 |

### Chromosome Appearance
| Parameter | Description | Default |
|-----------|-------------|---------|
| `lg.col` | Chromosome fill color | "transparent" |
| `lgw` | Chromosome width (inches) | 0.25 |
| `lg.lwd` | Border line width | 1 |

### Advanced Features
| Parameter | Description |
|-----------|-------------|
| `ruler` | Use ruler instead of position labels |
| `denmap` | Create density map |
| `revthese` | Vector of chromosomes to reverse |
| `qtldf` | Data frame with QTL information |
| `markerformatlist` | List of custom marker formats |
| `dupnbr` | Show count for duplicate positions |
| `showonly` | Vector of loci to display |

---

## 📁 Repository Structure

```
.
├── linkage_maps_view.R       # Main R script
├── README.md                  # This file
├── .gitignore                 # Git configuration
├── output_maps/               # PDF files (publication quality)
│   ├── 01_hyper_basic.pdf
│   ├── 02_hyper_dupnbr.pdf
│   ├── 03_hyper_showonly.pdf
│   ├── 04_hyper_titles.pdf
│   ├── 05_carrot_qtl.pdf
│   └── 06_oat_denmap.pdf
└── images/                    # PNG files (for web/presentations)
    ├── 01_hyper_basic.png
    ├── 02_hyper_dupnbr.png
    ├── 03_hyper_showonly.png
    ├── 04_hyper_titles.png
    ├── 05_carrot_qtl.png
    └── 06_oat_denmap.png
```

---

## 📚 Datasets Used

1. **hyper** - Backcross data from qtl package (250 individuals, 20 chromosomes)
2. **carrot** - Comparative linkage map (Cavagnaro et al. BMC Genomics 2014)
3. **oat** - Oat linkage map data

---

## 📖 References

- **LinkageMapView Package:** [CRAN](https://cran.r-project.org/package=LinkageMapView)
- **qtl Package:** [CRAN](https://cran.r-project.org/package=qtl)
- **Original Vignette:** Lisa A. Ouellette (2018-01-21)

---

## 💡 Tips

- Use **PDF files** for publications (vector graphics, scalable)
- Use **PNG files** for presentations and web (raster graphics)
- Adjust `dpi` parameter in conversion for higher/lower resolution
- Use `ruler = TRUE` for cleaner maps with many markers
- Use `denmap = TRUE` to visualize marker density patterns

---

**Original Vignette Author:** Lisa A. Ouellette  
**Adapted by:** Sudhakar Basu
