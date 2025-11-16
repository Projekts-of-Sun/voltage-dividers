# Voltage Divider 

A MATLAB-Script code that searches an extended E24-like resistor series for resistor pairs suitable for building voltage dividers. The script interactively finds resistor combinations whose total resistance lies within user-specified bounds, computes the resulting output voltage for a given input voltage, evaluates the relative error versus a desired output voltage, and reports the top matches with the smallest errors. This is useful for hardware designers and hobbyists who need practical resistor pairs for prototyping.

## Features
- Interactive input of constraints: maximum and minimum total resistance, input voltage, and desired output voltage.
- Generation of an extended E24-like resistor series across several decades.
- Search for resistor pairs (R1, R2) where R1 + R2 is within the specified bounds.
- Calculation of the resulting divider output and relative error compared to the desired output.
- Sorting of results by absolute error and display of the top three matches.

## Inputs (interactive)
- Max total resistance (m): positive number, upper bound for R1 + R2.
- Min total resistance (t): positive number, lower bound for R1 + R2 (must satisfy m >= t).
- Input voltage (Vi): numeric (must satisfy Vi >= Va).
- Desired output voltage (Va): numeric (Va must not be zero).

## Algorithm / Procedure
1. Validate inputs: solicit m, t, Vi, Va and ensure positivity and relationships (m >= t, Vi >= Va).
2. Construct resistor series:
   - Generate 24-step-per-decade base values f = 10^(n/24) and round into g.
   - Apply a special-case value for a specific index (n == 22 → 8.2).
   - Form multiple decades by multiplying g by 10^1 .. 10^6 and concatenate into a single vector (Reihe24).
3. Find valid pairs:
   - For all combinations (i, j) with j >= i, compute RL = Reihe24(i) + Reihe24(j).
   - Accept pairs where t < RL < m (strict inequality).
4. For each valid pair:
   - Compute ratio Rg = R2 / (R1 + R2).
   - Compute achieved output Va2 = Rg * Vi.
   - Compute relative error Verror = (Va2 - Va) / Va.
   - Record the pair and its error.
5. Sort pairs by absolute error (ascending) and display the three pairs with the smallest absolute errors.

## Output
- Console output of up to three resistor pairs and their percentage voltage error, e.g.:
  Resistant values: [R1, R2], Voltage_Error: X.XXX%

