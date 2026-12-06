clear all;

addpath(sprintf('%s/export_fig', pwd));

s(1).INPUT_PATH = 'C:/Data';
s(1).name_array = {'Image13'};
s(1).zslices = {[25 34], [33 38], [44 53], [58 73], [73 81], [74 79], [76 84], [82 91], [92 103], [99 123], [127 137]};
s(1).channel = 1;

fill_holes_in_image = 0;

FindPlaqueArea_CAA_SelectZ(s, fill_holes_in_image);
