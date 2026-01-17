################################################################################
# LinkageMapView Examples - Generate Maps and Convert to PNG
################################################################################

# Load required libraries
library(LinkageMapView)
library(qtl)

# Install pdftools if not available
if (!require("pdftools", quietly = TRUE)) {
  install.packages("pdftools")
  library(pdftools)
}

# Create output directories
output_dir <- "output_maps"
images_dir <- "images"
if (!dir.exists(output_dir)) dir.create(output_dir)
if (!dir.exists(images_dir)) dir.create(images_dir)

cat("LinkageMapView Examples - Generating Maps\n")
cat("==========================================\n\n")

# Function to convert PDF to PNG
convert_to_png <- function(pdf_file, png_file) {
  pdf_convert(pdf_file, format = "png", dpi = 300, filenames = png_file)
  cat("  → Converted to PNG:", png_file, "\n")
}

################################################################################
# Example 1: Basic Linkage Map
################################################################################
cat("Example 1: Basic linkage map from qtl cross object...\n")
data(hyper)

pdf_file <- file.path(output_dir, "01_hyper_basic.pdf")
png_file <- file.path(images_dir, "01_hyper_basic.png")

lmv.linkage.plot(hyper, pdf_file, mapthese = c(1, 4, 6, 15))
convert_to_png(pdf_file, png_file)
cat("\n")

################################################################################
# Example 2: Duplicate Loci Handling
################################################################################
cat("Example 2: Handling duplicate loci positions...\n")

pdf_file <- file.path(output_dir, "02_hyper_dupnbr.pdf")
png_file <- file.path(images_dir, "02_hyper_dupnbr.png")

lmv.linkage.plot(hyper, pdf_file, mapthese = c(1, 4, 6, 15), dupnbr = TRUE)
convert_to_png(pdf_file, png_file)
cat("\n")

################################################################################
# Example 3: Custom Formatting
################################################################################
cat("Example 3: Custom formatting for selected loci...\n")

pdf_file <- file.path(output_dir, "03_hyper_showonly.pdf")
png_file <- file.path(images_dir, "03_hyper_showonly.png")

lmv.linkage.plot(
  hyper, pdf_file, mapthese = c(1, 4, 6, 15),
  lcol = "green", lcex = 2, lfont = 2,
  rcol = "red", rcex = 2, rfont = 3,
  showonly = c("D1Mit123", "D4Mit80", "D6Mit135", "D15Mit156")
)
convert_to_png(pdf_file, png_file)
cat("\n")

################################################################################
# Example 4: Custom Titles
################################################################################
cat("Example 4: Custom main title and linkage group titles...\n")

pdf_file <- file.path(output_dir, "04_hyper_titles.pdf")
png_file <- file.path(images_dir, "04_hyper_titles.png")

lmv.linkage.plot(
  hyper, pdf_file, mapthese = c(1, 4, 6, 15),
  col.lgtitle = "blue", cex.lgtitle = 2,
  col.main = "red", main = "Overall Title for the Output Map"
)
convert_to_png(pdf_file, png_file)
cat("\n")

################################################################################
# Example 5: Carrot Comparative Map with QTL
################################################################################
cat("Example 5: Carrot comparative map with QTL markers...\n")

data(carrot)

qtldf <- data.frame(
  chr = "70349LG3", qtl = "RTPE-Q1",
  so = 36.6, si = 37, ei = 37, eo = 38,
  col = "red", stringsAsFactors = FALSE
)

flist <- list()
flist[[1]] <- list(locus = c("BSSR-094", "K0149", "K0627", "K2161", "ESSR-087", "ESSR-057"), font = 2)
flist[[2]] <- list(locus = c("F3H", "FLS1"), font = 4)
flist[[3]] <- list(locus = c("P3", "P1", "Raa1"), font = 3, col = "red")

pdf_file <- file.path(output_dir, "05_carrot_qtl.pdf")
png_file <- file.path(images_dir, "05_carrot_qtl.png")

lmv.linkage.plot(
  carrot, outfile = pdf_file, ruler = TRUE,
  lgtitle = c("2170", "70349", "10117"), maxnbrcolsfordups = 2,
  markerformatlist = flist, lg.col = "lightblue1",
  pdf.height = 16, pdf.width = 10,
  revthese = c("70349LG3"), qtldf = qtldf
)
convert_to_png(pdf_file, png_file)
cat("\n")

################################################################################
# Example 6: Density Map
################################################################################
cat("Example 6: Density map with customized ruler...\n")

data(oat)

maxpos <- floor(max(oat$Position[oat$Group == "Mrg01" | oat$Group == "Mrg02"]))
at.axis <- seq(0, maxpos)
axlab <- sapply(0:maxpos, function(lab) if (lab %% 10 == 0) lab else NA)

pdf_file <- file.path(output_dir, "06_oat_denmap.pdf")
png_file <- file.path(images_dir, "06_oat_denmap.png")

lmv.linkage.plot(
  oat, pdf_file, mapthese = c("Mrg01", "Mrg02"),
  denmap = TRUE, cex.axis = 1,
  at.axis = at.axis, labels.axis = axlab
)
convert_to_png(pdf_file, png_file)
cat("\n")

################################################################################
# Summary
################################################################################
cat("==========================================\n")
cat("All maps generated successfully!\n")
cat("PDFs in:", normalizePath(output_dir), "\n")
cat("PNGs in:", normalizePath(images_dir), "\n")
cat("==========================================\n")
