winget search Icarus# SWYNEX VLSI Internship - Task 01: Specify Logic

## Deliverable
`truth_table.csv` is the primary output, derived from the supplied synthetic `practice-data.csv` (16 cases). `digital_controller.v` and `digital_controller_tb.v` are optional supporting HDL files.

## Logic and assumptions
`out = (~reset) & enable & input_a & input_b`.
- Inputs and output are single-bit binary values, 0 or 1.
- Reset is active-high and forces output to 0.
- Enable gates the output; both input_a and input_b must be 1.
- This is **combinational** logic: no clock, state, or clock edge is used. Output follows input changes after propagation delay (idealized as zero in RTL).
- Empty and non-binary input fields are invalid in CSV processing; never silently replace them.
- The data is fictional/synthetic and not from a client.

## Reproduce
1. Keep original `practice-data.csv` and `data-dictionary.csv` unchanged.
2. Review `truth_table.csv`: each expected_output equals observed_output for all 16 rows.
3. With Icarus Verilog installed, run:
   `iverilog -o sim digital_controller.v digital_controller_tb.v`
   `vvp sim`
   Expected final line: `PASS: all 16 combinations`.
4. Review `validation_results.csv` and `input_validation_log.txt` for normal, missing, and constraint-violation checks.

## Validation status and limitations
- All 16 supplied cases were checked using independent Python evaluation of the Boolean expression, with 16/16 matches.
- The two negative CSV tests are **additional synthetic examples**, not rows in the supplied practice file. They were checked using a simple Python input validator; HDL cannot directly represent blank input or numeric 2 on a 1-bit port.
- HDL simulation **has not been run** in this environment because Icarus Verilog is unavailable. Run the commands above and save the terminal output/screenshot before submission if simulation evidence is required.
- No timing, synthesis, hardware, or physical constraints are evaluated.

## Source-to-output workflow
Original `practice-data.csv` -> Boolean evaluation -> `truth_table.csv`; synthetic negative examples -> CSV input validation -> `validation_results.csv` and `input_validation_log.txt`.
