
module clk_gen (output logic clk_h);
	timeunit 1ns;
	timeprecision 1ps;

	real freq_hz = 100.0e6;
	real duty_cycle = 0.5;

	real period_ns;
	real hi_ns;
	real lo_ns;

	initial begin
		clk_h = 1'b0;

		forever begin
			assert (freq_hz > 0.0)
				else $fatal(1, "invalid clock freq");
			
			assert (duty_cycle >= 0.40 && duty_cycle <= 0.60)
				else $fatal(1, "duty cycle outside permitted range");

			period_ns = 1.0e9 / freq_hz;
			hi_ns = period_ns * duty_cycle;
			lo_ns = period_ns * (1.0 - duty_cycle);

			#(lo_ns);
			clk_h = 1'b1;

			#(hi_ns);
			clk_h = 1'b0;
		end
	end
endmodule : clk_gen
