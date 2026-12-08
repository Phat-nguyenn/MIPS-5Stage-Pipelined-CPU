MIPS-5Stage-Pipelined-CPU/
├── rtl/                        # Toàn bộ mã nguồn thiết kế phần cứng (Synthesizable RTL & Schematics)
│   ├── core/                   # Các tầng xử lý chính & Top-level
│   │   ├── block1.bdf          # Top-level schematic (nên đổi tên thành mips_top.bdf)
│   │   ├── EX.bdf / .bsf
│   │   ├── M.bdf / .bsf
│   │   ├── WB.bdf / .bsf
│   │   └── IMEM.v
│   ├── control/                # Khối điều khiển & xử lý Hazard
│   │   ├── ControlUnit.bdf
│   │   ├── HazardDetectionUnit.bdf
│   │   └── RegDst.bdf / .bsf
│   └── components/             # Thanh ghi pipeline buffer & các linh kiện cơ bản
│       ├── ID-EX-linebuffer.bdf
│       ├── ID-EX_Rd.bdf / .bsf
│       ├── ID-EX_Rs.bdf / .bsf
│       ├── ID-EX_Rt.bdf / .bsf
│       ├── ID-EX_ReadData1.bdf
│       ├── ID-EX_ReadData2.bdf / .bsf
│       ├── ID-ReadData1.bdf / .bsf
│       └── reg_1bit.bdf ~ reg_32bit.bdf
│
├── sim/                        # File mô phỏng & Testbench
│   └── Waveform.vwf
│
├── quartus/                    # File cấu hình project Quartus II
│   └── pipline5level.qpf / .qsf
│
├── docs/                       # Báo cáo đồ án, sơ đồ Datapath (ảnh PNG/PDF)
│   └── datapath_diagram.png
│
├── .gitignore                  # Bỏ qua các file rác sinh ra khi compile (db/, incremental_db/, output_files/)
└── README.md
