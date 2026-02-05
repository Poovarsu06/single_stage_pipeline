module pipeline_reg #(
    parameter int DATA_WIDTH = 32) 
	(input  logic clk,
    input  logic rst_n,

    input  logic in_valid,
    output logic in_ready,
    input  logic [DATA_WIDTH-1:0] in_data,

    output logic out_valid,
    input  logic out_ready,
    output logic [DATA_WIDTH-1:0] out_data);

    // Ready when pipeline is empty OR downstream is ready
    assign in_ready = ~out_valid || out_ready;

    always@(posedge clk) begin
        if (!rst_n) begin
            out_valid <= 1'b0;
            out_data  <= '0;
        end
        else begin
            // Accept new data
            if (in_valid && in_ready) begin
                out_valid <= 1'b1;
                out_data  <= in_data;
            end
            // Data consumed without replacement
            else if (out_valid && out_ready) begin
                out_valid <= 1'b0;
            end
        end
    end
endmodule

