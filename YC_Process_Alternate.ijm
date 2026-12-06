file_array = newArray("Image 2"); // which .oif files to process

INPUT_PATH = getDirectory("Choose Directory with Files ");
print(INPUT_PATH);

for (file_idx=0; file_idx<file_array.length; file_idx++) {

	file = file_array[file_idx];

	FILENAME = INPUT_PATH + file + ".oif";

	run("Bio-Formats Importer", "open=[" + FILENAME + "] autoscale color_mode=Default rois_import=[ROI manager] view=Hyperstack stack_order=XYCZT");

	run("Split Channels");

	run("Clear Results");
	selectWindow("C1-" + file + ".oif");
	run("Grays");

	run("Set Measurements...", "area mean standard modal min center median redirect=None decimal=3");
	run("Measure");
	back=getResult("Mode",0);
	print(back);

	run("Clear Results");
	run("Subtract...", "value=" +back);
	run("Median...", "radius=2");

	selectWindow("C2-" + file + ".oif");
	run("Grays");

	run("Set Measurements...", "area mean standard modal min center median redirect=None decimal=3");
	run("Measure");
	back=getResult("Mode",0);
	print(back);

	run("Clear Results");
	run("Subtract...", "value=" +back);
	run("Median...", "radius=2");
	
	roiManager("reset")
	roiManager("Open", INPUT_PATH + file + " Roi.zip");
	nROIs = roiManager("count");
	print (nROIs);

	ratio_array = newArray(nROIs);

	for (i=0; i<nROIs; i++) {

		run("Clear Results");

		selectWindow("C1-" + file + ".oif");
		roiManager("Select", i);
		run("Measure");
		temp1 = getResult("Mean", 0);
		print(temp1);

		selectWindow("C2-" + file + ".oif");
		roiManager("Select", i);
		run("Measure");
		temp2 = getResult("Mean", 1);
		print(temp2);

		ratio = temp2 / temp1;
		print(ratio);

		ratio_array[i] = ratio;
	}

	f = File.open(INPUT_PATH + file + "_ratio.txt");

	for (i=0; i<nROIs; i++) {
		print(f, d2s(ratio_array[i], 6));
	}

	File.close(f);
	
	while (nImages>0) { 
		selectImage(nImages); 
    	close(); 
	} 
}

selectWindow("Results"); 
run("Close");

selectWindow("ROI Manager"); 
run("Close"); // Steven Hou (shou@mgh.harvard.edu)
