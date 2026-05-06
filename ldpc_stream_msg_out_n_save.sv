`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 03/23/2026 02:04:21 PM
// Design Name:
// Module Name: ldpc_stream_msg_out_n_save
// Project Name:
// Target Devices:
// Tool Versions:
// Description:
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////


module ldpc_stream_msg_out_n_save #(
    parameter integer DATA_WIDTH = 64
  )(
    input  logic clk,
    input  logic rstn,

    input  logic [DATA_WIDTH-1:0] s_tdata,
    input  logic s_tlast,
    input  logic s_tvalid,
    output logic s_tready,

    output logic [DATA_WIDTH-1:0] m_tdata,
    output logic m_tvalid,
    output logic m_tlast,
    input  logic m_tready
  );

  logic [DATA_WIDTH-1:0] msg_ram [0:21];
  logic [4:0] write_ptr;
  int i;

  assign s_tready = m_tready;

  localparam [1:0]
             STORE_AND_LOOPBACK = 2'b01,
             CALCULATING = 2'b10;

  reg [1:0] current_state, next_state;
  assign axis_handshake = s_tready && s_tvalid;

  // Combinational next_state
  always_comb
  begin
    case(current_state)

      STORE_AND_LOOPBACK:
      begin
        if(s_tlast && axis_handshake)
          next_state = CALCULATING;
        else
          next_state = STORE_AND_LOOPBACK;
      end

      CALCULATING:
      begin
        next_state = CALCULATING;
      end

      default:
      begin
        next_state = STORE_AND_LOOPBACK;
      end
    endcase
  end

  // Sequential current_state
  always_ff@(posedge clk)
  begin
    if(!rstn)
    begin
      current_state <= STORE_AND_LOOPBACK;
    end
    else
    begin
      current_state <= next_state;
    end
  end

  // write_ptr
  always_ff@(posedge clk)
  begin
    if(!rstn)
    begin
      write_ptr <= '0;
    end
    else
    begin
      case(current_state)

        STORE_AND_LOOPBACK:
        begin
          if(axis_handshake)
          begin
            write_ptr <= write_ptr + 1;
          end
          else
          begin
            write_ptr <= write_ptr;
          end
        end

        CALCULATING:
        begin
          write_ptr <= write_ptr;
        end
      endcase
    end
  end

  // msg_ram
  always_ff@(posedge clk)
  begin
    if(!rstn)
    begin
      for(i=0; i<22; i=i+1)
      begin
        msg_ram[i] <= '0;
      end
    end
    else
    begin
      case(current_state)

        STORE_AND_LOOPBACK:
        begin
          if(axis_handshake)
          begin
            msg_ram[write_ptr] <= s_tdata;
          end
        end

        CALCULATING:
        begin

        end
      endcase
    end
  end

  // m_tvalid
  always@(posedge clk)
  begin
    if(!rstn)
    begin
      m_tvalid <= 0;
    end
    else
    begin
      m_tvalid <= 0;
      case(current_state)

        STORE_AND_LOOPBACK:
        begin
          if(s_tvalid)
            m_tvalid <= 1;
          else if(m_tready)
            m_tvalid<=0;
        end

        CALCULATING:
        begin
          m_tvalid<=0;
          $display("Hey m_tvalid = 0 - as I am calculating");
        end
      endcase
    end
  end

  // m_tdata
  always_ff@(posedge clk)
  begin
    if(!rstn)
    begin
      m_tdata <= '0;
    end
    else
    begin
      case(current_state)

        STORE_AND_LOOPBACK:
        begin
          if(axis_handshake)
          begin
            m_tdata <= s_tdata;
          end
        end

        CALCULATING:
        begin
          $display("Hey m_tvalid = 0 - as I am calculating");
        end
      endcase
    end
  end
  
  // m_tlast
  always@(posedge clk)
  begin
    if(!rstn)
    begin
      m_tlast <= 0;
    end
    else
    begin
      m_tlast <= 0;
      case(current_state)

        STORE_AND_LOOPBACK:
        begin
          if(s_tvalid)
            m_tlast <= s_tlast;
          else if(m_tready && m_tvalid)
            m_tlast<=0;
        end

        CALCULATING:
        begin
          m_tlast<=0;
        end
      endcase
    end
  end

endmodule
