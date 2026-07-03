`timescale 1ns / 1ps
//==============================================================
// fsm_cover.v - 덮개 개폐 FSM (스마트 빗물받이)
// 비 감지 → 열림 → 배수 → 비 그침 → 닫힘
// TB6612FNG 직접 제어 + 상태를 MicroBlaze가 GPIO로 읽음
//==============================================================
module fsm_cover #(
    parameter CLK_FREQ_HZ = 100_000_000,  // 100MHz
    parameter T_MOVE_MS   = 3000          // 액추에이터 이동시간 3초
)(
    input  wire clk,
    input  wire rst,          // active-high (peripheral_reset)
    input  wire rain_n,       // 빗물센서 DO: 0=비옴, 1=건조
    output reg  ain1,         // TB6612 AIN1
    output reg  ain2,         // TB6612 AIN2
    output reg  pwma,         // TB6612 PWMA
    output wire [1:0] state_out  // 상태 -> GPIO (C가 읽음)
);

    // 상태 정의
    localparam S_CLOSED  = 2'b00;
    localparam S_OPENING = 2'b01;
    localparam S_OPEN    = 2'b10;
    localparam S_CLOSING = 2'b11;

    localparam integer T_MOVE_CNT = (CLK_FREQ_HZ/1000) * T_MOVE_MS;

    reg [1:0] state;
    reg [$clog2(T_MOVE_CNT):0] tmr;

    wire rain = ~rain_n;   // 1=비옴 으로 뒤집어서 사용

    assign state_out = state;

    // 상태 전이
    always @(posedge clk) begin
        if (rst) begin
            state <= S_CLOSED;
            tmr   <= 0;
        end else begin
            case (state)
                S_CLOSED: begin
                    tmr <= 0;
                    if (rain) state <= S_OPENING;      // 비 감지 -> 열기 시작
                end
                S_OPENING: begin
                    if (tmr >= T_MOVE_CNT-1) begin
                        state <= S_OPEN;               // 이동 완료 -> 열림
                        tmr   <= 0;
                    end else
                        tmr <= tmr + 1;
                end
                S_OPEN: begin
                    tmr <= 0;
                    if (!rain) state <= S_CLOSING;     // 비 그침 -> 닫기 시작
                end
                S_CLOSING: begin
                    if (tmr >= T_MOVE_CNT-1) begin
                        state <= S_CLOSED;             // 이동 완료 -> 닫힘
                        tmr   <= 0;
                    end else
                        tmr <= tmr + 1;
                end
            endcase
        end
    end

    // 출력 (TB6612: AIN1/AIN2 방향, PWMA 구동)
    always @(*) begin
        case (state)
            S_OPENING: begin ain1=1'b1; ain2=1'b0; pwma=1'b1; end // 뻗기
            S_CLOSING: begin ain1=1'b0; ain2=1'b1; pwma=1'b1; end // 접기
            default:   begin ain1=1'b0; ain2=1'b0; pwma=1'b0; end // 정지
        endcase
    end

endmodule