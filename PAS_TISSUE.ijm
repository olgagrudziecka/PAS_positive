origTitle = getTitle();

rename("PAS_TISSUE");

run("Duplicate...", " ");

selectImage("PAS_TISSUE-1");

run("Split Channels");
selectImage("PAS_TISSUE-1 (red)");
close;
selectImage("PAS_TISSUE-1 (blue)");
close;
selectImage("PAS_TISSUE-1 (green)");

rename(origTitle + "_PAS");

setAutoThreshold("Triangle");
run("Threshold...");

run("Close");
run("Select All");
run("Measure");