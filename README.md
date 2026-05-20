

###### (Automatically generated documentation)

# AHU Damper Leakage Fault

## Description
Simulates outdoor air damper leakage by setting a minimum OA flow rate. This increases cooling load in hot climates.

## Modeler Description
Sets the Controller:OutdoorAir minimum outdoor air schedule to force a minimum leakage percentage even when economizer is off.

## Measure Type
ModelMeasure

## Taxonomy


## Arguments


### Damper Leakage Level
Percentage of design airflow that leaks through damper when closed
**Name:** leakage_level,
**Type:** Choice,
**Units:** ,
**Required:** true,
**Model Dependent:** false

**Choice Display Names** ["5% - Minor Leakage", "10% - Light Leakage", "15% - Moderate Leakage", "20% - Significant Leakage", "30% - Severe Leakage", "40% - Very Severe Leakage", "50% - Extreame Leakage"]






