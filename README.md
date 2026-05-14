# HVAC-ACMV-dataset
The repository targets EnergyPlus v23.2 and OpenStudio SDK v3.7.0, and is released under the Creative Commons CC-BY-4.0 license. Researchers can reproduce the annual simulation results by applying the provided ModelMeasure to the released OSM file and running the bundled simulation with the provided weather data.
This GitHub repository provides a complete, reproducible simulation package for evaluating AHU fault impacts using EnergyPlus and OpenStudio. The dataset includes:

OpenStudio Model: FRP_real_final_run_schedule_set_f3.osm, representing a calibrated AHU configuration.
ModelMeasure Script: A custom Ruby script to inject fault scenarios into the EnergyPlus workflow.
Weather File: A KL TMY (Typical Meteorological Year) .epw file for consistent climatic input.
Analysis Notebook: A Python Jupyter Notebook for processing simulation outputs and calculating key fault impact metrics (e.g., energy penalties, control deviations).

The repository targets EnergyPlus v23.2 and OpenStudio SDK v3.7.0, and is released under the Creative Commons CC-BY-4.0 license. Researchers can reproduce the annual simulation results by applying the provided ModelMeasure to the released OSM file and running the bundled simulation with the provided weather data.

This resource supports transparent benchmarking of fault scenarios and comparative evaluation of FDD methodologies.
