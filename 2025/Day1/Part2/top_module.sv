module top_module (
    input logic [15:0] mem [5000],
    input logic clk,
    input logic rst,
    input logic start,
    input logic [6:0] start_count,
    output logic [10:0] amount_of_0s,
    output logic done
);
    logic [6:0] current_count;
    logic [12:0] amount_of_zeros;
    logic signed [100:0] count;
    logic [15:0] current_memory_checking;
    assign current_memory_checking = mem[count];
    typedef enum logic [1:0] {idle, counting, done_state} state_t;
    state_t state, next_state;

    always_comb begin
        next_state = state;
        done = 0;
    unique case (state)
        idle: begin
            if(start) begin
                next_state = counting;
            end

            current_count = start_count;
        end

        counting: begin
            if(mem[count] == 16'hFFFF) begin
                next_state = done_state;
            end
            else next_state = state;
        end

        done_state: begin
            next_state = done_state;
            done = 1;
        end
    endcase
    end



always_ff @(posedge clk ) begin
    if(rst) begin
        state <= idle;
        count <= 0;
        amount_of_0s <= 0;
    end
    else if(state == idle) begin
        count <= 0;
        state <= next_state;
        amount_of_0s <= 0;
    end

    else if(state == counting) begin
        count <= count + 1;
        state <= next_state;
        if(mem[count][12]) current_count <= (current_count + mem[count][11:0])% 7'd100;
        else current_count <= (current_count - mem[count][11:0] + 10000)%7'd100;

        if(current_count == 'b0) amount_of_0s <= amount_of_0s + 1;
    end

    else begin
        count <= count;
        state <= next_state;
        current_count <= 'b1;

    end
end
endmodule
