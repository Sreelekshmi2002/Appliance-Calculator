Appliance Cost Comparison Tool

> Overview

This project is a small Java command-line application that compares the total cost of two domestic appliances (for example, washing machines) over a given time period.

The calculation considers:

Electricity price per kWh
Usage frequency (times per week)
Power consumption per use
Initial purchase cost of each appliance

The program reads input from standard input (STDIN) and prints results to standard output (STDOUT).

> How to Run the Application

*Build + tests + reports
ant clean all

*Run only tests
ant test

*Run the application
java -cp build\classes ApplianceCalculator

> Sample Input
Electricity price per kWh: 0.30
Uses per week: 5
Power usage per use (Appliance A): 1.0
Power usage per use (Appliance B): 0.8
Initial cost of Appliance A: 400
Initial cost of Appliance B: 500
Number of years: 1

> Sample Output
Yearly cost Appliance A: 78.00 €
Yearly cost Appliance B: 62.40 €
Total cost Appliance A: 478.00 €
Total cost Appliance B: 562.40 €
Appliance A is cheaper.

P> roject Structure
src/        → Main source code  
test/       → Unit tests  
lib/        → External libraries  
build.xml  → Ant build script  
reports/   → Generated reports (tests, metrics, SpotBugs, PIT)  
Jenkinsfile → CI pipeline configuration  

