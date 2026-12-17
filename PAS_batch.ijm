// H PAS Colour Deconvolution – PAS+ %Area measurement
//saving original files name for later use in rname and results
origTitle = getTitle();

//renaming the image for processing
rename("PAS");

//performing colour deconvolution with H PAS vector
run("Colour Deconvolution", "vectors=[H PAS]");

//closing unwanted windows
selectImage("PAS-(Colour_1)");
close;
selectImage("Colour Deconvolution");
close;
selectImage("PAS");
close;
selectImage("PAS-(Colour_3)");
close;

//choosing PAS channel and adding the original file name
selectImage("PAS-(Colour_2)");
rename(origTitle + "_PAS");

//converting image to 8-bit
run("8-bit");

//applying threshold to isolate PAS+ structures (magenta colour)
setAutoThreshold("Default dark no-reset");
run("Threshold...");
setThreshold(0, 36);
setOption("BlackBackground", true);
run("Convert to Mask");
run("Close");

//setting measurements
run("Set Measurements...", "area mean area_fraction limit display redirect=None decimal=3");

//measuring the entire field
run("Select All");
run("Measure");