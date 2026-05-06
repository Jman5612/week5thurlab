module top (
    input  CLK,

    output LCD_CLK,
    output LCD_DEN,
    output [4:0] LCD_R,
    output [5:0] LCD_G,
    output [4:0] LCD_B
);

    //timing
    localparam H_ACTIVE = 480;
    localparam H_TOTAL  = 525;

    localparam V_ACTIVE = 272;
    localparam V_TOTAL  = 285;

    reg [9:0] x_value;
    reg [8:0] y_value;

    always @(posedge CLK) begin
        if (x_value == H_TOTAL - 1) begin
            x_value <= 0;
            if (y_value == V_TOTAL - 1)
                y_value <= 0;
            else
                y_value <= y_value + 1;
        end else begin
            x_value <= x_value + 1;
        end
    end

    assign LCD_CLK = CLK;

    wire active = (x_value < H_ACTIVE) && (y_value < V_ACTIVE);
    assign LCD_DEN = active;

    
    assign LCD_R = !active          ? 5'd0  :
                   (x_value < 80)    ? 5'd15 :  
                   (x_value < 160)   ? 5'd31 :  
                   5'd0;

    assign LCD_G = !active          ? 6'd0  :
                   (x_value < 160)   ? 6'd0  :
                   (x_value < 240)   ? 6'd31 : 
                   (x_value < 320)   ? 6'd63 :  
                   6'd0;

    assign LCD_B = !active          ? 5'd0  :
                   (x_value < 320)   ? 5'd0  :
                   (x_value < 400)   ? 5'd15 :  
                   (x_value < 480)   ? 5'd31 : 
                   5'd0;

endmodule