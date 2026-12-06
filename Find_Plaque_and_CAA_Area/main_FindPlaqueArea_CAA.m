clear all;

addpath(sprintf('%s/export_fig', pwd));

s(1).INPUT_PATH = 'C:/Data';
s(1).name_array = {'Image7'};

FindPlaqueArea_CAA(s);
