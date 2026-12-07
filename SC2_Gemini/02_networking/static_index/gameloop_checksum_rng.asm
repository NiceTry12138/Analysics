
=== FUN_1405609d0 @ 0x1405609d0 [0x1405609d0..0x140562c2c, total=8796B, showing=8796B] ===
  0001405609d0: mov      qword ptr [rsp + 8], rbx                    
  0001405609d5: mov      byte ptr [rsp + 0x18], r8b                  
  0001405609da: mov      dword ptr [rsp + 0x10], edx                 
  0001405609de: push     rbp                                         
  0001405609df: push     rsi                                         
  0001405609e0: push     rdi                                         
  0001405609e1: push     r12                                         
  0001405609e3: push     r13                                         
  0001405609e5: push     r14                                         
  0001405609e7: push     r15                                         
  0001405609e9: lea      rbp, [rsp - 0x1030]                         
  0001405609f1: mov      eax, 0x1130                                 
  0001405609f6: call     0x141bba710                                   ; FUN_141bba710 (78B)
  0001405609fb: sub      rsp, rax                                    
  0001405609fe: mov      r13d, edx                                   
  000140560a01: mov      r12, rcx                                    
  000140560a04: mov      edx, 0x400                                  
  000140560a09: lea      rcx, [rbp - 0x40]                           
  000140560a0d: mov      r8d, 1                                      
  000140560a13: call     0x140134750                                 
  000140560a18: mov      r14d, dword ptr [rip + 0x3633361]             ; 0x143b93d80 DAT_143b93d80 (.data, init=0x0)
  000140560a1f: lea      r15d, [r13*2]                               
  000140560a27: mov      dword ptr [rbp + 0x1088], r15d              
  000140560a2e: test     r14d, r14d                                  
  000140560a31: je       0x140560ce7                                 
  000140560a37: mov      r13d, dword ptr [rbp + 0x1088]              
  000140560a3e: lea      rsi, [rip + 0x256589b]                        ; 0x142ac62e0 "DataSource"
  000140560a45: mov      r15d, r14d                                  
  000140560a48: shl      r15, 3                                      
  000140560a4c: nop      dword ptr [rax]                             
  000140560a50: mov      rax, qword ptr [rip + 0x3633339]              ; 0x143b93d90 DAT_143b93d90 (.data, init=0x0)
  000140560a57: lea      r15, [r15 - 8]                              
  000140560a5b: dec      r14d                                        
  000140560a5e: mov      rbx, qword ptr [rax + r15]                  
  000140560a62: test     rbx, rbx                                    
  000140560a65: je       0x140560cd4                                 
  000140560a6b: mov      edx, dword ptr [rbx]                        
  000140560a6d: lea      rdi, [rbx + 8]                              
  000140560a71: mov      eax, dword ptr [rbx + 4]                    
  000140560a74: shr      edx, 2                                      
  000140560a77: shr      eax, 1                                      
  000140560a79: test     al, 1                                       
  000140560a7b: je       0x140560a82                                 
  000140560a7d: mov      rcx, qword ptr [rdi]                        
  000140560a80: jmp      0x140560a85                                 
  000140560a82: mov      rcx, rdi                                    
  000140560a85: mov      eax, edx                                    
  000140560a87: lea      r8, [rsp + 0x50]                            
  000140560a8c: add      rax, rcx                                    
  000140560a8f: mov      qword ptr [rsp + 0x50], rcx                 
  000140560a94: lea      rcx, [rbp + 0x3d0]                          
  000140560a9b: mov      qword ptr [rsp + 0x58], rax                 
  000140560aa0: xor      r9d, r9d                                    
  000140560aa3: mov      edx, 0x104                                  
  000140560aa8: call     0x140134700                                   ; FUN_140134700 (70B)
  000140560aad: mov      ecx, dword ptr [rbx]                        
  000140560aaf: mov      eax, dword ptr [rbx + 4]                    
  000140560ab2: shr      ecx, 2                                      
  000140560ab5: shr      eax, 1                                      
  000140560ab7: test     al, 1                                       
  000140560ab9: je       0x140560ac5                                 
  000140560abb: mov      rax, qword ptr [rdi]                        
  000140560abe: mov      qword ptr [rsp + 0x60], rax                 
  000140560ac3: jmp      0x140560aca                                 
  000140560ac5: mov      qword ptr [rsp + 0x60], rdi                 
  000140560aca: mov      eax, dword ptr [rbp + 0x3d4]                
  000140560ad0: mov      dword ptr [rbp + 0x4e0], ecx                
  000140560ad6: lea      rcx, [rbp + 0x3d8]                          
  000140560add: shr      eax, 1                                      
  000140560adf: test     al, 1                                       
  000140560ae1: mov      qword ptr [rbp + 0x4e4], 0xffffffffffffffff 
  000140560aec: mov      dword ptr [rbp + 0x4ec], 0xffffffff         
  000140560af6: cmovne   rcx, qword ptr [rbp + 0x3d8]                
  000140560afe: call     0x140186160                                 
  000140560b03: lea      rcx, [rbp - 0x40]                           
  000140560b07: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140560b0c: lea      rax, [rip + 0x25657d7]                        ; 0x142ac62ea .rdata 0x142ac62ea (u32=0x0, f32=0, f64=1.8004e+228)
  000140560b13: mov      qword ptr [rbp - 0x78], rsi                 
  000140560b17: lea      rdx, [rbp - 0x78]                           
  000140560b1b: mov      qword ptr [rbp - 0x70], rax                 
  000140560b1f: lea      rcx, [rbp - 0x40]                           
  000140560b23: call     0x140135540                                   ; FUN_140135540 (50B)
  000140560b28: lea      rcx, [rbp - 0x40]                           
  000140560b2c: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140560b31: mov      r8d, r13d                                   
  000140560b34: sub      r8d, eax                                    
  000140560b37: test     r8d, r8d                                    
  000140560b3a: jle      0x140560b47                                 
  000140560b3c: mov      dl, 0x20                                    
  000140560b3e: lea      rcx, [rbp - 0x40]                           
  000140560b42: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140560b47: mov      ecx, dword ptr [rbp + 0x3d4]                
  000140560b4d: lea      rbx, [rbp + 0x3d8]                          
  000140560b54: mov      rdx, qword ptr [rbp + 0x3d8]                
  000140560b5b: mov      eax, ecx                                    
  000140560b5d: shr      eax, 1                                      
  000140560b5f: test     al, 1                                       
  000140560b61: mov      eax, dword ptr [rbp + 0x4e4]                
  000140560b67: cmovne   rbx, rdx                                    
  000140560b6b: cmp      eax, -1                                     
  000140560b6e: jne      0x140560b96                                 
  000140560b70: mov      edx, dword ptr [rbp + 0x4e0]                
  000140560b76: mov      rcx, rbx                                    
  000140560b79: add      rdx, rbx                                    
  000140560b7c: call     0x140185c70                                 
  000140560b81: mov      rdx, qword ptr [rbp + 0x3d8]                
  000140560b88: sub      eax, ebx                                    
  000140560b8a: mov      ecx, dword ptr [rbp + 0x3d4]                
  000140560b90: mov      dword ptr [rbp + 0x4e4], eax                
  000140560b96: shr      ecx, 1                                      
  000140560b98: test     eax, eax                                    
  000140560b9a: jne      0x140560bc9                                 
  000140560b9c: mov      eax, dword ptr [rbp + 0x3d0]                
  000140560ba2: shr      eax, 2                                      
  000140560ba5: test     cl, 1                                       
  000140560ba8: lea      rcx, [rbp + 0x3d8]                          
  000140560baf: cmovne   rcx, rdx                                    
  000140560bb3: lea      rdx, [rsp + 0x78]                           
  000140560bb8: add      rax, rcx                                    
  000140560bbb: mov      qword ptr [rsp + 0x78], rcx                 
  000140560bc0: mov      qword ptr [rbp - 0x80], rax                 
  000140560bc4: jmp      0x140560c7b                                 
  000140560bc9: test     cl, 1                                       
  000140560bcc: lea      rbx, [rbp + 0x3d8]                          
  000140560bd3: mov      ecx, dword ptr [rbp + 0x4e8]                
  000140560bd9: cmovne   rbx, rdx                                    
  000140560bdd: cmp      ecx, -1                                     
  000140560be0: jne      0x140560c61                                 
  000140560be2: cmp      eax, ecx                                    
  000140560be4: jne      0x140560bff                                 
  000140560be6: mov      edx, dword ptr [rbp + 0x4e0]                
  000140560bec: mov      rcx, rbx                                    
  000140560bef: add      rdx, rbx                                    
  000140560bf2: call     0x140185c70                                 
  000140560bf7: sub      eax, ebx                                    
  000140560bf9: mov      dword ptr [rbp + 0x4e4], eax                
  000140560bff: mov      edx, dword ptr [rbp + 0x4e0]                
  000140560c05: mov      esi, ebx                                    
  000140560c07: mov      edi, eax                                    
  000140560c09: add      rdx, rbx                                    
  000140560c0c: mov      eax, dword ptr [rbp + 0x4ec]                
  000140560c12: add      rdi, rbx                                    
  000140560c15: mov      rcx, rdi                                    
  000140560c18: cmp      eax, -1                                     
  000140560c1b: jne      0x140560c47                                 
  000140560c1d: lea      r8, [rbp - 0x58]                            
  000140560c21: call     0x140185ea0                                 
  000140560c26: mov      rdx, qword ptr [rbp - 0x58]                 
  000140560c2a: sub      eax, ebx                                    
  000140560c2c: mov      rcx, rdi                                    
  000140560c2f: mov      dword ptr [rbp + 0x4ec], eax                
  000140560c35: call     0x140185f70                                 
  000140560c3a: mov      rcx, rax                                    
  000140560c3d: sub      ecx, ebx                                    
  000140560c3f: mov      dword ptr [rbp + 0x4e8], ecx                
  000140560c45: jmp      0x140560c5a                                 
  000140560c47: lea      rdx, [rbx + rax]                            
  000140560c4b: call     0x140185f70                                 
  000140560c50: sub      eax, esi                                    
  000140560c52: mov      ecx, eax                                    
  000140560c54: mov      dword ptr [rbp + 0x4e8], eax                
  000140560c5a: lea      rsi, [rip + 0x256567f]                        ; 0x142ac62e0 "DataSource"
  000140560c61: mov      eax, ecx                                    
  000140560c63: lea      rdx, [rbp - 0x50]                           
  000140560c67: add      rax, rbx                                    
  000140560c6a: mov      qword ptr [rbp - 0x50], rax                 
  000140560c6e: mov      eax, dword ptr [rbp + 0x4e0]                
  000140560c74: add      rax, rbx                                    
  000140560c77: mov      qword ptr [rbp - 0x48], rax                 
  000140560c7b: lea      rcx, [rbp - 0x40]                           
  000140560c7f: call     0x140135540                                   ; FUN_140135540 (50B)
  000140560c84: mov      edx, dword ptr [rbp - 0x40]                 
  000140560c87: lea      rcx, [rbp - 0x38]                           
  000140560c8b: mov      eax, dword ptr [rbp - 0x3c]                 
  000140560c8e: mov      r8b, 1                                      
  000140560c91: shr      edx, 2                                      
  000140560c94: shr      eax, 1                                      
  000140560c96: test     al, 1                                       
  000140560c98: mov      eax, edx                                    
  000140560c9a: lea      rdx, [rsp + 0x40]                           
  000140560c9f: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140560ca4: add      rax, rcx                                    
  000140560ca7: mov      qword ptr [rsp + 0x40], rcx                 
  000140560cac: mov      rcx, r12                                    
  000140560caf: mov      qword ptr [rsp + 0x48], rax                 
  000140560cb4: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140560cb9: mov      eax, dword ptr [rbp + 0x3d4]                
  000140560cbf: and      eax, 3                                      
  000140560cc2: cmp      al, 3                                       
  000140560cc4: jne      0x140560cd4                                 
  000140560cc6: mov      rcx, qword ptr [rbp + 0x3d8]                
  000140560ccd: xor      edx, edx                                    
  000140560ccf: call     0x140133800                                   ; FUN_140133800 (39B)
  000140560cd4: test     r14d, r14d                                  
  000140560cd7: jne      0x140560a50                                 
  000140560cdd: mov      r15d, r13d                                  
  000140560ce0: mov      r13d, dword ptr [rbp + 0x1078]              
  000140560ce7: lea      rax, [rip + 0x25505db]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  000140560cee: mov      r8b, 1                                      
  000140560cf1: lea      rdx, [rsp + 0x40]                           
  000140560cf6: mov      qword ptr [rsp + 0x40], rax                 
  000140560cfb: mov      rcx, r12                                    
  000140560cfe: mov      qword ptr [rsp + 0x48], rax                 
  000140560d03: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140560d08: lea      rcx, [rbp - 0x40]                           
  000140560d0c: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140560d11: lea      rax, [rip + 0x25655d8]                        ; 0x142ac62f0 "Sources: "
  000140560d18: mov      qword ptr [rsp + 0x40], rax                 
  000140560d1d: lea      rdx, [rsp + 0x40]                           
  000140560d22: lea      rax, [rip + 0x25655d0]                        ; 0x142ac62f9 .rdata 0x142ac62f9 (u32=0x44000000, f32=512, f64=1.492e+195)
  000140560d29: lea      rcx, [rbp - 0x40]                           
  000140560d2d: mov      qword ptr [rsp + 0x48], rax                 
  000140560d32: call     0x140135540                                   ; FUN_140135540 (50B)
  000140560d37: lea      rcx, [rbp - 0x40]                           
  000140560d3b: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140560d40: mov      r8d, r13d                                   
  000140560d43: sub      r8d, eax                                    
  000140560d46: test     r8d, r8d                                    
  000140560d49: jle      0x140560d56                                 
  000140560d4b: mov      dl, 0x20                                    
  000140560d4d: lea      rcx, [rbp - 0x40]                           
  000140560d51: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140560d56: lea      rdi, [rip + 0x256559f]                        ; 0x142ac62fc "Depth"
  000140560d5d: lea      rsi, [rip + 0x256559d]                        ; 0x142ac6301 .rdata 0x142ac6301 (u32=0x44000000, f32=512, f64=7.7676e-307)
  000140560d64: mov      qword ptr [rsp + 0x40], rdi                 
  000140560d69: lea      rdx, [rsp + 0x40]                           
  000140560d6e: mov      qword ptr [rsp + 0x48], rsi                 
  000140560d73: lea      rcx, [rbp - 0x40]                           
  000140560d77: call     0x140135540                                   ; FUN_140135540 (50B)
  000140560d7c: lea      rcx, [rbp - 0x40]                           
  000140560d80: mov      ebx, r15d                                   
  000140560d83: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140560d88: mov      r8d, r15d                                   
  000140560d8b: sub      r8d, eax                                    
  000140560d8e: test     r8d, r8d                                    
  000140560d91: jle      0x140560d9e                                 
  000140560d93: mov      dl, 0x20                                    
  000140560d95: lea      rcx, [rbp - 0x40]                           
  000140560d99: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140560d9e: lea      rax, [rip + 0x256555f]                        ; 0x142ac6304 "Data"
  000140560da5: mov      qword ptr [rsp + 0x40], rax                 
  000140560daa: lea      rdx, [rsp + 0x40]                           
  000140560daf: lea      rax, [rip + 0x2565552]                        ; 0x142ac6308 .rdata 0x142ac6308 (u32=0x0, f32=0, f64=1.9161e+214)
  000140560db6: lea      rcx, [rbp - 0x40]                           
  000140560dba: mov      qword ptr [rsp + 0x48], rax                 
  000140560dbf: call     0x140135540                                   ; FUN_140135540 (50B)
  000140560dc4: lea      rcx, [rbp - 0x40]                           
  000140560dc8: add      ebx, r13d                                   
  000140560dcb: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140560dd0: mov      r8d, ebx                                    
  000140560dd3: sub      r8d, eax                                    
  000140560dd6: test     r8d, r8d                                    
  000140560dd9: jle      0x140560de6                                 
  000140560ddb: mov      dl, 0x20                                    
  000140560ddd: lea      rcx, [rbp - 0x40]                           
  000140560de1: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140560de6: lea      rax, [rip + 0x256551f]                        ; 0x142ac630c "Full"
  000140560ded: mov      qword ptr [rsp + 0x40], rax                 
  000140560df2: lea      rdx, [rsp + 0x40]                           
  000140560df7: lea      rax, [rip + 0x2565512]                        ; 0x142ac6310 .rdata 0x142ac6310 (u32=0x0, f32=0, f64=3.6842e+180)
  000140560dfe: lea      rcx, [rbp - 0x40]                           
  000140560e02: mov      qword ptr [rsp + 0x48], rax                 
  000140560e07: call     0x140135540                                   ; FUN_140135540 (50B)
  000140560e0c: lea      rcx, [rbp - 0x40]                           
  000140560e10: add      ebx, r13d                                   
  000140560e13: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140560e18: mov      r8d, ebx                                    
  000140560e1b: sub      r8d, eax                                    
  000140560e1e: test     r8d, r8d                                    
  000140560e21: jle      0x140560e2e                                 
  000140560e23: mov      dl, 0x20                                    
  000140560e25: lea      rcx, [rbp - 0x40]                           
  000140560e29: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140560e2e: lea      rax, [rip + 0x25654df]                        ; 0x142ac6314 "File"
  000140560e35: mov      qword ptr [rsp + 0x40], rax                 
  000140560e3a: lea      rdx, [rsp + 0x40]                           
  000140560e3f: lea      rax, [rip + 0x25654d2]                        ; 0x142ac6318 .rdata 0x142ac6318 (u32=0x0, f32=0, f64=0)
  000140560e46: lea      rcx, [rbp - 0x40]                           
  000140560e4a: mov      qword ptr [rsp + 0x48], rax                 
  000140560e4f: call     0x140135540                                   ; FUN_140135540 (50B)
  000140560e54: lea      rcx, [rbp - 0x40]                           
  000140560e58: add      ebx, r13d                                   
  000140560e5b: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140560e60: mov      r8d, ebx                                    
  000140560e63: sub      r8d, eax                                    
  000140560e66: test     r8d, r8d                                    
  000140560e69: jle      0x140560e76                                 
  000140560e6b: mov      dl, 0x20                                    
  000140560e6d: lea      rcx, [rbp - 0x40]                           
  000140560e71: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140560e76: lea      rax, [rip + 0x256544b]                        ; 0x142ac62c8 "Name"
  000140560e7d: mov      qword ptr [rsp + 0x40], rax                 
  000140560e82: lea      rdx, [rsp + 0x40]                           
  000140560e87: lea      rax, [rip + 0x256543e]                        ; 0x142ac62cc .rdata 0x142ac62cc (u32=0x0, f32=0, f64=9.2006e+170)
  000140560e8e: lea      rcx, [rbp - 0x40]                           
  000140560e92: mov      qword ptr [rsp + 0x48], rax                 
  000140560e97: call     0x140135540                                   ; FUN_140135540 (50B)
  000140560e9c: lea      rcx, [rbp - 0x40]                           
  000140560ea0: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140560ea5: lea      r8d, [rbx + r13]                            
  000140560ea9: sub      r8d, eax                                    
  000140560eac: test     r8d, r8d                                    
  000140560eaf: jle      0x140560ebc                                 
  000140560eb1: mov      dl, 0x20                                    
  000140560eb3: lea      rcx, [rbp - 0x40]                           
  000140560eb7: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140560ebc: mov      edx, dword ptr [rbp - 0x40]                 
  000140560ebf: lea      rcx, [rbp - 0x38]                           
  000140560ec3: mov      eax, dword ptr [rbp - 0x3c]                 
  000140560ec6: mov      r8b, 1                                      
  000140560ec9: shr      edx, 2                                      
  000140560ecc: shr      eax, 1                                      
  000140560ece: test     al, 1                                       
  000140560ed0: mov      eax, edx                                    
  000140560ed2: lea      rdx, [rsp + 0x40]                           
  000140560ed7: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140560edc: add      rax, rcx                                    
  000140560edf: mov      qword ptr [rsp + 0x40], rcx                 
  000140560ee4: mov      rcx, r12                                    
  000140560ee7: mov      qword ptr [rsp + 0x48], rax                 
  000140560eec: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140560ef1: mov      rcx, qword ptr [rip + 0x3a2f3a0]              ; 0x143f90298 DAT_143f90298 (.bss)
  000140560ef8: mov      r14d, dword ptr [rcx + 0x718]               
  000140560eff: test     r14d, r14d                                  
  000140560f02: je       0x1405614d7                                 
  000140560f08: mov      edx, r14d                                   
  000140560f0b: lea      r9, [rip + 0x2550786]                         ; 0x142ab1698 "Asrt"
  000140560f12: shl      rdx, 4                                      
  000140560f16: nop      word ptr [rax + rax]                        
  000140560f20: mov      rax, qword ptr [rcx + 0x728]                
  000140560f27: sub      rdx, 0x10                                   
  000140560f2b: dec      r14d                                        
  000140560f2e: mov      qword ptr [rsp + 0x60], rdx                 
  000140560f33: mov      rsi, qword ptr [rdx + rax]                  
  000140560f37: test     rsi, rsi                                    
  000140560f3a: je       0x1405614c0                                 
  000140560f40: mov      eax, dword ptr [rip + 0x363ca32]              ; 0x143b9d978 DAT_143b9d978 (.data, init=0x0)
  000140560f46: xor      edi, edi                                    
  000140560f48: xor      ebx, ebx                                    
  000140560f4a: inc      eax                                         
  000140560f4c: shr      eax, 1                                      
  000140560f4e: cmp      r14d, eax                                   
  000140560f51: jae      0x140561117                                 
  000140560f57: xor      r8d, r8d                                    
  000140560f5a: lea      ecx, [r14 + r14]                            
  000140560f5e: imul     rbx, rcx, 0x5c0                             
  000140560f65: mov      qword ptr [rbp + 0x3d0], r8                 
  000140560f6c: add      rbx, qword ptr [rip + 0x363ca15]              ; 0x143b9d988 DAT_143b9d988 (.data, init=0x0)
  000140560f73: cmp      qword ptr [rbx], 0xff                       
  000140560f7a: jbe      0x140560fa7                                 
  000140560f7c: mov      qword ptr [rsp + 0x20], r9                  
  000140560f81: lea      r8, [rip + 0x2565648]                         ; 0x142ac65d0 "BSN::Array<unsigned int,255>::operator ="
  000140560f88: lea      r9, [rip + 0x25510f9]                         ; 0x142ab2088 "ASSERT(other.elementCount <= CAPACITY)"
  000140560f8f: mov      edx, 0x228                                  
  000140560f94: lea      rcx, [rip + 0x2550705]                        ; 0x142ab16a0 "D:\work\branches\SC2.5.0.c\Code\Game\Packages\bsnc\2.2.13-forked\noarch\include\BSN\Types.h"
  000140560f9b: call     0x141c075e0                                 
  000140560fa0: mov      r8, qword ptr [rbp + 0x3d0]                 
  000140560fa7: lea      rax, [rbp + 0x3d0]                          
  000140560fae: cmp      rbx, rax                                    
  000140560fb1: je       0x140560ff6                                 
  000140560fb3: mov      qword ptr [rbp + 0x3d0], rdi                
  000140560fba: xor      edx, edx                                    
  000140560fbc: mov      r8, qword ptr [rbx]                         
  000140560fbf: mov      qword ptr [rbp + 0x3d0], r8                 
  000140560fc6: test     r8, r8                                      
  000140560fc9: je       0x140560ff6                                 
  000140560fcb: lea      rax, [rbp + 0x3d8]                          
  000140560fd2: sub      rbx, rax                                    
  000140560fd5: lea      rax, [rbx + rdx*4]                          
  000140560fd9: mov      ecx, dword ptr [rbp + rax + 0x3e0]          
  000140560fe0: mov      dword ptr [rbp + rdx*4 + 0x3d8], ecx        
  000140560fe7: inc      rdx                                         
  000140560fea: mov      r8, qword ptr [rbp + 0x3d0]                 
  000140560ff1: cmp      rdx, r8                                     
  000140560ff4: jb       0x140560fd5                                 
  000140560ff6: cmp      r8, 3                                       
  000140560ffa: lea      rdx, [rbp + 0xc2c]                          
  000140561001: mov      r8d, 0x400                                  
  000140561007: lea      rcx, [rbp + 0x7e0]                          
  00014056100e: cmova    edi, dword ptr [rbp + 0x3e4]                
  000140561015: call     0x141c084d0                                   ; FUN_141c084d0 (137B)
  00014056101a: lea      rax, [rip + 0x256597f]                        ; 0x142ac69a0 .rdata 0x142ac69a0 (u32=0x4055a280, f32=3.338, f64=2.6553e-314)
  000140561021: mov      dword ptr [rbp + 0xc28], 0                  
  00014056102b: lea      rcx, [rbp + 0xc28]                          
  000140561032: mov      qword ptr [rbp + 0x7e0], rax                
  000140561039: call     0x141c092f0                                 
  00014056103e: mov      r8d, dword ptr [rip + 0x26c29e7]              ; 0x142c23a2c .rdata 0x142c23a2c (u32=0x362, f32=1.2135e-42, f64=1.844e-311)
  000140561045: lea      r9, [rbp + 0x3d0]                           
  00014056104c: lea      rdx, [rip + 0x55d576d]                        ; 0x145b367c0 DAT_145b367c0 (.bss)
  000140561053: lea      rcx, [rbp + 0x7e0]                          
  00014056105a: call     0x141c08690                                   ; FUN_141c08690 (81B)
  00014056105f: mov      rax, qword ptr [rbp + 0x7f8]                
  000140561066: add      rax, 7                                      
  00014056106a: test     rax, -8                                     
  000140561070: jbe      0x1405610ae                                 
  000140561072: lea      rcx, [rbp + 0x7e0]                          
  000140561079: call     0x141c092b0                                 
  00014056107e: mov      r8, qword ptr [rbp + 0x7f8]                 
  000140561085: lea      rdx, [rbp + 0xc2c]                          
  00014056108c: add      r8, 7                                       
  000140561090: lea      rcx, [rbp + 0xc28]                          
  000140561097: shr      r8, 3                                       
  00014056109b: call     0x141c09300                                 
  0001405610a0: xor      edx, edx                                    
  0001405610a2: lea      rcx, [rbp + 0x7e0]                          
  0001405610a9: call     0x141c08fa0                                   ; FUN_141c08fa0 (95B)
  0001405610ae: lea      rdx, [rbp - 0x58]                           
  0001405610b2: lea      rcx, [rbp + 0xc28]                          
  0001405610b9: call     0x141c092e0                                 
  0001405610be: mov      eax, dword ptr [rbp - 0x58]                 
  0001405610c1: lea      r9, [rip - 0x5610c8]                          ; 0x140000000 
  0001405610c8: not      eax                                         
  0001405610ca: mov      r8d, eax                                    
  0001405610cd: shr      rax, 0x10                                   
  0001405610d1: movzx    edx, al                                     
  0001405610d4: mov      eax, r8d                                    
  0001405610d7: shr      rax, 8                                      
  0001405610db: movzx    ecx, al                                     
  0001405610de: mov      eax, r8d                                    
  0001405610e1: shr      rax, 0x18                                   
  0001405610e5: mov      ebx, dword ptr [r9 + rdx*4 + 0x2ab99b0]     
  0001405610ed: xor      ebx, dword ptr [r9 + rcx*4 + 0x2ab9db0]     
  0001405610f5: lea      rcx, [rbp + 0x7e0]                          
  0001405610fc: xor      ebx, dword ptr [r9 + rax*4 + 0x2ab95b0]     
  000140561104: movzx    eax, r8b                                    
  000140561108: xor      ebx, dword ptr [r9 + rax*4 + 0x2aba1b0]     
  000140561110: call     0x141c085d0                                   ; FUN_141c085d0 (50B)
  000140561115: not      ebx                                         
  000140561117: lea      rcx, [rbp - 0x40]                           
  00014056111b: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561120: lea      rcx, [rbp - 0x40]                           
  000140561124: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561129: mov      r8d, r13d                                   
  00014056112c: sub      r8d, eax                                    
  00014056112f: test     r8d, r8d                                    
  000140561132: jle      0x14056113f                                 
  000140561134: mov      dl, 0x20                                    
  000140561136: lea      rcx, [rbp - 0x40]                           
  00014056113a: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  00014056113f: mov      edx, dword ptr [rsi + 0x380]                
  000140561145: lea      rcx, [rbp - 0x40]                           
  000140561149: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  00014056114e: mov      rcx, rax                                    
  000140561151: mov      r13, rax                                    
  000140561154: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561159: mov      r8d, r15d                                   
  00014056115c: sub      r8d, eax                                    
  00014056115f: test     r8d, r8d                                    
  000140561162: jle      0x140561170                                 
  000140561164: mov      dl, 0x20                                    
  000140561166: mov      rcx, r13                                    
  000140561169: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  00014056116e: nop                                                  
  000140561170: mov      eax, edi                                    
  000140561172: lea      rcx, [rip - 0x561179]                         ; 0x140000000 
  000140561179: and      eax, 0xf                                    
  00014056117c: shr      edi, 4                                      
  00014056117f: lea      rdx, [rsp + 0x40]                           
  000140561184: movzx    eax, byte ptr [rax + rcx + 0x2ab1f60]       
  00014056118c: mov      byte ptr [rbp - 0x7f], al                   
  00014056118f: mov      eax, edi                                    
  000140561191: and      eax, 0xf                                    
  000140561194: shr      edi, 4                                      
  000140561197: movzx    eax, byte ptr [rax + rcx + 0x2ab1f60]       
  00014056119f: mov      byte ptr [rbp - 0x80], al                   
  0001405611a2: mov      eax, edi                                    
  0001405611a4: and      eax, 0xf                                    
  0001405611a7: shr      edi, 4                                      
  0001405611aa: movzx    eax, byte ptr [rax + rcx + 0x2ab1f60]       
  0001405611b2: mov      byte ptr [rsp + 0x7f], al                   
  0001405611b6: mov      eax, edi                                    
  0001405611b8: and      eax, 0xf                                    
  0001405611bb: shr      edi, 4                                      
  0001405611be: movzx    eax, byte ptr [rax + rcx + 0x2ab1f60]       
  0001405611c6: mov      byte ptr [rsp + 0x7e], al                   
  0001405611ca: mov      eax, edi                                    
  0001405611cc: and      eax, 0xf                                    
  0001405611cf: shr      edi, 4                                      
  0001405611d2: movzx    eax, byte ptr [rax + rcx + 0x2ab1f60]       
  0001405611da: mov      byte ptr [rsp + 0x7d], al                   
  0001405611de: mov      eax, edi                                    
  0001405611e0: and      eax, 0xf                                    
  0001405611e3: shr      edi, 4                                      
  0001405611e6: movzx    eax, byte ptr [rax + rcx + 0x2ab1f60]       
  0001405611ee: mov      byte ptr [rsp + 0x7c], al                   
  0001405611f2: mov      eax, edi                                    
  0001405611f4: and      eax, 0xf                                    
  0001405611f7: shr      edi, 4                                      
  0001405611fa: movzx    eax, byte ptr [rax + rcx + 0x2ab1f60]       
  000140561202: lea      rcx, [rbp - 0x40]                           
  000140561206: mov      byte ptr [rsp + 0x7b], al                   
  00014056120a: mov      eax, edi                                    
  00014056120c: lea      rdi, [rip - 0x561213]                         ; 0x140000000 
  000140561213: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  00014056121b: mov      byte ptr [rsp + 0x7a], al                   
  00014056121f: lea      rax, [rsp + 0x7a]                           
  000140561224: mov      qword ptr [rsp + 0x40], rax                 
  000140561229: lea      rax, [rbp - 0x7e]                           
  00014056122d: mov      qword ptr [rsp + 0x48], rax                 
  000140561232: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561237: mov      r13d, dword ptr [rbp + 0x1078]              
  00014056123e: lea      rcx, [rbp - 0x40]                           
  000140561242: add      r15d, r13d                                  
  000140561245: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  00014056124a: mov      r8d, r15d                                   
  00014056124d: sub      r8d, eax                                    
  000140561250: test     r8d, r8d                                    
  000140561253: jle      0x140561260                                 
  000140561255: mov      dl, 0x20                                    
  000140561257: lea      rcx, [rbp - 0x40]                           
  00014056125b: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561260: mov      eax, ebx                                    
  000140561262: lea      rdx, [rbp - 0x50]                           
  000140561266: and      eax, 0xf                                    
  000140561269: shr      ebx, 4                                      
  00014056126c: lea      rcx, [rbp - 0x40]                           
  000140561270: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  000140561278: mov      byte ptr [rbp - 0x6f], al                   
  00014056127b: mov      eax, ebx                                    
  00014056127d: and      eax, 0xf                                    
  000140561280: shr      ebx, 4                                      
  000140561283: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  00014056128b: mov      byte ptr [rbp - 0x70], al                   
  00014056128e: mov      eax, ebx                                    
  000140561290: and      eax, 0xf                                    
  000140561293: shr      ebx, 4                                      
  000140561296: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  00014056129e: mov      byte ptr [rbp - 0x71], al                   
  0001405612a1: mov      eax, ebx                                    
  0001405612a3: and      eax, 0xf                                    
  0001405612a6: shr      ebx, 4                                      
  0001405612a9: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  0001405612b1: mov      byte ptr [rbp - 0x72], al                   
  0001405612b4: mov      eax, ebx                                    
  0001405612b6: and      eax, 0xf                                    
  0001405612b9: shr      ebx, 4                                      
  0001405612bc: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  0001405612c4: mov      byte ptr [rbp - 0x73], al                   
  0001405612c7: mov      eax, ebx                                    
  0001405612c9: and      eax, 0xf                                    
  0001405612cc: shr      ebx, 4                                      
  0001405612cf: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  0001405612d7: mov      byte ptr [rbp - 0x74], al                   
  0001405612da: mov      eax, ebx                                    
  0001405612dc: and      eax, 0xf                                    
  0001405612df: shr      ebx, 4                                      
  0001405612e2: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  0001405612ea: mov      byte ptr [rbp - 0x75], al                   
  0001405612ed: movzx    eax, byte ptr [rbx + rdi + 0x2ab1f60]       
  0001405612f5: mov      byte ptr [rbp - 0x76], al                   
  0001405612f8: lea      rax, [rbp - 0x76]                           
  0001405612fc: mov      qword ptr [rbp - 0x50], rax                 
  000140561300: lea      rax, [rbp - 0x6e]                           
  000140561304: mov      qword ptr [rbp - 0x48], rax                 
  000140561308: call     0x140135540                                   ; FUN_140135540 (50B)
  00014056130d: lea      rcx, [rbp - 0x40]                           
  000140561311: add      r15d, r13d                                  
  000140561314: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561319: mov      r8d, r15d                                   
  00014056131c: sub      r8d, eax                                    
  00014056131f: test     r8d, r8d                                    
  000140561322: jle      0x14056132f                                 
  000140561324: mov      dl, 0x20                                    
  000140561326: lea      rcx, [rbp - 0x40]                           
  00014056132a: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  00014056132f: mov      rax, qword ptr [rip + 0x3a2ef62]              ; 0x143f90298 DAT_143f90298 (.bss)
  000140561336: mov      rcx, qword ptr [rax + 0x728]                
  00014056133d: mov      rax, qword ptr [rsp + 0x60]                 
  000140561342: mov      edx, dword ptr [rcx + rax + 8]              
  000140561346: mov      eax, edx                                    
  000140561348: and      eax, 0xf                                    
  00014056134b: shr      edx, 4                                      
  00014056134e: lea      rcx, [rbp - 0x40]                           
  000140561352: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  00014056135a: mov      byte ptr [rsp + 0x59], al                   
  00014056135e: mov      eax, edx                                    
  000140561360: and      eax, 0xf                                    
  000140561363: shr      edx, 4                                      
  000140561366: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  00014056136e: mov      byte ptr [rsp + 0x58], al                   
  000140561372: mov      eax, edx                                    
  000140561374: and      eax, 0xf                                    
  000140561377: shr      edx, 4                                      
  00014056137a: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  000140561382: mov      byte ptr [rsp + 0x57], al                   
  000140561386: mov      eax, edx                                    
  000140561388: and      eax, 0xf                                    
  00014056138b: shr      edx, 4                                      
  00014056138e: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  000140561396: mov      byte ptr [rsp + 0x56], al                   
  00014056139a: mov      eax, edx                                    
  00014056139c: and      eax, 0xf                                    
  00014056139f: shr      edx, 4                                      
  0001405613a2: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  0001405613aa: mov      byte ptr [rsp + 0x55], al                   
  0001405613ae: mov      eax, edx                                    
  0001405613b0: and      eax, 0xf                                    
  0001405613b3: shr      edx, 4                                      
  0001405613b6: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  0001405613be: mov      byte ptr [rsp + 0x54], al                   
  0001405613c2: mov      eax, edx                                    
  0001405613c4: and      eax, 0xf                                    
  0001405613c7: shr      edx, 4                                      
  0001405613ca: movzx    eax, byte ptr [rax + rdi + 0x2ab1f60]       
  0001405613d2: mov      byte ptr [rsp + 0x53], al                   
  0001405613d6: movzx    eax, byte ptr [rdx + rdi + 0x2ab1f60]       
  0001405613de: lea      rdx, [rbp - 0x68]                           
  0001405613e2: mov      byte ptr [rsp + 0x52], al                   
  0001405613e6: lea      rax, [rsp + 0x52]                           
  0001405613eb: mov      qword ptr [rbp - 0x68], rax                 
  0001405613ef: lea      rax, [rsp + 0x5a]                           
  0001405613f4: mov      qword ptr [rbp - 0x60], rax                 
  0001405613f8: call     0x140135540                                   ; FUN_140135540 (50B)
  0001405613fd: lea      rcx, [rbp - 0x40]                           
  000140561401: add      r15d, r13d                                  
  000140561404: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561409: mov      r8d, r15d                                   
  00014056140c: sub      r8d, eax                                    
  00014056140f: test     r8d, r8d                                    
  000140561412: jle      0x14056141f                                 
  000140561414: mov      dl, 0x20                                    
  000140561416: lea      rcx, [rbp - 0x40]                           
  00014056141a: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  00014056141f: mov      edx, dword ptr [rsi]                        
  000140561421: lea      rcx, [rsi + 8]                              
  000140561425: mov      eax, dword ptr [rsi + 4]                    
  000140561428: shr      edx, 2                                      
  00014056142b: shr      eax, 1                                      
  00014056142d: test     al, 1                                       
  00014056142f: je       0x140561434                                 
  000140561431: mov      rcx, qword ptr [rcx]                        
  000140561434: mov      eax, edx                                    
  000140561436: lea      rdx, [rsp + 0x68]                           
  00014056143b: add      rax, rcx                                    
  00014056143e: mov      qword ptr [rsp + 0x68], rcx                 
  000140561443: lea      rcx, [rbp - 0x40]                           
  000140561447: mov      qword ptr [rsp + 0x70], rax                 
  00014056144c: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561451: lea      rcx, [rbp - 0x40]                           
  000140561455: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  00014056145a: lea      r8d, [r15 + r13]                            
  00014056145e: sub      r8d, eax                                    
  000140561461: test     r8d, r8d                                    
  000140561464: jle      0x140561471                                 
  000140561466: mov      dl, 0x20                                    
  000140561468: lea      rcx, [rbp - 0x40]                           
  00014056146c: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561471: mov      edx, dword ptr [rbp - 0x40]                 
  000140561474: lea      rcx, [rbp - 0x38]                           
  000140561478: mov      eax, dword ptr [rbp - 0x3c]                 
  00014056147b: mov      r8b, 1                                      
  00014056147e: shr      edx, 2                                      
  000140561481: shr      eax, 1                                      
  000140561483: test     al, 1                                       
  000140561485: mov      eax, edx                                    
  000140561487: lea      rdx, [rsp + 0x30]                           
  00014056148c: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140561491: add      rax, rcx                                    
  000140561494: mov      qword ptr [rsp + 0x30], rcx                 
  000140561499: mov      rcx, r12                                    
  00014056149c: mov      qword ptr [rsp + 0x38], rax                 
  0001405614a1: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001405614a6: mov      rcx, qword ptr [rip + 0x3a2edeb]              ; 0x143f90298 DAT_143f90298 (.bss)
  0001405614ad: lea      r9, [rip + 0x25501e4]                         ; 0x142ab1698 "Asrt"
  0001405614b4: mov      rdx, qword ptr [rsp + 0x60]                 
  0001405614b9: mov      r15d, dword ptr [rbp + 0x1088]              
  0001405614c0: test     r14d, r14d                                  
  0001405614c3: jne      0x140560f20                                 
  0001405614c9: lea      rdi, [rip + 0x2564e2c]                        ; 0x142ac62fc "Depth"
  0001405614d0: lea      rsi, [rip + 0x2564e2a]                        ; 0x142ac6301 .rdata 0x142ac6301 (u32=0x44000000, f32=512, f64=7.7676e-307)
  0001405614d7: cmp      dword ptr [rip + 0x363c492], -1               ; 0x143b9d970 DAT_143b9d970 (.data, init=0x1effffffff)
  0001405614de: lea      rbx, [rip + 0x254fde4]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  0001405614e5: je       0x14056171c                                 
  0001405614eb: mov      r8b, 1                                      
  0001405614ee: mov      qword ptr [rsp + 0x30], rbx                 
  0001405614f3: lea      rdx, [rsp + 0x30]                           
  0001405614f8: mov      qword ptr [rsp + 0x38], rbx                 
  0001405614fd: mov      rcx, r12                                    
  000140561500: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561505: lea      rcx, [rbp - 0x40]                           
  000140561509: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  00014056150e: lea      rax, [rip + 0x2564e0b]                        ; 0x142ac6320 "Catalog: "
  000140561515: mov      qword ptr [rsp + 0x30], rax                 
  00014056151a: lea      rdx, [rsp + 0x30]                           
  00014056151f: lea      rax, [rip + 0x2564e03]                        ; 0x142ac6329 .rdata 0x142ac6329 (u32=0x0, f32=0, f64=2.4179e+24)
  000140561526: lea      rcx, [rbp - 0x40]                           
  00014056152a: mov      qword ptr [rsp + 0x38], rax                 
  00014056152f: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561534: lea      rcx, [rbp - 0x40]                           
  000140561538: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  00014056153d: mov      r8d, r13d                                   
  000140561540: sub      r8d, eax                                    
  000140561543: test     r8d, r8d                                    
  000140561546: jle      0x140561553                                 
  000140561548: mov      dl, 0x20                                    
  00014056154a: lea      rcx, [rbp - 0x40]                           
  00014056154e: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561553: lea      rdx, [rip + 0x363c416]                        ; 0x143b9d970 DAT_143b9d970 (.data, init=0x1effffffff)
  00014056155a: lea      rcx, [rbp - 0x40]                           
  00014056155e: call     0x1402049a0                                   ; FUN_1402049a0 (35B)
  000140561563: mov      edx, dword ptr [rbp - 0x40]                 
  000140561566: lea      rcx, [rbp - 0x38]                           
  00014056156a: mov      eax, dword ptr [rbp - 0x3c]                 
  00014056156d: mov      r8b, 1                                      
  000140561570: shr      edx, 2                                      
  000140561573: shr      eax, 1                                      
  000140561575: test     al, 1                                       
  000140561577: mov      eax, edx                                    
  000140561579: lea      rdx, [rsp + 0x30]                           
  00014056157e: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140561583: add      rax, rcx                                    
  000140561586: mov      qword ptr [rsp + 0x30], rcx                 
  00014056158b: mov      rcx, r12                                    
  00014056158e: mov      qword ptr [rsp + 0x38], rax                 
  000140561593: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561598: mov      rcx, qword ptr [rip + 0x3a317a9]              ; 0x143f92d48 DAT_143f92d48 (.bss)
  00014056159f: test     rcx, rcx                                    
  0001405615a2: je       0x140561652                                 
  0001405615a8: call     0x14166d490                                 
  0001405615ad: test     rax, rax                                    
  0001405615b0: je       0x140561652                                 
  0001405615b6: lea      rcx, [rbp - 0x40]                           
  0001405615ba: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  0001405615bf: lea      rax, [rip + 0x2564d6a]                        ; 0x142ac6330 "Entry: "
  0001405615c6: mov      qword ptr [rsp + 0x30], rax                 
  0001405615cb: lea      rdx, [rsp + 0x30]                           
  0001405615d0: lea      rax, [rip + 0x2564d60]                        ; 0x142ac6337 .rdata 0x142ac6337 (u32=0x65694600, f32=6.885e+22, f64=1.9684e-153)
  0001405615d7: lea      rcx, [rbp - 0x40]                           
  0001405615db: mov      qword ptr [rsp + 0x38], rax                 
  0001405615e0: call     0x140135540                                   ; FUN_140135540 (50B)
  0001405615e5: lea      rcx, [rbp - 0x40]                           
  0001405615e9: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  0001405615ee: mov      r8d, r13d                                   
  0001405615f1: sub      r8d, eax                                    
  0001405615f4: test     r8d, r8d                                    
  0001405615f7: jle      0x140561604                                 
  0001405615f9: mov      dl, 0x20                                    
  0001405615fb: lea      rcx, [rbp - 0x40]                           
  0001405615ff: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561604: mov      rcx, qword ptr [rip + 0x3a3173d]              ; 0x143f92d48 DAT_143f92d48 (.bss)
  00014056160b: call     0x14166d490                                 
  000140561610: lea      rcx, [rbp - 0x40]                           
  000140561614: lea      rdx, [rax + 0x30]                           
  000140561618: call     0x14013bf00                                   ; FUN_14013bf00 (88B)
  00014056161d: mov      edx, dword ptr [rbp - 0x40]                 
  000140561620: lea      rcx, [rbp - 0x38]                           
  000140561624: mov      eax, dword ptr [rbp - 0x3c]                 
  000140561627: mov      r8b, 1                                      
  00014056162a: shr      edx, 2                                      
  00014056162d: shr      eax, 1                                      
  00014056162f: test     al, 1                                       
  000140561631: mov      eax, edx                                    
  000140561633: lea      rdx, [rsp + 0x30]                           
  000140561638: cmovne   rcx, qword ptr [rbp - 0x38]                 
  00014056163d: add      rax, rcx                                    
  000140561640: mov      qword ptr [rsp + 0x30], rcx                 
  000140561645: mov      rcx, r12                                    
  000140561648: mov      qword ptr [rsp + 0x38], rax                 
  00014056164d: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561652: cmp      qword ptr [rip + 0x3a316f6], 0                ; 0x143f92d50 DAT_143f92d50 (.bss)
  00014056165a: je       0x14056171c                                 
  000140561660: lea      rcx, [rbp - 0x40]                           
  000140561664: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561669: lea      rax, [rip + 0x2564cc8]                        ; 0x142ac6338 "Field: "
  000140561670: mov      qword ptr [rsp + 0x30], rax                 
  000140561675: lea      rdx, [rsp + 0x30]                           
  00014056167a: lea      rax, [rip + 0x2564cbe]                        ; 0x142ac633f .rdata 0x142ac633f (u32=0x74614300, f32=7.1388e+31, f64=1.7501e+190)
  000140561681: lea      rcx, [rbp - 0x40]                           
  000140561685: mov      qword ptr [rsp + 0x38], rax                 
  00014056168a: call     0x140135540                                   ; FUN_140135540 (50B)
  00014056168f: lea      rcx, [rbp - 0x40]                           
  000140561693: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561698: mov      r8d, r13d                                   
  00014056169b: sub      r8d, eax                                    
  00014056169e: test     r8d, r8d                                    
  0001405616a1: jle      0x1405616ae                                 
  0001405616a3: mov      dl, 0x20                                    
  0001405616a5: lea      rcx, [rbp - 0x40]                           
  0001405616a9: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  0001405616ae: mov      rax, qword ptr [rip + 0x3a3169b]              ; 0x143f92d50 DAT_143f92d50 (.bss)
  0001405616b5: mov      edx, dword ptr [rax]                        
  0001405616b7: lea      rcx, [rax + 8]                              
  0001405616bb: mov      eax, dword ptr [rax + 4]                    
  0001405616be: shr      eax, 1                                      
  0001405616c0: shr      edx, 2                                      
  0001405616c3: test     al, 1                                       
  0001405616c5: je       0x1405616ca                                 
  0001405616c7: mov      rcx, qword ptr [rcx]                        
  0001405616ca: mov      eax, edx                                    
  0001405616cc: lea      rdx, [rsp + 0x30]                           
  0001405616d1: add      rax, rcx                                    
  0001405616d4: mov      qword ptr [rsp + 0x30], rcx                 
  0001405616d9: lea      rcx, [rbp - 0x40]                           
  0001405616dd: mov      qword ptr [rsp + 0x38], rax                 
  0001405616e2: call     0x140135540                                   ; FUN_140135540 (50B)
  0001405616e7: mov      edx, dword ptr [rbp - 0x40]                 
  0001405616ea: lea      rcx, [rbp - 0x38]                           
  0001405616ee: mov      eax, dword ptr [rbp - 0x3c]                 
  0001405616f1: mov      r8b, 1                                      
  0001405616f4: shr      edx, 2                                      
  0001405616f7: shr      eax, 1                                      
  0001405616f9: test     al, 1                                       
  0001405616fb: mov      eax, edx                                    
  0001405616fd: lea      rdx, [rsp + 0x30]                           
  000140561702: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140561707: add      rax, rcx                                    
  00014056170a: mov      qword ptr [rsp + 0x30], rcx                 
  00014056170f: mov      rcx, r12                                    
  000140561712: mov      qword ptr [rsp + 0x38], rax                 
  000140561717: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  00014056171c: lea      rcx, [rbp - 0x40]                           
  000140561720: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561725: lea      rax, [rip + 0x2564c14]                        ; 0x142ac6340 "Catalogs: "
  00014056172c: mov      qword ptr [rsp + 0x30], rax                 
  000140561731: lea      rdx, [rsp + 0x30]                           
  000140561736: lea      rax, [rip + 0x2564c0d]                        ; 0x142ac634a .rdata 0x142ac634a (u32=0x0, f32=0, f64=1.7337e+194)
  00014056173d: lea      rcx, [rbp - 0x40]                           
  000140561741: mov      qword ptr [rsp + 0x38], rax                 
  000140561746: call     0x140135540                                   ; FUN_140135540 (50B)
  00014056174b: lea      rcx, [rbp - 0x40]                           
  00014056174f: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561754: mov      r8d, r13d                                   
  000140561757: sub      r8d, eax                                    
  00014056175a: test     r8d, r8d                                    
  00014056175d: jle      0x14056176a                                 
  00014056175f: mov      dl, 0x20                                    
  000140561761: lea      rcx, [rbp - 0x40]                           
  000140561765: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  00014056176a: lea      rdx, [rsp + 0x30]                           
  00014056176f: mov      qword ptr [rsp + 0x30], rdi                 
  000140561774: lea      rcx, [rbp - 0x40]                           
  000140561778: mov      qword ptr [rsp + 0x38], rsi                 
  00014056177d: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561782: lea      rcx, [rbp - 0x40]                           
  000140561786: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  00014056178b: mov      r8d, r15d                                   
  00014056178e: sub      r8d, eax                                    
  000140561791: test     r8d, r8d                                    
  000140561794: jle      0x1405617a1                                 
  000140561796: mov      dl, 0x20                                    
  000140561798: lea      rcx, [rbp - 0x40]                           
  00014056179c: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  0001405617a1: lea      rax, [rip + 0x2564ba8]                        ; 0x142ac6350 "Checksums"
  0001405617a8: mov      qword ptr [rsp + 0x30], rax                 
  0001405617ad: lea      rdx, [rsp + 0x30]                           
  0001405617b2: lea      rax, [rip + 0x2564ba0]                        ; 0x142ac6359 .rdata 0x142ac6359 (u32=0x0, f32=0, f64=6.5185e+91)
  0001405617b9: lea      rcx, [rbp - 0x40]                           
  0001405617bd: mov      qword ptr [rsp + 0x38], rax                 
  0001405617c2: call     0x140135540                                   ; FUN_140135540 (50B)
  0001405617c7: lea      rcx, [rbp - 0x40]                           
  0001405617cb: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  0001405617d0: lea      r8d, [r15 + r13]                            
  0001405617d4: sub      r8d, eax                                    
  0001405617d7: test     r8d, r8d                                    
  0001405617da: jle      0x1405617e7                                 
  0001405617dc: mov      dl, 0x20                                    
  0001405617de: lea      rcx, [rbp - 0x40]                           
  0001405617e2: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  0001405617e7: mov      r8b, 1                                      
  0001405617ea: mov      qword ptr [rsp + 0x30], rbx                 
  0001405617ef: lea      rdx, [rsp + 0x30]                           
  0001405617f4: mov      qword ptr [rsp + 0x38], rbx                 
  0001405617f9: mov      rcx, r12                                    
  0001405617fc: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561801: mov      edx, dword ptr [rbp - 0x40]                 
  000140561804: lea      rcx, [rbp - 0x38]                           
  000140561808: mov      eax, dword ptr [rbp - 0x3c]                 
  00014056180b: mov      r8b, 1                                      
  00014056180e: shr      edx, 2                                      
  000140561811: shr      eax, 1                                      
  000140561813: test     al, 1                                       
  000140561815: mov      eax, edx                                    
  000140561817: lea      rdx, [rsp + 0x30]                           
  00014056181c: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140561821: add      rax, rcx                                    
  000140561824: mov      qword ptr [rsp + 0x30], rcx                 
  000140561829: mov      rcx, r12                                    
  00014056182c: mov      qword ptr [rsp + 0x38], rax                 
  000140561831: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561836: mov      rax, qword ptr [rip + 0x3a2ea5b]              ; 0x143f90298 DAT_143f90298 (.bss)
  00014056183d: mov      esi, dword ptr [rax + 0x718]                
  000140561843: test     esi, esi                                    
  000140561845: je       0x1405619ef                                 
  00014056184b: nop      dword ptr [rax + rax]                       
  000140561850: mov      eax, dword ptr [rip + 0x363c122]              ; 0x143b9d978 DAT_143b9d978 (.data, init=0x0)
  000140561856: dec      esi                                         
  000140561858: inc      eax                                         
  00014056185a: shr      eax, 1                                      
  00014056185c: cmp      esi, eax                                    
  00014056185e: jae      0x1405619e7                                 
  000140561864: lea      ecx, [rsi + rsi]                            
  000140561867: mov      eax, 3                                      
  00014056186c: imul     rdx, rcx, 0x5c0                             
  000140561873: mov      rcx, qword ptr [rip + 0x363c10e]              ; 0x143b9d988 DAT_143b9d988 (.data, init=0x0)
  00014056187a: add      rcx, 0x408                                  
  000140561881: add      rcx, rdx                                    
  000140561884: lea      rdx, [rbp + 0x3d0]                          
  00014056188b: nop      dword ptr [rax + rax]                       
  000140561890: lea      rdx, [rdx + 0x80]                           
  000140561897: movups   xmm0, xmmword ptr [rcx]                     
  00014056189a: movups   xmm1, xmmword ptr [rcx + 0x10]              
  00014056189e: lea      rcx, [rcx + 0x80]                           
  0001405618a5: movups   xmmword ptr [rdx - 0x80], xmm0              
  0001405618a9: movups   xmm0, xmmword ptr [rcx - 0x60]              
  0001405618ad: movups   xmmword ptr [rdx - 0x70], xmm1              
  0001405618b1: movups   xmm1, xmmword ptr [rcx - 0x50]              
  0001405618b5: movups   xmmword ptr [rdx - 0x60], xmm0              
  0001405618b9: movups   xmm0, xmmword ptr [rcx - 0x40]              
  0001405618bd: movups   xmmword ptr [rdx - 0x50], xmm1              
  0001405618c1: movups   xmm1, xmmword ptr [rcx - 0x30]              
  0001405618c5: movups   xmmword ptr [rdx - 0x40], xmm0              
  0001405618c9: movups   xmm0, xmmword ptr [rcx - 0x20]              
  0001405618cd: movups   xmmword ptr [rdx - 0x30], xmm1              
  0001405618d1: movups   xmm1, xmmword ptr [rcx - 0x10]              
  0001405618d5: movups   xmmword ptr [rdx - 0x20], xmm0              
  0001405618d9: movups   xmmword ptr [rdx - 0x10], xmm1              
  0001405618dd: sub      rax, 1                                      
  0001405618e1: jne      0x140561890                                 
  0001405618e3: movups   xmm0, xmmword ptr [rcx]                     
  0001405618e6: mov      eax, dword ptr [rcx + 0x30]                 
  0001405618e9: movups   xmm1, xmmword ptr [rcx + 0x10]              
  0001405618ed: movups   xmmword ptr [rdx], xmm0                     
  0001405618f0: movups   xmm0, xmmword ptr [rcx + 0x20]              
  0001405618f4: lea      rcx, [rbp - 0x40]                           
  0001405618f8: movups   xmmword ptr [rdx + 0x10], xmm1              
  0001405618fc: movups   xmmword ptr [rdx + 0x20], xmm0              
  000140561900: mov      dword ptr [rdx + 0x30], eax                 
  000140561903: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561908: lea      rcx, [rbp - 0x40]                           
  00014056190c: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561911: mov      r8d, r13d                                   
  000140561914: sub      r8d, eax                                    
  000140561917: test     r8d, r8d                                    
  00014056191a: jle      0x140561927                                 
  00014056191c: mov      dl, 0x20                                    
  00014056191e: lea      rcx, [rbp - 0x40]                           
  000140561922: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561927: mov      edx, esi                                    
  000140561929: lea      rcx, [rbp - 0x40]                           
  00014056192d: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000140561932: lea      rcx, [rbp - 0x40]                           
  000140561936: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  00014056193b: mov      r8d, r15d                                   
  00014056193e: sub      r8d, eax                                    
  000140561941: test     r8d, r8d                                    
  000140561944: jle      0x140561951                                 
  000140561946: mov      dl, 0x20                                    
  000140561948: lea      rcx, [rbp - 0x40]                           
  00014056194c: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561951: mov      rcx, rbx                                    
  000140561954: mov      edi, 0x6d                                   
  000140561959: lea      rbx, [rbp + 0x3d0]                          
  000140561960: mov      qword ptr [rsp + 0x30], rcx                 
  000140561965: mov      rax, 0xffffffffffffffff                     
  00014056196c: nop      dword ptr [rax]                             
  000140561970: inc      rax                                         
  000140561973: cmp      byte ptr [rcx + rax], 0                     
  000140561977: jne      0x140561970                                 
  000140561979: add      rax, rcx                                    
  00014056197c: lea      rdx, [rsp + 0x30]                           
  000140561981: lea      rcx, [rbp - 0x40]                           
  000140561985: mov      qword ptr [rsp + 0x38], rax                 
  00014056198a: call     0x140135540                                   ; FUN_140135540 (50B)
  00014056198f: mov      edx, dword ptr [rbx]                        
  000140561991: lea      rcx, [rbp - 0x40]                           
  000140561995: call     0x140168c80                                   ; FUN_140168c80 (178B)
  00014056199a: add      rbx, 4                                      
  00014056199e: lea      rcx, [rip + 0x2553153]                        ; 0x142ab4af8 .rdata 0x142ab4af8 (u32=0x20, f32=4.4842e-44, f64=1.581e-322)
  0001405619a5: sub      rdi, 1                                      
  0001405619a9: jne      0x140561960                                 
  0001405619ab: mov      edx, dword ptr [rbp - 0x40]                 
  0001405619ae: lea      rcx, [rbp - 0x38]                           
  0001405619b2: mov      eax, dword ptr [rbp - 0x3c]                 
  0001405619b5: mov      r8b, 1                                      
  0001405619b8: shr      edx, 2                                      
  0001405619bb: shr      eax, 1                                      
  0001405619bd: test     al, 1                                       
  0001405619bf: mov      eax, edx                                    
  0001405619c1: lea      rdx, [rsp + 0x68]                           
  0001405619c6: cmovne   rcx, qword ptr [rbp - 0x38]                 
  0001405619cb: add      rax, rcx                                    
  0001405619ce: mov      qword ptr [rsp + 0x68], rcx                 
  0001405619d3: mov      rcx, r12                                    
  0001405619d6: mov      qword ptr [rsp + 0x70], rax                 
  0001405619db: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001405619e0: lea      rbx, [rip + 0x254f8e2]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  0001405619e7: test     esi, esi                                    
  0001405619e9: jne      0x140561850                                 
  0001405619ef: cmp      byte ptr [rip + 0x3a31346], 0                 ; 0x143f92d3c DAT_143f92d3c (.bss)
  0001405619f6: je       0x140561aca                                 
  0001405619fc: lea      rcx, [rbp + 0x1088]                         
  000140561a03: mov      dword ptr [rbp + 0x1088], 0xffffffff        
  000140561a0d: mov      dword ptr [rbp + 0x108c], 1                 
  000140561a17: call     0x142362760                                 
  000140561a1c: lea      rcx, [rbp - 0x40]                           
  000140561a20: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561a25: lea      rax, [rip + 0x2564934]                        ; 0x142ac6360 "ScriptChecksum"
  000140561a2c: mov      qword ptr [rsp + 0x30], rax                 
  000140561a31: lea      rdx, [rsp + 0x30]                           
  000140561a36: lea      rax, [rip + 0x2564931]                        ; 0x142ac636e .rdata 0x142ac636e (u32=0x72500000, f32=4.1199e+30, f64=4.8256e+228)
  000140561a3d: lea      rcx, [rbp - 0x40]                           
  000140561a41: mov      qword ptr [rsp + 0x38], rax                 
  000140561a46: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561a4b: lea      rcx, [rbp - 0x40]                           
  000140561a4f: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561a54: mov      r8d, r15d                                   
  000140561a57: sub      r8d, eax                                    
  000140561a5a: test     r8d, r8d                                    
  000140561a5d: jle      0x140561a6a                                 
  000140561a5f: mov      dl, 0x20                                    
  000140561a61: lea      rcx, [rbp - 0x40]                           
  000140561a65: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561a6a: mov      edx, dword ptr [rbp + 0x1088]               
  000140561a70: lea      rcx, [rbp - 0x40]                           
  000140561a74: not      edx                                         
  000140561a76: call     0x140168c80                                   ; FUN_140168c80 (178B)
  000140561a7b: mov      r8b, 1                                      
  000140561a7e: mov      qword ptr [rsp + 0x30], rbx                 
  000140561a83: lea      rdx, [rsp + 0x30]                           
  000140561a88: mov      qword ptr [rsp + 0x38], rbx                 
  000140561a8d: mov      rcx, r12                                    
  000140561a90: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561a95: mov      edx, dword ptr [rbp - 0x40]                 
  000140561a98: lea      rcx, [rbp - 0x38]                           
  000140561a9c: mov      eax, dword ptr [rbp - 0x3c]                 
  000140561a9f: mov      r8b, 1                                      
  000140561aa2: shr      edx, 2                                      
  000140561aa5: shr      eax, 1                                      
  000140561aa7: test     al, 1                                       
  000140561aa9: mov      eax, edx                                    
  000140561aab: lea      rdx, [rsp + 0x30]                           
  000140561ab0: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140561ab5: add      rax, rcx                                    
  000140561ab8: mov      qword ptr [rsp + 0x30], rcx                 
  000140561abd: mov      rcx, r12                                    
  000140561ac0: mov      qword ptr [rsp + 0x38], rax                 
  000140561ac5: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561aca: mov      r8b, 1                                      
  000140561acd: mov      qword ptr [rsp + 0x30], rbx                 
  000140561ad2: lea      rdx, [rsp + 0x30]                           
  000140561ad7: mov      qword ptr [rsp + 0x38], rbx                 
  000140561adc: mov      rcx, r12                                    
  000140561adf: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561ae4: mov      rcx, r12                                    
  000140561ae7: call     0x140157430                                   ; FUN_140157430 (89B)
  000140561aec: lea      rcx, [rbp - 0x40]                           
  000140561af0: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561af5: lea      rax, [rip + 0x2564874]                        ; 0x142ac6370 "PreviousGameCount"
  000140561afc: mov      qword ptr [rsp + 0x30], rax                 
  000140561b01: lea      rdx, [rsp + 0x30]                           
  000140561b06: lea      rax, [rip + 0x2564874]                        ; 0x142ac6381 .rdata 0x142ac6381 (u32=0x20000000, f32=1.0842e-19, f64=6.0135e-154)
  000140561b0d: lea      rcx, [rbp - 0x40]                           
  000140561b11: mov      qword ptr [rsp + 0x38], rax                 
  000140561b16: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561b1b: lea      rcx, [rbp - 0x40]                           
  000140561b1f: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561b24: mov      r8d, r15d                                   
  000140561b27: sub      r8d, eax                                    
  000140561b2a: test     r8d, r8d                                    
  000140561b2d: jle      0x140561b3a                                 
  000140561b2f: mov      dl, 0x20                                    
  000140561b31: lea      rcx, [rbp - 0x40]                           
  000140561b35: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561b3a: mov      edx, dword ptr [rip + 0x4a87dc0]              ; 0x144fe9900 DAT_144fe9900 (.bss)
  000140561b40: lea      rcx, [rbp - 0x40]                           
  000140561b44: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000140561b49: mov      edx, dword ptr [rbp - 0x40]                 
  000140561b4c: lea      rcx, [rbp - 0x38]                           
  000140561b50: mov      eax, dword ptr [rbp - 0x3c]                 
  000140561b53: mov      r8b, 1                                      
  000140561b56: shr      edx, 2                                      
  000140561b59: shr      eax, 1                                      
  000140561b5b: test     al, 1                                       
  000140561b5d: mov      eax, edx                                    
  000140561b5f: lea      rdx, [rsp + 0x30]                           
  000140561b64: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140561b69: add      rax, rcx                                    
  000140561b6c: mov      qword ptr [rsp + 0x30], rcx                 
  000140561b71: mov      rcx, r12                                    
  000140561b74: mov      qword ptr [rsp + 0x38], rax                 
  000140561b79: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561b7e: mov      ebx, dword ptr [rip + 0x366605c]              ; 0x143bc7be0 DAT_143bc7be0 (.data, init=0x0)
  000140561b84: sub      ebx, 1                                      
  000140561b87: js       0x140561c71                                 
  000140561b8d: movsxd   rax, ebx                                    
  000140561b90: lea      r14, [rip + 0x25647ed]                        ; 0x142ac6384 "     "
  000140561b97: imul     rsi, rax, 0x58                              
  000140561b9b: lea      r13, [rip + 0x25647e7]                        ; 0x142ac6389 .rdata 0x142ac6389 (u32=0x0, f32=0, f64=5.6295e+14)
  000140561ba2: lea      rcx, [rbp - 0x40]                           
  000140561ba6: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561bab: lea      rdx, [rsp + 0x30]                           
  000140561bb0: mov      qword ptr [rsp + 0x30], r14                 
  000140561bb5: lea      rcx, [rbp - 0x40]                           
  000140561bb9: mov      qword ptr [rsp + 0x38], r13                 
  000140561bbe: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561bc3: mov      edx, ebx                                    
  000140561bc5: lea      rcx, [rbp - 0x40]                           
  000140561bc9: call     0x140135030                                   ; FUN_140135030 (158B)
  000140561bce: mov      rcx, rax                                    
  000140561bd1: mov      rdi, rax                                    
  000140561bd4: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561bd9: mov      r8d, r15d                                   
  000140561bdc: sub      r8d, eax                                    
  000140561bdf: test     r8d, r8d                                    
  000140561be2: jle      0x140561bee                                 
  000140561be4: mov      dl, 0x20                                    
  000140561be6: mov      rcx, rdi                                    
  000140561be9: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561bee: mov      rax, qword ptr [rip + 0x3665ffb]              ; 0x143bc7bf0 DAT_143bc7bf0 (.data, init=0x0)
  000140561bf5: mov      edx, dword ptr [rsi + rax]                  
  000140561bf8: lea      rcx, [rax + 8]                              
  000140561bfc: mov      eax, dword ptr [rsi + rax + 4]              
  000140561c00: add      rcx, rsi                                    
  000140561c03: shr      eax, 1                                      
  000140561c05: shr      edx, 2                                      
  000140561c08: test     al, 1                                       
  000140561c0a: je       0x140561c0f                                 
  000140561c0c: mov      rcx, qword ptr [rcx]                        
  000140561c0f: mov      eax, edx                                    
  000140561c11: lea      rdx, [rsp + 0x68]                           
  000140561c16: add      rax, rcx                                    
  000140561c19: mov      qword ptr [rsp + 0x68], rcx                 
  000140561c1e: mov      rcx, rdi                                    
  000140561c21: mov      qword ptr [rsp + 0x70], rax                 
  000140561c26: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561c2b: mov      edx, dword ptr [rbp - 0x40]                 
  000140561c2e: lea      rcx, [rbp - 0x38]                           
  000140561c32: mov      eax, dword ptr [rbp - 0x3c]                 
  000140561c35: mov      r8b, 1                                      
  000140561c38: shr      edx, 2                                      
  000140561c3b: shr      eax, 1                                      
  000140561c3d: test     al, 1                                       
  000140561c3f: mov      eax, edx                                    
  000140561c41: lea      rdx, [rbp - 0x68]                           
  000140561c45: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140561c4a: add      rax, rcx                                    
  000140561c4d: mov      qword ptr [rbp - 0x68], rcx                 
  000140561c51: mov      rcx, r12                                    
  000140561c54: mov      qword ptr [rbp - 0x60], rax                 
  000140561c58: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561c5d: sub      rsi, 0x58                                   
  000140561c61: sub      ebx, 1                                      
  000140561c64: jns      0x140561ba2                                 
  000140561c6a: mov      r13d, dword ptr [rbp + 0x1078]              
  000140561c71: lea      rcx, [rbp - 0x40]                           
  000140561c75: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561c7a: mov      edx, dword ptr [rbp - 0x40]                 
  000140561c7d: lea      rcx, [rbp - 0x38]                           
  000140561c81: mov      eax, dword ptr [rbp - 0x3c]                 
  000140561c84: mov      r8b, 1                                      
  000140561c87: shr      edx, 2                                      
  000140561c8a: shr      eax, 1                                      
  000140561c8c: test     al, 1                                       
  000140561c8e: mov      eax, edx                                    
  000140561c90: lea      rdx, [rsp + 0x30]                           
  000140561c95: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140561c9a: add      rax, rcx                                    
  000140561c9d: mov      qword ptr [rsp + 0x30], rcx                 
  000140561ca2: mov      rcx, r12                                    
  000140561ca5: mov      qword ptr [rsp + 0x38], rax                 
  000140561caa: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561caf: mov      edx, dword ptr [rip + 0x5531d97]              ; 0x145a93a4c DAT_145a93a4c (.bss)
  000140561cb5: mov      r11d, edx                                   
  000140561cb8: mov      rax, qword ptr [rip + 0x5531d89]              ; 0x145a93a48 DAT_145a93a48 (.bss)
  000140561cbf: not      r11d                                        
  000140561cc2: mov      r9d, dword ptr [rip + 0x394c733]              ; 0x143eae3fc DAT_143eae3fc (.bss)
  000140561cc9: mov      r8d, eax                                    
  000140561ccc: mov      r10d, dword ptr [rip + 0x394ba41]             ; 0x143ead714 DAT_143ead714 (.bss)
  000140561cd3: sub      r8d, r9d                                    
  000140561cd6: movzx    r14d, byte ptr [rbp + 0x1080]               
  000140561cde: add      r11d, r10d                                  
  000140561ce1: mov      dword ptr [rbp + 0x108c], r11d              
  000140561ce8: mov      dword ptr [rbp + 0x1088], r8d               
  000140561cef: cmp      qword ptr [rbp + 0x1088], 0                 
  000140561cf7: je       0x140562474                                 
  000140561cfd: mov      dword ptr [rbp + 0x1088], r8d               
  000140561d04: movzx    r9d, r14b                                   
  000140561d08: mov      dword ptr [rbp + 0x108c], r11d              
  000140561d0f: mov      r8d, r13d                                   
  000140561d12: mov      rcx, qword ptr [rbp + 0x1088]               
  000140561d19: mov      rdx, r12                                    
  000140561d1c: mov      rax, qword ptr [rcx]                        
  000140561d1f: call     qword ptr [rax + 0x198]                     
  000140561d25: lea      rcx, [rbp - 0x40]                           
  000140561d29: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561d2e: lea      rax, [rip + 0x256465b]                        ; 0x142ac6390 "CompatabilityBuildNum: "
  000140561d35: mov      qword ptr [rsp + 0x30], rax                 
  000140561d3a: lea      rdx, [rsp + 0x30]                           
  000140561d3f: lea      rax, [rip + 0x2564661]                        ; 0x142ac63a7 .rdata 0x142ac63a7 (u32=0x6d614700, f32=4.3575e+27, f64=5.9316e+228)
  000140561d46: lea      rcx, [rbp - 0x40]                           
  000140561d4a: mov      qword ptr [rsp + 0x38], rax                 
  000140561d4f: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561d54: lea      rcx, [rbp - 0x40]                           
  000140561d58: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561d5d: mov      r8d, r15d                                   
  000140561d60: sub      r8d, eax                                    
  000140561d63: test     r8d, r8d                                    
  000140561d66: jle      0x140561d73                                 
  000140561d68: mov      dl, 0x20                                    
  000140561d6a: lea      rcx, [rbp - 0x40]                           
  000140561d6e: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561d73: mov      eax, dword ptr [rip + 0x3a30f3f]              ; 0x143f92cb8 DAT_143f92cb8 (.bss)
  000140561d79: lea      rcx, [rbp - 0x40]                           
  000140561d7d: xor      eax, dword ptr [rip + 0x3949ff5]              ; 0x143eabd78 DAT_143eabd78 (.bss)
  000140561d83: mov      dword ptr [rbp + 0x1088], eax               
  000140561d89: mov      eax, dword ptr [rip + 0x3a30f2d]              ; 0x143f92cbc DAT_143f92cbc (.bss)
  000140561d8f: sub      eax, dword ptr [rip + 0x394c5fb]              ; 0x143eae390 DAT_143eae390 (.bss)
  000140561d95: not      eax                                         
  000140561d97: mov      dword ptr [rbp + 0x108c], eax               
  000140561d9d: mov      rax, qword ptr [rbp + 0x1088]               
  000140561da4: mov      edx, dword ptr [rax]                        
  000140561da6: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000140561dab: mov      edx, dword ptr [rbp - 0x40]                 
  000140561dae: lea      rcx, [rbp - 0x38]                           
  000140561db2: mov      eax, dword ptr [rbp - 0x3c]                 
  000140561db5: mov      r8b, 1                                      
  000140561db8: shr      edx, 2                                      
  000140561dbb: shr      eax, 1                                      
  000140561dbd: test     al, 1                                       
  000140561dbf: mov      eax, edx                                    
  000140561dc1: lea      rdx, [rsp + 0x30]                           
  000140561dc6: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140561dcb: add      rax, rcx                                    
  000140561dce: mov      qword ptr [rsp + 0x30], rcx                 
  000140561dd3: mov      rcx, r12                                    
  000140561dd6: mov      qword ptr [rsp + 0x38], rax                 
  000140561ddb: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561de0: lea      rcx, [rbp - 0x40]                           
  000140561de4: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561de9: lea      rax, [rip + 0x25645b8]                        ; 0x142ac63a8 "GameLoop"
  000140561df0: mov      qword ptr [rsp + 0x30], rax                 
  000140561df5: lea      rdx, [rsp + 0x30]                           
  000140561dfa: lea      rax, [rip + 0x25645af]                        ; 0x142ac63b0 .rdata 0x142ac63b0 (u32=0x0, f32=0, f64=0)
  000140561e01: lea      rcx, [rbp - 0x40]                           
  000140561e05: mov      qword ptr [rsp + 0x38], rax                 
  000140561e0a: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561e0f: lea      rcx, [rbp - 0x40]                           
  000140561e13: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561e18: mov      r8d, r15d                                   
  000140561e1b: sub      r8d, eax                                    
  000140561e1e: test     r8d, r8d                                    
  000140561e21: jle      0x140561e2e                                 
  000140561e23: mov      dl, 0x20                                    
  000140561e25: lea      rcx, [rbp - 0x40]                           
  000140561e29: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561e2e: mov      edx, dword ptr [rip + 0x363b97c]              ; 0x143b9d7b0 DAT_143b9d7b0 (.data, init=0x800ffffffff)
  000140561e34: cmp      edx, -1                                     
  000140561e37: jne      0x140561e71                                 
  000140561e39: mov      eax, dword ptr [rip + 0x5531c09]              ; 0x145a93a48 DAT_145a93a48 (.bss)
  000140561e3f: sub      eax, dword ptr [rip + 0x394c5b7]              ; 0x143eae3fc DAT_143eae3fc (.bss)
  000140561e45: mov      dword ptr [rbp + 0x1088], eax               
  000140561e4b: mov      eax, dword ptr [rip + 0x5531bfb]              ; 0x145a93a4c DAT_145a93a4c (.bss)
  000140561e51: not      eax                                         
  000140561e53: add      eax, dword ptr [rip + 0x394b8bb]              ; 0x143ead714 DAT_143ead714 (.bss)
  000140561e59: mov      dword ptr [rbp + 0x108c], eax               
  000140561e5f: mov      rcx, qword ptr [rbp + 0x1088]               
  000140561e66: mov      rax, qword ptr [rcx]                        
  000140561e69: call     qword ptr [rax + 0xc8]                      
  000140561e6f: mov      edx, dword ptr [rax]                        
  000140561e71: lea      rcx, [rbp - 0x40]                           
  000140561e75: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000140561e7a: mov      edx, dword ptr [rbp - 0x40]                 
  000140561e7d: lea      rcx, [rbp - 0x38]                           
  000140561e81: mov      eax, dword ptr [rbp - 0x3c]                 
  000140561e84: mov      r8b, 1                                      
  000140561e87: shr      edx, 2                                      
  000140561e8a: shr      eax, 1                                      
  000140561e8c: test     al, 1                                       
  000140561e8e: mov      eax, edx                                    
  000140561e90: lea      rdx, [rsp + 0x30]                           
  000140561e95: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140561e9a: add      rax, rcx                                    
  000140561e9d: mov      qword ptr [rsp + 0x30], rcx                 
  000140561ea2: mov      rcx, r12                                    
  000140561ea5: mov      qword ptr [rsp + 0x38], rax                 
  000140561eaa: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561eaf: lea      rcx, [rbp - 0x40]                           
  000140561eb3: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561eb8: lea      rax, [rip + 0x25644f9]                        ; 0x142ac63b8 "GameTime"
  000140561ebf: mov      qword ptr [rsp + 0x30], rax                 
  000140561ec4: lea      rdx, [rsp + 0x30]                           
  000140561ec9: lea      rax, [rip + 0x25644f0]                        ; 0x142ac63c0 .rdata 0x142ac63c0 (u32=0x0, f32=0, f64=0)
  000140561ed0: lea      rcx, [rbp - 0x40]                           
  000140561ed4: mov      qword ptr [rsp + 0x38], rax                 
  000140561ed9: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561ede: lea      rcx, [rbp - 0x40]                           
  000140561ee2: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561ee7: mov      r8d, r15d                                   
  000140561eea: sub      r8d, eax                                    
  000140561eed: test     r8d, r8d                                    
  000140561ef0: jle      0x140561efd                                 
  000140561ef2: mov      dl, 0x20                                    
  000140561ef4: lea      rcx, [rbp - 0x40]                           
  000140561ef8: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561efd: mov      eax, dword ptr [rip + 0x3a30db5]              ; 0x143f92cb8 DAT_143f92cb8 (.bss)
  000140561f03: lea      rcx, [rbp - 0x40]                           
  000140561f07: xor      eax, dword ptr [rip + 0x3949e6b]              ; 0x143eabd78 DAT_143eabd78 (.bss)
  000140561f0d: mov      dword ptr [rbp + 0x1088], eax               
  000140561f13: mov      eax, dword ptr [rip + 0x3a30da3]              ; 0x143f92cbc DAT_143f92cbc (.bss)
  000140561f19: sub      eax, dword ptr [rip + 0x394c471]              ; 0x143eae390 DAT_143eae390 (.bss)
  000140561f1f: not      eax                                         
  000140561f21: mov      dword ptr [rbp + 0x108c], eax               
  000140561f27: mov      rdx, qword ptr [rbp + 0x1088]               
  000140561f2e: add      rdx, 0x64                                   
  000140561f32: call     0x14013a100                                 
  000140561f37: mov      edx, dword ptr [rbp - 0x40]                 
  000140561f3a: lea      rcx, [rbp - 0x38]                           
  000140561f3e: mov      eax, dword ptr [rbp - 0x3c]                 
  000140561f41: mov      r8b, 1                                      
  000140561f44: shr      edx, 2                                      
  000140561f47: shr      eax, 1                                      
  000140561f49: test     al, 1                                       
  000140561f4b: mov      eax, edx                                    
  000140561f4d: lea      rdx, [rsp + 0x30]                           
  000140561f52: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140561f57: add      rax, rcx                                    
  000140561f5a: mov      qword ptr [rsp + 0x30], rcx                 
  000140561f5f: mov      rcx, r12                                    
  000140561f62: mov      qword ptr [rsp + 0x38], rax                 
  000140561f67: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140561f6c: lea      rcx, [rbp - 0x40]                           
  000140561f70: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140561f75: lea      rax, [rip + 0x256444c]                        ; 0x142ac63c8 "GameTimeOfDay"
  000140561f7c: mov      qword ptr [rsp + 0x30], rax                 
  000140561f81: lea      rdx, [rsp + 0x30]                           
  000140561f86: lea      rax, [rip + 0x2564448]                        ; 0x142ac63d5 .rdata 0x142ac63d5 (u32=0x3c000000, f32=0.0078125, f64=3.4497e+175)
  000140561f8d: lea      rcx, [rbp - 0x40]                           
  000140561f91: mov      qword ptr [rsp + 0x38], rax                 
  000140561f96: call     0x140135540                                   ; FUN_140135540 (50B)
  000140561f9b: lea      rcx, [rbp - 0x40]                           
  000140561f9f: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140561fa4: mov      r8d, r15d                                   
  000140561fa7: sub      r8d, eax                                    
  000140561faa: test     r8d, r8d                                    
  000140561fad: jle      0x140561fba                                 
  000140561faf: mov      dl, 0x20                                    
  000140561fb1: lea      rcx, [rbp - 0x40]                           
  000140561fb5: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140561fba: mov      eax, dword ptr [rip + 0x3a30cf8]              ; 0x143f92cb8 DAT_143f92cb8 (.bss)
  000140561fc0: lea      rcx, [rbp - 0x40]                           
  000140561fc4: xor      eax, dword ptr [rip + 0x3949dae]              ; 0x143eabd78 DAT_143eabd78 (.bss)
  000140561fca: mov      dword ptr [rbp + 0x1088], eax               
  000140561fd0: mov      eax, dword ptr [rip + 0x3a30ce6]              ; 0x143f92cbc DAT_143f92cbc (.bss)
  000140561fd6: sub      eax, dword ptr [rip + 0x394c3b4]              ; 0x143eae390 DAT_143eae390 (.bss)
  000140561fdc: not      eax                                         
  000140561fde: mov      dword ptr [rbp + 0x108c], eax               
  000140561fe4: mov      rdx, qword ptr [rbp + 0x1088]               
  000140561feb: add      rdx, 0x6c                                   
  000140561fef: call     0x140573a80                                   ; FUN_140573a80 (452B)
  000140561ff4: mov      edx, dword ptr [rbp - 0x40]                 
  000140561ff7: lea      rcx, [rbp - 0x38]                           
  000140561ffb: mov      eax, dword ptr [rbp - 0x3c]                 
  000140561ffe: mov      r8b, 1                                      
  000140562001: shr      edx, 2                                      
  000140562004: shr      eax, 1                                      
  000140562006: test     al, 1                                       
  000140562008: mov      eax, edx                                    
  00014056200a: lea      rdx, [rsp + 0x30]                           
  00014056200f: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140562014: add      rax, rcx                                    
  000140562017: mov      qword ptr [rsp + 0x30], rcx                 
  00014056201c: mov      rcx, r12                                    
  00014056201f: mov      qword ptr [rsp + 0x38], rax                 
  000140562024: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140562029: cmp      dword ptr [rip + 0x3a30d2c], 0                ; 0x143f92d5c DAT_143f92d5c (.bss)
  000140562030: je       0x1405620c8                                 
  000140562036: lea      rcx, [rbp - 0x40]                           
  00014056203a: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  00014056203f: lea      rax, [rip + 0x2564392]                        ; 0x142ac63d8 "<LoadGameLoop>"
  000140562046: mov      qword ptr [rsp + 0x30], rax                 
  00014056204b: lea      rdx, [rsp + 0x30]                           
  000140562050: lea      rax, [rip + 0x256438f]                        ; 0x142ac63e6 .rdata 0x142ac63e6 (u32=0x4c3c0000, f32=4.9283e+07, f64=8.4658e+35)
  000140562057: lea      rcx, [rbp - 0x40]                           
  00014056205b: mov      qword ptr [rsp + 0x38], rax                 
  000140562060: call     0x140135540                                   ; FUN_140135540 (50B)
  000140562065: lea      rcx, [rbp - 0x40]                           
  000140562069: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  00014056206e: mov      r8d, r15d                                   
  000140562071: sub      r8d, eax                                    
  000140562074: test     r8d, r8d                                    
  000140562077: jle      0x140562084                                 
  000140562079: mov      dl, 0x20                                    
  00014056207b: lea      rcx, [rbp - 0x40]                           
  00014056207f: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140562084: mov      edx, dword ptr [rip + 0x3a30cd2]              ; 0x143f92d5c DAT_143f92d5c (.bss)
  00014056208a: lea      rcx, [rbp - 0x40]                           
  00014056208e: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000140562093: mov      edx, dword ptr [rbp - 0x40]                 
  000140562096: lea      rcx, [rbp - 0x38]                           
  00014056209a: mov      eax, dword ptr [rbp - 0x3c]                 
  00014056209d: mov      r8b, 1                                      
  0001405620a0: shr      edx, 2                                      
  0001405620a3: shr      eax, 1                                      
  0001405620a5: test     al, 1                                       
  0001405620a7: mov      eax, edx                                    
  0001405620a9: lea      rdx, [rsp + 0x30]                           
  0001405620ae: cmovne   rcx, qword ptr [rbp - 0x38]                 
  0001405620b3: add      rax, rcx                                    
  0001405620b6: mov      qword ptr [rsp + 0x30], rcx                 
  0001405620bb: mov      rcx, r12                                    
  0001405620be: mov      qword ptr [rsp + 0x38], rax                 
  0001405620c3: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001405620c8: cmp      dword ptr [rip + 0x3a30019], 0                ; 0x143f920e8 DAT_143f920e8 (.bss)
  0001405620cf: je       0x140562168                                 
  0001405620d5: lea      rcx, [rbp - 0x40]                           
  0001405620d9: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  0001405620de: lea      rax, [rip + 0x2564303]                        ; 0x142ac63e8 "<LoadGameTime>"
  0001405620e5: mov      qword ptr [rsp + 0x30], rax                 
  0001405620ea: lea      rdx, [rsp + 0x30]                           
  0001405620ef: lea      rax, [rip + 0x2564300]                        ; 0x142ac63f6 .rdata 0x142ac63f6 (u32=0x68540000, f32=4.0046e+24, f64=6.5617e+199)
  0001405620f6: lea      rcx, [rbp - 0x40]                           
  0001405620fa: mov      qword ptr [rsp + 0x38], rax                 
  0001405620ff: call     0x140135540                                   ; FUN_140135540 (50B)
  000140562104: lea      rcx, [rbp - 0x40]                           
  000140562108: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  00014056210d: mov      r8d, r15d                                   
  000140562110: sub      r8d, eax                                    
  000140562113: test     r8d, r8d                                    
  000140562116: jle      0x140562123                                 
  000140562118: mov      dl, 0x20                                    
  00014056211a: lea      rcx, [rbp - 0x40]                           
  00014056211e: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140562123: lea      rdx, [rip + 0x3a2ffbe]                        ; 0x143f920e8 DAT_143f920e8 (.bss)
  00014056212a: lea      rcx, [rbp - 0x40]                           
  00014056212e: call     0x14013a100                                 
  000140562133: mov      edx, dword ptr [rbp - 0x40]                 
  000140562136: lea      rcx, [rbp - 0x38]                           
  00014056213a: mov      eax, dword ptr [rbp - 0x3c]                 
  00014056213d: mov      r8b, 1                                      
  000140562140: shr      edx, 2                                      
  000140562143: shr      eax, 1                                      
  000140562145: test     al, 1                                       
  000140562147: mov      eax, edx                                    
  000140562149: lea      rdx, [rsp + 0x30]                           
  00014056214e: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140562153: add      rax, rcx                                    
  000140562156: mov      qword ptr [rsp + 0x30], rcx                 
  00014056215b: mov      rcx, r12                                    
  00014056215e: mov      qword ptr [rsp + 0x38], rax                 
  000140562163: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140562168: call     0x140577df0                                 
  00014056216d: mov      rsi, rax                                    
  000140562170: test     rax, rax                                    
  000140562173: je       0x140562430                                 
  000140562179: lea      rcx, [rbp - 0x40]                           
  00014056217d: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140562182: lea      rax, [rip + 0x256426f]                        ; 0x142ac63f8 "ThinkingUnit"
  000140562189: mov      qword ptr [rsp + 0x30], rax                 
  00014056218e: lea      rdx, [rsp + 0x30]                           
  000140562193: lea      rax, [rip + 0x256426a]                        ; 0x142ac6404 .rdata 0x142ac6404 (u32=0x0, f32=0, f64=1.7509e-310)
  00014056219a: lea      rcx, [rbp - 0x40]                           
  00014056219e: mov      qword ptr [rsp + 0x38], rax                 
  0001405621a3: call     0x140135540                                   ; FUN_140135540 (50B)
  0001405621a8: lea      rcx, [rbp - 0x40]                           
  0001405621ac: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  0001405621b1: sub      r15d, eax                                   
  0001405621b4: test     r15d, r15d                                  
  0001405621b7: jle      0x1405621c7                                 
  0001405621b9: mov      r8d, r15d                                   
  0001405621bc: lea      rcx, [rbp - 0x40]                           
  0001405621c0: mov      dl, 0x20                                    
  0001405621c2: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  0001405621c7: mov      edi, dword ptr [rsi]                        
  0001405621c9: lea      rcx, [rbp - 0x40]                           
  0001405621cd: mov      edx, edi                                    
  0001405621cf: shr      edx, 0x12                                   
  0001405621d2: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  0001405621d7: mov      rbx, rax                                    
  0001405621da: mov      byte ptr [rbp + 0x1080], 0x23               
  0001405621e1: lea      rax, [rbp + 0x1080]                         
  0001405621e8: mov      rcx, rbx                                    
  0001405621eb: mov      qword ptr [rsp + 0x30], rax                 
  0001405621f0: lea      rdx, [rsp + 0x30]                           
  0001405621f5: lea      rax, [rbp + 0x1081]                         
  0001405621fc: mov      qword ptr [rsp + 0x38], rax                 
  000140562201: call     0x140135540                                   ; FUN_140135540 (50B)
  000140562206: and      edi, 0x3ffff                                
  00014056220c: mov      rcx, rbx                                    
  00014056220f: mov      edx, edi                                    
  000140562211: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000140562216: lea      r15, [rip + 0x25641eb]                        ; 0x142ac6408 .rdata 0x142ac6408 (u32=0x203b, f32=1.1562e-41, f64=4.0765e-320)
  00014056221d: mov      rcx, rax                                    
  000140562220: lea      rdi, [rip + 0x25641e3]                        ; 0x142ac640a .rdata 0x142ac640a (u32=0x0, f32=0, f64=5.3864e+213)
  000140562227: mov      qword ptr [rsp + 0x68], r15                 
  00014056222c: lea      rdx, [rsp + 0x68]                           
  000140562231: mov      qword ptr [rsp + 0x70], rdi                 
  000140562236: mov      rbx, rax                                    
  000140562239: call     0x140135540                                   ; FUN_140135540 (50B)
  00014056223e: movzx    ecx, byte ptr [rsi + 0x32]                  
  000140562242: lea      rdx, [rsp + 0x60]                           
  000140562247: and      ecx, 1                                      
  00014056224a: inc      rcx                                         
  00014056224d: lea      rcx, [rsi + rcx*8]                          
  000140562251: call     0x142380b90                                   ; FUN_142380b90 (59B)
  000140562256: lea      rdx, [rsp + 0x60]                           
  00014056225b: mov      rcx, rbx                                    
  00014056225e: call     0x1401f4e60                                   ; FUN_1401f4e60 (97B)
  000140562263: lea      rdx, [rsp + 0x30]                           
  000140562268: mov      qword ptr [rsp + 0x30], r15                 
  00014056226d: mov      rcx, rax                                    
  000140562270: mov      qword ptr [rsp + 0x38], rdi                 
  000140562275: mov      rbx, rax                                    
  000140562278: call     0x140135540                                   ; FUN_140135540 (50B)
  00014056227d: movzx    edx, byte ptr [rsi + 0x44]                  
  000140562281: mov      rcx, rbx                                    
  000140562284: call     0x140134e90                                   ; FUN_140134e90 (126B)
  000140562289: lea      rdx, [rsp + 0x30]                           
  00014056228e: mov      qword ptr [rsp + 0x30], r15                 
  000140562293: mov      rcx, rax                                    
  000140562296: mov      qword ptr [rsp + 0x38], rdi                 
  00014056229b: mov      rbx, rax                                    
  00014056229e: call     0x140135540                                   ; FUN_140135540 (50B)
  0001405622a3: movzx    edx, byte ptr [rsi + 0x58]                  
  0001405622a7: mov      rcx, rbx                                    
  0001405622aa: call     0x140134e90                                   ; FUN_140134e90 (126B)
  0001405622af: lea      rdx, [rsp + 0x30]                           
  0001405622b4: mov      qword ptr [rsp + 0x30], r15                 
  0001405622b9: mov      rcx, rax                                    
  0001405622bc: mov      qword ptr [rsp + 0x38], rdi                 
  0001405622c1: mov      rbx, rax                                    
  0001405622c4: call     0x140135540                                   ; FUN_140135540 (50B)
  0001405622c9: mov      ecx, dword ptr [rip + 0x3a2d1d1]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001405622cf: lea      rdx, [rsi + 0x110]                          
  0001405622d6: xor      eax, eax                                    
  0001405622d8: mov      qword ptr [rbp + 0x1088], rax               
  0001405622df: cmp      ecx, 0xf                                    
  0001405622e2: ja       0x1405623ec                                 
  0001405622e8: lea      r8, [rip - 0x5622ef]                          ; 0x140000000 
  0001405622ef: mov      eax, dword ptr [r8 + rcx*4 + 0x562bec]      
  0001405622f7: add      rax, r8                                     
  0001405622fa: jmp      rax                                         
  0001405622fc: lea      rcx, [rbp + 0x1088]                         
  000140562303: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001405623ec: lea      rdx, [rbp + 0x1088]                         
  0001405623f3: mov      rcx, rbx                                    
  0001405623f6: call     0x140139a60                                   ; FUN_140139a60 (82B)
  0001405623fb: mov      edx, dword ptr [rbp - 0x40]                 
  0001405623fe: lea      rcx, [rbp - 0x38]                           
  000140562402: mov      eax, dword ptr [rbp - 0x3c]                 
  000140562405: mov      r8b, 1                                      
  000140562408: shr      edx, 2                                      
  00014056240b: shr      eax, 1                                      
  00014056240d: test     al, 1                                       
  00014056240f: mov      eax, edx                                    
  000140562411: lea      rdx, [rsp + 0x30]                           
  000140562416: cmovne   rcx, qword ptr [rbp - 0x38]                 
  00014056241b: add      rax, rcx                                    
  00014056241e: mov      qword ptr [rsp + 0x30], rcx                 
  000140562423: mov      rcx, r12                                    
  000140562426: mov      qword ptr [rsp + 0x38], rax                 
  00014056242b: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140562430: lea      rax, [rip + 0x254ee92]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  000140562437: mov      r8b, 1                                      
  00014056243a: lea      rdx, [rsp + 0x30]                           
  00014056243f: mov      qword ptr [rsp + 0x30], rax                 
  000140562444: mov      rcx, r12                                    
  000140562447: mov      qword ptr [rsp + 0x38], rax                 
  00014056244c: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140562451: mov      rcx, r12                                    
  000140562454: call     0x140157430                                   ; FUN_140157430 (89B)
  000140562459: mov      rax, qword ptr [rip + 0x55315e8]              ; 0x145a93a48 DAT_145a93a48 (.bss)
  000140562460: mov      edx, dword ptr [rip + 0x55315e6]              ; 0x145a93a4c DAT_145a93a4c (.bss)
  000140562466: mov      r9d, dword ptr [rip + 0x394bf8f]              ; 0x143eae3fc DAT_143eae3fc (.bss)
  00014056246d: mov      r10d, dword ptr [rip + 0x394b2a0]             ; 0x143ead714 DAT_143ead714 (.bss)
  000140562474: test     r14b, r14b                                  
  000140562477: je       0x140562bbb                                 
  00014056247d: sub      eax, r9d                                    
  000140562480: not      edx                                         
  000140562482: add      edx, r10d                                   
  000140562485: mov      dword ptr [rbp + 0x1088], eax               
  00014056248b: mov      dword ptr [rbp + 0x108c], edx               
  000140562491: cmp      qword ptr [rbp + 0x1088], 0                 
  000140562499: je       0x140562bbb                                 
  00014056249f: lea      rax, [rip + 0x2563f6a]                        ; 0x142ac6410 "Players:"
  0001405624a6: xor      edi, edi                                    
  0001405624a8: mov      qword ptr [rbp + 0x3d0], rax                
  0001405624af: lea      rcx, [rbp - 0x40]                           
  0001405624b3: lea      rax, [rip + 0x2563f5e]                        ; 0x142ac6418 .rdata 0x142ac6418 (u32=0x0, f32=0, f64=0)
  0001405624ba: mov      qword ptr [rbp + 0x3d8], rax                
  0001405624c1: lea      esi, [r13 + 2]                              
  0001405624c5: lea      rax, [rip + 0x2563f54]                        ; 0x142ac6420 "OriginalToon"
  0001405624cc: mov      qword ptr [rbp + 0x3e0], rax                
  0001405624d3: lea      rax, [rip + 0x2563f52]                        ; 0x142ac642c .rdata 0x142ac642c (u32=0x0, f32=0, f64=1.9693e+243)
  0001405624da: mov      qword ptr [rbp + 0x3e8], rax                
  0001405624e1: lea      rax, [rip + 0x2563f48]                        ; 0x142ac6430 "CurrentToon"
  0001405624e8: mov      qword ptr [rbp + 0x3f0], rax                
  0001405624ef: lea      rax, [rip + 0x2563f45]                        ; 0x142ac643b .rdata 0x142ac643b (u32=0x61655400, f32=2.644e+20, f64=2.321e-312)
  0001405624f6: mov      qword ptr [rbp + 0x3f8], rax                
  0001405624fd: lea      rax, [rip + 0x2563dc4]                        ; 0x142ac62c8 "Name"
  000140562504: mov      qword ptr [rbp + 0x400], rax                
  00014056250b: lea      rax, [rip + 0x2563dba]                        ; 0x142ac62cc .rdata 0x142ac62cc (u32=0x0, f32=0, f64=9.2006e+170)
  000140562512: mov      qword ptr [rbp + 0x408], rax                
  000140562519: lea      rax, [rip + 0x2554b08]                        ; 0x142ab7028 "Type"
  000140562520: mov      qword ptr [rbp + 0x410], rax                
  000140562527: lea      rax, [rip + 0x2554afe]                        ; 0x142ab702c .rdata 0x142ab702c (u32=0x0, f32=0, f64=1.4877e+195)
  00014056252e: mov      qword ptr [rbp + 0x418], rax                
  000140562535: lea      rax, [rip + 0x2563f00]                        ; 0x142ac643c "Team"
  00014056253c: mov      qword ptr [rbp + 0x420], rax                
  000140562543: lea      rax, [rip + 0x2563ef6]                        ; 0x142ac6440 .rdata 0x142ac6440 (u32=0x0, f32=0, f64=0)
  00014056254a: mov      qword ptr [rbp + 0x428], rax                
  000140562551: lea      rax, [rip + 0x255d0fc]                        ; 0x142abf654 "Hero"
  000140562558: mov      qword ptr [rbp + 0x430], rax                
  00014056255f: lea      rax, [rip + 0x255d0f2]                        ; 0x142abf658 .rdata 0x142abf658 (u32=0x0, f32=0, f64=0)
  000140562566: mov      qword ptr [rbp + 0x438], rax                
  00014056256d: lea      rax, [rip + 0x255d1d0]                        ; 0x142abf744 "Race"
  000140562574: mov      qword ptr [rbp + 0x440], rax                
  00014056257b: lea      rax, [rip + 0x255d1c6]                        ; 0x142abf748 .rdata 0x142abf748 (u32=0x0, f32=0, f64=0)
  000140562582: mov      qword ptr [rbp + 0x448], rax                
  000140562589: lea      rax, [rip + 0x255d138]                        ; 0x142abf6c8 "Location"
  000140562590: mov      qword ptr [rbp + 0x450], rax                
  000140562597: lea      rax, [rip + 0x255d132]                        ; 0x142abf6d0 .rdata 0x142abf6d0 (u32=0x0, f32=0, f64=7.2021e+252)
  00014056259e: mov      qword ptr [rbp + 0x458], rax                
  0001405625a5: lea      rax, [rip + 0x2563e9c]                        ; 0x142ac6448 "Handicap"
  0001405625ac: mov      qword ptr [rbp + 0x460], rax                
  0001405625b3: lea      rax, [rip + 0x2563e96]                        ; 0x142ac6450 .rdata 0x142ac6450 (u32=0x0, f32=0, f64=5.8246e+257)
  0001405625ba: mov      qword ptr [rbp + 0x468], rax                
  0001405625c1: lea      rax, [rip + 0x2563e8c]                        ; 0x142ac6454 "Result"
  0001405625c8: mov      qword ptr [rbp + 0x470], rax                
  0001405625cf: lea      rax, [rip + 0x2563e84]                        ; 0x142ac645a .rdata 0x142ac645a (u32=0x0, f32=0, f64=5.3864e+213)
  0001405625d6: mov      qword ptr [rbp + 0x478], rax                
  0001405625dd: lea      rax, [rip + 0x2563e7c]                        ; 0x142ac6460 "Platform"
  0001405625e4: mov      qword ptr [rbp + 0x480], rax                
  0001405625eb: lea      rax, [rip + 0x2563e76]                        ; 0x142ac6468 .rdata 0x142ac6468 (u32=0x0, f32=0, f64=8.6244e-307)
  0001405625f2: mov      qword ptr [rbp + 0x488], rax                
  0001405625f9: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  0001405625fe: lea      rbx, [rbp + 0x3d0]                          
  000140562605: lea      r14d, [rdi + 0xc]                           
  000140562609: nop      dword ptr [rax]                             
  000140562610: mov      rdx, rbx                                    
  000140562613: lea      rcx, [rbp - 0x40]                           
  000140562617: call     0x140135540                                   ; FUN_140135540 (50B)
  00014056261c: lea      rcx, [rbp - 0x40]                           
  000140562620: add      edi, esi                                    
  000140562622: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140562627: mov      r8d, edi                                    
  00014056262a: sub      r8d, eax                                    
  00014056262d: test     r8d, r8d                                    
  000140562630: jle      0x14056263d                                 
  000140562632: mov      dl, 0x20                                    
  000140562634: lea      rcx, [rbp - 0x40]                           
  000140562638: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  00014056263d: add      rbx, 0x10                                   
  000140562641: sub      r14, 1                                      
  000140562645: jne      0x140562610                                 
  000140562647: mov      edx, dword ptr [rbp - 0x40]                 
  00014056264a: lea      rcx, [rbp - 0x38]                           
  00014056264e: mov      eax, dword ptr [rbp - 0x3c]                 
  000140562651: mov      r8b, 1                                      
  000140562654: shr      edx, 2                                      
  000140562657: shr      eax, 1                                      
  000140562659: test     al, 1                                       
  00014056265b: mov      eax, edx                                    
  00014056265d: lea      rdx, [rsp + 0x30]                           
  000140562662: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140562667: add      rax, rcx                                    
  00014056266a: mov      qword ptr [rsp + 0x30], rcx                 
  00014056266f: mov      rcx, r12                                    
  000140562672: mov      qword ptr [rsp + 0x38], rax                 
  000140562677: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  00014056267c: call     0x1406299b0                                 
  000140562681: mov      r13, rax                                    
  000140562684: mov      rdx, r13                                    
  000140562687: movzx    ecx, r14b                                   
  00014056268b: call     0x140629760                                   ; FUN_140629760 (580B)
  000140562690: mov      rbx, rax                                    
  000140562693: test     rax, rax                                    
  000140562696: je       0x1405629a7                                 
  00014056269c: cmp      byte ptr [rax + 5], 0                       
  0001405626a0: je       0x1405629a7                                 
  0001405626a6: lea      rcx, [rbp - 0x40]                           
  0001405626aa: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  0001405626af: movzx    edx, byte ptr [rbx + 0x8ae]                 
  0001405626b6: lea      rcx, [rbp - 0x40]                           
  0001405626ba: call     0x140134e90                                   ; FUN_140134e90 (126B)
  0001405626bf: mov      rcx, rax                                    
  0001405626c2: mov      rdi, rax                                    
  0001405626c5: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  0001405626ca: mov      r8d, esi                                    
  0001405626cd: sub      r8d, eax                                    
  0001405626d0: test     r8d, r8d                                    
  0001405626d3: jle      0x1405626df                                 
  0001405626d5: mov      dl, 0x20                                    
  0001405626d7: mov      rcx, rdi                                    
  0001405626da: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  0001405626df: mov      rcx, rbx                                    
  0001405626e2: call     0x1406394f0                                 
  0001405626e7: mov      edx, dword ptr [rax]                        
  0001405626e9: lea      rcx, [rax + 8]                              
  0001405626ed: mov      eax, dword ptr [rax + 4]                    
  0001405626f0: shr      eax, 1                                      
  0001405626f2: shr      edx, 2                                      
  0001405626f5: test     al, 1                                       
  0001405626f7: je       0x1405626fc                                 
  0001405626f9: mov      rcx, qword ptr [rcx]                        
  0001405626fc: mov      eax, edx                                    
  0001405626fe: lea      rdx, [rsp + 0x30]                           
  000140562703: add      rax, rcx                                    
  000140562706: mov      qword ptr [rsp + 0x30], rcx                 
  00014056270b: lea      rcx, [rbp - 0x40]                           
  00014056270f: mov      qword ptr [rsp + 0x38], rax                 
  000140562714: call     0x140135540                                   ; FUN_140135540 (50B)
  000140562719: lea      rcx, [rbp - 0x40]                           
  00014056271d: lea      edi, [rsi + rsi]                            
  000140562720: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140562725: mov      r8d, edi                                    
  000140562728: sub      r8d, eax                                    
  00014056272b: test     r8d, r8d                                    
  00014056272e: jle      0x14056273b                                 
  000140562730: mov      dl, 0x20                                    
  000140562732: lea      rcx, [rbp - 0x40]                           
  000140562736: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  00014056273b: movsx    eax, byte ptr [rbx + 5]                     
  00014056273f: lea      rdx, [rbp + 0x1080]                         
  000140562746: lea      rcx, [rbp - 0x40]                           
  00014056274a: mov      dword ptr [rbp + 0x1080], eax               
  000140562750: call     0x1404fa6e0                                   ; FUN_1404fa6e0 (35B)
  000140562755: mov      rcx, rax                                    
  000140562758: mov      r15, rax                                    
  00014056275b: add      edi, esi                                    
  00014056275d: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140562762: mov      r8d, edi                                    
  000140562765: sub      r8d, eax                                    
  000140562768: test     r8d, r8d                                    
  00014056276b: jle      0x140562777                                 
  00014056276d: mov      dl, 0x20                                    
  00014056276f: mov      rcx, r15                                    
  000140562772: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140562777: movzx    edx, byte ptr [rbx + 4]                     
  00014056277b: lea      rcx, [rbp - 0x40]                           
  00014056277f: call     0x140134e90                                   ; FUN_140134e90 (126B)
  000140562784: mov      rcx, rax                                    
  000140562787: mov      r15, rax                                    
  00014056278a: add      edi, esi                                    
  00014056278c: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140562791: mov      r8d, edi                                    
  000140562794: sub      r8d, eax                                    
  000140562797: test     r8d, r8d                                    
  00014056279a: jle      0x1405627a6                                 
  00014056279c: mov      dl, 0x20                                    
  00014056279e: mov      rcx, r15                                    
  0001405627a1: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  0001405627a6: lea      rdx, [rbx + 0x908]                          
  0001405627ad: lea      rcx, [rbp - 0x40]                           
  0001405627b1: call     0x1401f3a40                                   ; FUN_1401f3a40 (97B)
  0001405627b6: mov      rcx, rax                                    
  0001405627b9: mov      r15, rax                                    
  0001405627bc: add      edi, esi                                    
  0001405627be: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  0001405627c3: mov      r8d, edi                                    
  0001405627c6: sub      r8d, eax                                    
  0001405627c9: test     r8d, r8d                                    
  0001405627cc: jle      0x1405627d8                                 
  0001405627ce: mov      dl, 0x20                                    
  0001405627d0: mov      rcx, r15                                    
  0001405627d3: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  0001405627d8: lea      rdx, [rbx + 0x900]                          
  0001405627df: lea      rcx, [rbp - 0x40]                           
  0001405627e3: call     0x1401f4220                                   ; FUN_1401f4220 (97B)
  0001405627e8: mov      rcx, rax                                    
  0001405627eb: mov      r15, rax                                    
  0001405627ee: add      edi, esi                                    
  0001405627f0: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  0001405627f5: mov      r8d, edi                                    
  0001405627f8: sub      r8d, eax                                    
  0001405627fb: test     r8d, r8d                                    
  0001405627fe: jle      0x14056280a                                 
  000140562800: mov      dl, 0x20                                    
  000140562802: mov      rcx, r15                                    
  000140562805: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  00014056280a: xor      eax, eax                                    
  00014056280c: lea      rdx, [rbp + 0x1088]                         
  000140562813: mov      qword ptr [rbp + 0x1088], rax               
  00014056281a: xor      r8d, r8d                                    
  00014056281d: movzx    ecx, byte ptr [rbx + 0x8ae]                 
  000140562824: add      edi, esi                                    
  000140562826: call     0x1406d35e0                                 
  00014056282b: lea      rcx, [rbp - 0x40]                           
  00014056282f: test     al, al                                      
  000140562831: je       0x14056285a                                 
  000140562833: lea      rdx, [rbp + 0x1088]                         
  00014056283a: call     0x140139a60                                   ; FUN_140139a60 (82B)
  00014056283f: mov      rcx, rax                                    
  000140562842: mov      r15, rax                                    
  000140562845: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  00014056284a: mov      r8d, edi                                    
  00014056284d: sub      r8d, eax                                    
  000140562850: test     r8d, r8d                                    
  000140562853: jle      0x140562875                                 
  000140562855: mov      rcx, r15                                    
  000140562858: jmp      0x14056286e                                 
  00014056285a: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  00014056285f: mov      r8d, edi                                    
  000140562862: sub      r8d, eax                                    
  000140562865: test     r8d, r8d                                    
  000140562868: jle      0x140562875                                 
  00014056286a: lea      rcx, [rbp - 0x40]                           
  00014056286e: mov      dl, 0x20                                    
  000140562870: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140562875: movzx    ecx, byte ptr [rbx + 0x8ae]                 
  00014056287c: call     0x1406360a0                                 
  000140562881: mov      edx, eax                                    
  000140562883: lea      rcx, [rbp - 0x40]                           
  000140562887: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  00014056288c: mov      rcx, rax                                    
  00014056288f: mov      r15, rax                                    
  000140562892: add      edi, esi                                    
  000140562894: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000140562899: mov      r8d, edi                                    
  00014056289c: sub      r8d, eax                                    
  00014056289f: test     r8d, r8d                                    
  0001405628a2: jle      0x1405628ae                                 
  0001405628a4: mov      dl, 0x20                                    
  0001405628a6: mov      rcx, r15                                    
  0001405628a9: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  0001405628ae: movsx    eax, byte ptr [rbx + 6]                     
  0001405628b2: lea      rdx, [rbp + 0x1080]                         
  0001405628b9: lea      rcx, [rbp - 0x40]                           
  0001405628bd: mov      dword ptr [rbp + 0x1080], eax               
  0001405628c3: call     0x1404fa560                                   ; FUN_1404fa560 (35B)
  0001405628c8: mov      rcx, rax                                    
  0001405628cb: mov      rbx, rax                                    
  0001405628ce: add      edi, esi                                    
  0001405628d0: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  0001405628d5: mov      r8d, edi                                    
  0001405628d8: sub      r8d, eax                                    
  0001405628db: test     r8d, r8d                                    
  0001405628de: jle      0x1405628ea                                 
  0001405628e0: mov      dl, 0x20                                    
  0001405628e2: mov      rcx, rbx                                    
  0001405628e5: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  0001405628ea: mov      eax, dword ptr [rip + 0x3a303c8]              ; 0x143f92cb8 DAT_143f92cb8 (.bss)
  0001405628f0: lea      rdx, [rip + 0x2563b79]                        ; 0x142ac6470 .rdata 0x142ac6470 (u32=0x4350, f32=2.4147e-41, f64=8.5137e-320)
  0001405628f7: xor      eax, dword ptr [rip + 0x394947b]              ; 0x143eabd78 DAT_143eabd78 (.bss)
  0001405628fd: mov      dword ptr [rsp + 0x60], eax                 
  000140562901: mov      eax, dword ptr [rip + 0x3a303b5]              ; 0x143f92cbc DAT_143f92cbc (.bss)
  000140562907: sub      eax, dword ptr [rip + 0x394ba83]              ; 0x143eae390 DAT_143eae390 (.bss)
  00014056290d: not      eax                                         
  00014056290f: mov      dword ptr [rsp + 0x64], eax                 
  000140562913: mov      rax, qword ptr [rsp + 0x60]                 
  000140562918: mov      ecx, dword ptr [rax + 0x34]                 
  00014056291b: lea      rax, [rip + 0x2563b4a]                        ; 0x142ac646c "Mac"
  000140562922: bt       ecx, r14d                                   
  000140562926: cmovb    rdx, rax                                    
  00014056292a: mov      rax, 0xffffffffffffffff                     
  000140562931: mov      qword ptr [rsp + 0x68], rdx                 
  000140562936: inc      rax                                         
  000140562939: cmp      byte ptr [rdx + rax], 0                     
  00014056293d: jne      0x140562936                                 
  00014056293f: add      rax, rdx                                    
  000140562942: lea      rcx, [rbp - 0x40]                           
  000140562946: lea      rdx, [rsp + 0x68]                           
  00014056294b: mov      qword ptr [rsp + 0x70], rax                 
  000140562950: call     0x140135540                                   ; FUN_140135540 (50B)
  000140562955: lea      rcx, [rbp - 0x40]                           
  000140562959: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  00014056295e: lea      r8d, [rsi + rdi]                            
  000140562962: sub      r8d, eax                                    
  000140562965: test     r8d, r8d                                    
  000140562968: jle      0x140562975                                 
  00014056296a: mov      dl, 0x20                                    
  00014056296c: lea      rcx, [rbp - 0x40]                           
  000140562970: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000140562975: mov      edx, dword ptr [rbp - 0x40]                 
  000140562978: lea      rcx, [rbp - 0x38]                           
  00014056297c: mov      eax, dword ptr [rbp - 0x3c]                 
  00014056297f: mov      r8b, 1                                      
  000140562982: shr      edx, 2                                      
  000140562985: shr      eax, 1                                      
  000140562987: test     al, 1                                       
  000140562989: mov      eax, edx                                    
  00014056298b: lea      rdx, [rbp - 0x68]                           
  00014056298f: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140562994: add      rax, rcx                                    
  000140562997: mov      qword ptr [rbp - 0x68], rcx                 
  00014056299b: mov      rcx, r12                                    
  00014056299e: mov      qword ptr [rbp - 0x60], rax                 
  0001405629a2: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001405629a7: inc      r14d                                        
  0001405629aa: cmp      r14d, 0x10                                  
  0001405629ae: jb       0x140562684                                 
  0001405629b4: lea      rdi, [rip + 0x254e90e]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  0001405629bb: mov      r8b, 1                                      
  0001405629be: lea      rdx, [rsp + 0x30]                           
  0001405629c3: mov      qword ptr [rsp + 0x30], rdi                 
  0001405629c8: mov      rcx, r12                                    
  0001405629cb: mov      qword ptr [rsp + 0x38], rdi                 
  0001405629d0: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001405629d5: mov      rcx, r12                                    
  0001405629d8: call     0x140157430                                   ; FUN_140157430 (89B)
  0001405629dd: lea      rcx, [rbp - 0x40]                           
  0001405629e1: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  0001405629e6: lea      rax, [rip + 0x2563a8b]                        ; 0x142ac6478 "ClientDebugFlags: "
  0001405629ed: mov      qword ptr [rsp + 0x30], rax                 
  0001405629f2: lea      rdx, [rsp + 0x30]                           
  0001405629f7: lea      rax, [rip + 0x2563a8c]                        ; 0x142ac648a .rdata 0x142ac648a (u32=0x0, f32=0, f64=4.042e+160)
  0001405629fe: lea      rcx, [rbp - 0x40]                           
  000140562a02: mov      qword ptr [rsp + 0x38], rax                 
  000140562a07: call     0x140135540                                   ; FUN_140135540 (50B)
  000140562a0c: mov      eax, dword ptr [rip + 0x5531036]              ; 0x145a93a48 DAT_145a93a48 (.bss)
  000140562a12: sub      eax, dword ptr [rip + 0x394b9e4]              ; 0x143eae3fc DAT_143eae3fc (.bss)
  000140562a18: mov      dword ptr [rbp + 0x1088], eax               
  000140562a1e: mov      eax, dword ptr [rip + 0x5531028]              ; 0x145a93a4c DAT_145a93a4c (.bss)
  000140562a24: not      eax                                         
  000140562a26: add      eax, dword ptr [rip + 0x394ace8]              ; 0x143ead714 DAT_143ead714 (.bss)
  000140562a2c: mov      dword ptr [rbp + 0x108c], eax               
  000140562a32: mov      rcx, qword ptr [rbp + 0x1088]               
  000140562a39: mov      rax, qword ptr [rcx]                        
  000140562a3c: call     qword ptr [rax + 0x1c0]                     
  000140562a42: lea      rcx, [rbp - 0x40]                           
  000140562a46: mov      rdx, qword ptr [rax + 0x8538]               
  000140562a4d: call     0x140135460                                   ; FUN_140135460 (127B)
  000140562a52: mov      edx, dword ptr [rbp - 0x40]                 
  000140562a55: lea      rcx, [rbp - 0x38]                           
  000140562a59: mov      eax, dword ptr [rbp - 0x3c]                 
  000140562a5c: mov      r8b, 1                                      
  000140562a5f: shr      edx, 2                                      
  000140562a62: shr      eax, 1                                      
  000140562a64: test     al, 1                                       
  000140562a66: mov      eax, edx                                    
  000140562a68: lea      rdx, [rsp + 0x30]                           
  000140562a6d: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140562a72: add      rax, rcx                                    
  000140562a75: mov      qword ptr [rsp + 0x30], rcx                 
  000140562a7a: mov      rcx, r12                                    
  000140562a7d: mov      qword ptr [rsp + 0x38], rax                 
  000140562a82: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140562a87: mov      r8b, 1                                      
  000140562a8a: mov      qword ptr [rsp + 0x30], rdi                 
  000140562a8f: lea      rdx, [rsp + 0x30]                           
  000140562a94: mov      qword ptr [rsp + 0x38], rdi                 
  000140562a99: mov      rcx, r12                                    
  000140562a9c: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140562aa1: mov      rcx, r12                                    
  000140562aa4: call     0x140157430                                   ; FUN_140157430 (89B)
  000140562aa9: xor      eax, eax                                    
  000140562aab: mov      dword ptr [rsp + 0x50], 1                   
  000140562ab3: lea      rcx, [rsp + 0x50]                           
  000140562ab8: mov      dword ptr [rsp + 0x5c], eax                 
  000140562abc: mov      qword ptr [rsp + 0x54], 0x21                
  000140562ac5: call     0x142363640                                   ; FUN_142363640 (98B)
  000140562aca: test     al, al                                      
  000140562acc: je       0x140562b07                                 
  000140562ace: mov      edx, dword ptr [rsp + 0x50]                 
  000140562ad2: lea      rcx, [rsp + 0x58]                           
  000140562ad7: mov      eax, dword ptr [rsp + 0x54]                 
  000140562adb: mov      r8b, 1                                      
  000140562ade: shr      edx, 2                                      
  000140562ae1: shr      eax, 1                                      
  000140562ae3: test     al, 1                                       
  000140562ae5: mov      eax, edx                                    
  000140562ae7: lea      rdx, [rsp + 0x30]                           
  000140562aec: cmovne   rcx, qword ptr [rsp + 0x58]                 
  000140562af2: add      rax, rcx                                    
  000140562af5: mov      qword ptr [rsp + 0x30], rcx                 
  000140562afa: mov      rcx, r12                                    
  000140562afd: mov      qword ptr [rsp + 0x38], rax                 
  000140562b02: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140562b07: call     0x142367730                                 
  000140562b0c: mov      ebx, eax                                    
  000140562b0e: test     eax, eax                                    
  000140562b10: je       0x140562b81                                 
  000140562b12: lea      rcx, [rbp - 0x40]                           
  000140562b16: call     0x140135aa0                                   ; FUN_140135aa0 (37B)
  000140562b1b: lea      rax, [rip + 0x256396e]                        ; 0x142ac6490 "Galaxy Ref Overflow: "
  000140562b22: mov      qword ptr [rsp + 0x30], rax                 
  000140562b27: lea      rdx, [rsp + 0x30]                           
  000140562b2c: lea      rax, [rip + 0x2563972]                        ; 0x142ac64a5 .rdata 0x142ac64a5 (u32=0x47000000, f32=32768, f64=2.3996e+103)
  000140562b33: lea      rcx, [rbp - 0x40]                           
  000140562b37: mov      qword ptr [rsp + 0x38], rax                 
  000140562b3c: call     0x140135540                                   ; FUN_140135540 (50B)
  000140562b41: mov      edx, ebx                                    
  000140562b43: lea      rcx, [rbp - 0x40]                           
  000140562b47: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000140562b4c: mov      edx, dword ptr [rbp - 0x40]                 
  000140562b4f: lea      rcx, [rbp - 0x38]                           
  000140562b53: mov      eax, dword ptr [rbp - 0x3c]                 
  000140562b56: mov      r8b, 1                                      
  000140562b59: shr      edx, 2                                      
  000140562b5c: shr      eax, 1                                      
  000140562b5e: test     al, 1                                       
  000140562b60: mov      eax, edx                                    
  000140562b62: lea      rdx, [rsp + 0x30]                           
  000140562b67: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000140562b6c: add      rax, rcx                                    
  000140562b6f: mov      qword ptr [rsp + 0x30], rcx                 
  000140562b74: mov      rcx, r12                                    
  000140562b77: mov      qword ptr [rsp + 0x38], rax                 
  000140562b7c: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140562b81: mov      eax, dword ptr [rsp + 0x54]                 
  000140562b85: test     al, 2                                       
  000140562b87: je       0x140562b99                                 
  000140562b89: test     al, 1                                       
  000140562b8b: je       0x140562b99                                 
  000140562b8d: mov      rcx, qword ptr [rsp + 0x58]                 
  000140562b92: xor      edx, edx                                    
  000140562b94: call     0x140133800                                   ; FUN_140133800 (39B)
  000140562b99: mov      r8b, 1                                      
  000140562b9c: mov      qword ptr [rsp + 0x30], rdi                 
  000140562ba1: lea      rdx, [rsp + 0x30]                           
  000140562ba6: mov      qword ptr [rsp + 0x38], rdi                 
  000140562bab: mov      rcx, r12                                    
  000140562bae: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000140562bb3: mov      rcx, r12                                    
  000140562bb6: call     0x140157430                                   ; FUN_140157430 (89B)
  000140562bbb: mov      eax, dword ptr [rbp - 0x3c]                 
  000140562bbe: test     al, 2                                       
  000140562bc0: je       0x140562bd1                                 
  000140562bc2: test     al, 1                                       
  000140562bc4: je       0x140562bd1                                 
  000140562bc6: mov      rcx, qword ptr [rbp - 0x38]                 
  000140562bca: xor      edx, edx                                    
  000140562bcc: call     0x140133800                                   ; FUN_140133800 (39B)
  000140562bd1: mov      rbx, qword ptr [rsp + 0x1170]               
  000140562bd9: add      rsp, 0x1130                                 
  000140562be0: pop      r15                                         
  000140562be2: pop      r14                                         
  000140562be4: pop      r13                                         
  000140562be6: pop      r12                                         
  000140562be8: pop      rdi                                         
  000140562be9: pop      rsi                                         
  000140562bea: pop      rbp                                         
  000140562beb: ret                                                  
  000140562bec: cld                                                  
  000140562bed: and      dl, byte ptr [rsi]                          
  000140562bf0: or       eax, 0x1e005623                             
  000140562bf5: and      edx, dword ptr [rsi]                        

=== FUN_14069fde0 @ 0x14069fde0 [0x14069fde0..0x1406a0136, total=854B, showing=854B] ===
  00014069fde0: mov      qword ptr [rsp + 8], rbx                    
  00014069fde5: mov      qword ptr [rsp + 0x10], rsi                 
  00014069fdea: mov      qword ptr [rsp + 0x18], rdi                 
  00014069fdef: push     rbp                                         
  00014069fdf0: mov      rbp, rsp                                    
  00014069fdf3: sub      rsp, 0x50                                   
  00014069fdf7: mov      r8d, dword ptr [rdx + 0x18]                 
  00014069fdfb: mov      rdi, rdx                                    
  00014069fdfe: mov      rsi, rcx                                    
  00014069fe01: cmp      r8d, 4                                      
  00014069fe05: jb       0x1406a011f                                 
  00014069fe0b: mov      eax, dword ptr [rdi + 0x1c]                 
  00014069fe0e: lea      r10, [rip + 0x2438cab]                        ; 0x142ad8ac0 "charges"
  00014069fe15: shr      eax, 1                                      
  00014069fe17: lea      r9, [rip + 0x2438ca9]                         ; 0x142ad8ac7 .rdata 0x142ad8ac7 (u32=0x61684300, f32=2.6778e+20, f64=7.4828e+247)
  00014069fe1e: shr      r8d, 2                                      
  00014069fe22: add      rdx, 0x20                                   
  00014069fe26: mov      qword ptr [rbp - 0x20], r10                 
  00014069fe2a: mov      qword ptr [rbp - 0x18], r9                  
  00014069fe2e: test     al, 1                                       
  00014069fe30: je       0x14069fe35                                 
  00014069fe32: mov      rdx, qword ptr [rdx]                        
  00014069fe35: mov      ecx, r8d                                    
  00014069fe38: sub      r9d, r10d                                   
  00014069fe3b: add      rcx, rdx                                    
  00014069fe3e: mov      qword ptr [rbp - 0x10], rdx                 
  00014069fe42: mov      qword ptr [rbp - 8], rcx                    
  00014069fe46: sub      ecx, edx                                    
  00014069fe48: cmp      ecx, r9d                                    
  00014069fe4b: jne      0x14069fe77                                 
  00014069fe4d: xor      r8d, r8d                                    
  00014069fe50: lea      rdx, [rbp - 0x20]                           
  00014069fe54: lea      rcx, [rbp - 0x10]                           
  00014069fe58: call     0x140135ba0                                   ; FUN_140135ba0 (142B)
  00014069fe5d: test     eax, eax                                    
  00014069fe5f: jne      0x14069fe77                                 
  00014069fe61: xor      r8d, r8d                                    
  00014069fe64: lea      r9, [rip + 0x2438c5d]                         ; 0x142ad8ac8 "Charges disabled."
  00014069fe6b: lea      rax, [rip + 0x2438c6e]                        ; 0x142ad8ae0 "Charges enabled."
  00014069fe72: jmp      0x1406a0108                                 
  00014069fe77: mov      ecx, dword ptr [rdi + 0x18]                 
  00014069fe7a: lea      r9, [rip + 0x2438c77]                         ; 0x142ad8af8 "checksum"
  00014069fe81: mov      eax, dword ptr [rdi + 0x1c]                 
  00014069fe84: lea      r8, [rip + 0x2438c75]                         ; 0x142ad8b00 .rdata 0x142ad8b00 (u32=0x0, f32=0, f64=0)
  00014069fe8b: shr      ecx, 2                                      
  00014069fe8e: lea      rbx, [rdi + 0x20]                           
  00014069fe92: shr      eax, 1                                      
  00014069fe94: mov      qword ptr [rbp - 0x10], r9                  
  00014069fe98: mov      qword ptr [rbp - 8], r8                     
  00014069fe9c: test     al, 1                                       
  00014069fe9e: je       0x14069fea5                                 
  00014069fea0: mov      rdx, qword ptr [rbx]                        
  00014069fea3: jmp      0x14069fea8                                 
  00014069fea5: mov      rdx, rbx                                    
  00014069fea8: add      rcx, rdx                                    
  00014069feab: mov      qword ptr [rbp - 0x20], rdx                 
  00014069feaf: mov      qword ptr [rbp - 0x18], rcx                 
  00014069feb3: sub      r8d, r9d                                    
  00014069feb6: sub      ecx, edx                                    
  00014069feb8: cmp      ecx, r8d                                    
  00014069febb: jne      0x14069fee8                                 
  00014069febd: xor      r8d, r8d                                    
  00014069fec0: lea      rdx, [rbp - 0x10]                           
  00014069fec4: lea      rcx, [rbp - 0x20]                           
  00014069fec8: call     0x140135ba0                                   ; FUN_140135ba0 (142B)
  00014069fecd: test     eax, eax                                    
  00014069fecf: jne      0x14069fee8                                 
  00014069fed1: lea      r8d, [rax + 1]                              
  00014069fed5: lea      rax, [rip + 0x2438c44]                        ; 0x142ad8b20 "Checksum enabled."
  00014069fedc: lea      r9, [rip + 0x2438c25]                         ; 0x142ad8b08 "Checksum disabled."
  00014069fee3: jmp      0x1406a0108                                 
  00014069fee8: mov      ecx, dword ptr [rdi + 0x18]                 
  00014069feeb: lea      r9, [rip + 0x2438c46]                         ; 0x142ad8b38 "novictory"
  00014069fef2: mov      eax, dword ptr [rdi + 0x1c]                 
  00014069fef5: lea      r8, [rip + 0x2438c45]                         ; 0x142ad8b41 .rdata 0x142ad8b41 (u32=0x0, f32=0, f64=1.8348e+106)
  00014069fefc: shr      ecx, 2                                      
  00014069feff: shr      eax, 1                                      
  00014069ff01: mov      qword ptr [rbp - 0x10], r9                  
  00014069ff05: mov      qword ptr [rbp - 8], r8                     
  00014069ff09: test     al, 1                                       
  00014069ff0b: je       0x14069ff12                                 
  00014069ff0d: mov      rdx, qword ptr [rbx]                        
  00014069ff10: jmp      0x14069ff15                                 
  00014069ff12: mov      rdx, rbx                                    
  00014069ff15: add      rcx, rdx                                    
  00014069ff18: mov      qword ptr [rbp - 0x20], rdx                 
  00014069ff1c: mov      qword ptr [rbp - 0x18], rcx                 
  00014069ff20: sub      r8d, r9d                                    
  00014069ff23: sub      ecx, edx                                    
  00014069ff25: cmp      ecx, r8d                                    
  00014069ff28: jne      0x14069ff55                                 
  00014069ff2a: xor      r8d, r8d                                    
  00014069ff2d: lea      rdx, [rbp - 0x10]                           
  00014069ff31: lea      rcx, [rbp - 0x20]                           
  00014069ff35: call     0x140135ba0                                   ; FUN_140135ba0 (142B)
  00014069ff3a: test     eax, eax                                    
  00014069ff3c: jne      0x14069ff55                                 
  00014069ff3e: lea      r8d, [rax + 0xa]                            
  00014069ff42: lea      rax, [rip + 0x2438c1f]                        ; 0x142ad8b68 "Victory conditions enabled."
  00014069ff49: lea      r9, [rip + 0x2438bf8]                         ; 0x142ad8b48 "Victory conditions disabled."
  00014069ff50: jmp      0x1406a0108                                 
  00014069ff55: call     0x14055c940                                 
  00014069ff5a: test     al, al                                      
  00014069ff5c: je       0x1406a011f                                 
  00014069ff62: mov      ecx, dword ptr [rdi + 0x18]                 
  00014069ff65: lea      r9, [rip + 0x2438c1c]                         ; 0x142ad8b88 "nouncommandable"
  00014069ff6c: mov      eax, dword ptr [rdi + 0x1c]                 
  00014069ff6f: lea      r8, [rip + 0x2438c21]                         ; 0x142ad8b97 .rdata 0x142ad8b97 (u32=0x636e5500, f32=4.3964e+21, f64=2.0686e+161)
  00014069ff76: shr      ecx, 2                                      
  00014069ff79: shr      eax, 1                                      
  00014069ff7b: mov      qword ptr [rbp - 0x10], r9                  
  00014069ff7f: mov      qword ptr [rbp - 8], r8                     
  00014069ff83: test     al, 1                                       
  00014069ff85: je       0x14069ff8c                                 
  00014069ff87: mov      rdx, qword ptr [rbx]                        
  00014069ff8a: jmp      0x14069ff8f                                 
  00014069ff8c: mov      rdx, rbx                                    
  00014069ff8f: add      rcx, rdx                                    
  00014069ff92: mov      qword ptr [rbp - 0x20], rdx                 
  00014069ff96: mov      qword ptr [rbp - 0x18], rcx                 
  00014069ff9a: sub      r8d, r9d                                    
  00014069ff9d: sub      ecx, edx                                    
  00014069ff9f: cmp      ecx, r8d                                    
  00014069ffa2: jne      0x14069ffcf                                 
  00014069ffa4: xor      r8d, r8d                                    
  00014069ffa7: lea      rdx, [rbp - 0x10]                           
  00014069ffab: lea      rcx, [rbp - 0x20]                           
  00014069ffaf: call     0x140135ba0                                   ; FUN_140135ba0 (142B)
  00014069ffb4: test     eax, eax                                    
  00014069ffb6: jne      0x14069ffcf                                 
  00014069ffb8: lea      r8d, [rax + 0xc]                            
  00014069ffbc: lea      rax, [rip + 0x2438bf5]                        ; 0x142ad8bb8 "Uncommandability enabled."
  00014069ffc3: lea      r9, [rip + 0x2438bce]                         ; 0x142ad8b98 "Uncommandability disabled."
  00014069ffca: jmp      0x1406a0108                                 
  00014069ffcf: mov      ecx, dword ptr [rdi + 0x18]                 
  00014069ffd2: lea      r9, [rip + 0x2438bff]                         ; 0x142ad8bd8 "nounselectable"
  00014069ffd9: mov      eax, dword ptr [rdi + 0x1c]                 
  00014069ffdc: lea      r8, [rip + 0x2438c03]                         ; 0x142ad8be6 .rdata 0x142ad8be6 (u32=0x6e550000, f32=1.648e+28, f64=3.6822e+180)
  00014069ffe3: shr      ecx, 2                                      
  00014069ffe6: shr      eax, 1                                      
  00014069ffe8: mov      qword ptr [rbp - 0x10], r9                  
  00014069ffec: mov      qword ptr [rbp - 8], r8                     
  00014069fff0: test     al, 1                                       
  00014069fff2: je       0x14069fff9                                 
  00014069fff4: mov      rdx, qword ptr [rbx]                        
  00014069fff7: jmp      0x14069fffc                                 
  00014069fff9: mov      rdx, rbx                                    
  00014069fffc: add      rcx, rdx                                    
  00014069ffff: mov      qword ptr [rbp - 0x20], rdx                 
  0001406a0003: mov      qword ptr [rbp - 0x18], rcx                 
  0001406a0007: sub      r8d, r9d                                    
  0001406a000a: sub      ecx, edx                                    
  0001406a000c: cmp      ecx, r8d                                    
  0001406a000f: jne      0x1406a003c                                 
  0001406a0011: xor      r8d, r8d                                    
  0001406a0014: lea      rdx, [rbp - 0x10]                           
  0001406a0018: lea      rcx, [rbp - 0x20]                           
  0001406a001c: call     0x140135ba0                                   ; FUN_140135ba0 (142B)
  0001406a0021: test     eax, eax                                    
  0001406a0023: jne      0x1406a003c                                 
  0001406a0025: lea      r8d, [rax + 0xd]                            
  0001406a0029: lea      rax, [rip + 0x2438bd8]                        ; 0x142ad8c08 "Unselectability enabled."
  0001406a0030: lea      r9, [rip + 0x2438bb1]                         ; 0x142ad8be8 "Unselectability disabled."
  0001406a0037: jmp      0x1406a0108                                 
  0001406a003c: mov      ecx, dword ptr [rdi + 0x18]                 
  0001406a003f: lea      r9, [rip + 0x2438be2]                         ; 0x142ad8c28 "nountargetable"
  0001406a0046: mov      eax, dword ptr [rdi + 0x1c]                 
  0001406a0049: lea      r8, [rip + 0x2438be6]                         ; 0x142ad8c36 .rdata 0x142ad8c36 (u32=0x6e550000, f32=1.648e+28, f64=2.0474e+190)
  0001406a0050: shr      ecx, 2                                      
  0001406a0053: shr      eax, 1                                      
  0001406a0055: mov      qword ptr [rbp - 0x10], r9                  
  0001406a0059: mov      qword ptr [rbp - 8], r8                     
  0001406a005d: test     al, 1                                       
  0001406a005f: je       0x1406a0066                                 
  0001406a0061: mov      rdx, qword ptr [rbx]                        
  0001406a0064: jmp      0x1406a0069                                 
  0001406a0066: mov      rdx, rbx                                    
  0001406a0069: add      rcx, rdx                                    
  0001406a006c: mov      qword ptr [rbp - 0x20], rdx                 
  0001406a0070: mov      qword ptr [rbp - 0x18], rcx                 
  0001406a0074: sub      r8d, r9d                                    
  0001406a0077: sub      ecx, edx                                    
  0001406a0079: cmp      ecx, r8d                                    
  0001406a007c: jne      0x1406a00a6                                 
  0001406a007e: xor      r8d, r8d                                    
  0001406a0081: lea      rdx, [rbp - 0x10]                           
  0001406a0085: lea      rcx, [rbp - 0x20]                           
  0001406a0089: call     0x140135ba0                                   ; FUN_140135ba0 (142B)
  0001406a008e: test     eax, eax                                    
  0001406a0090: jne      0x1406a00a6                                 
  0001406a0092: lea      r8d, [rax + 0xe]                            
  0001406a0096: lea      rax, [rip + 0x2438bbb]                        ; 0x142ad8c58 "Untargetability enabled."
  0001406a009d: lea      r9, [rip + 0x2438b94]                         ; 0x142ad8c38 "Untargetability disabled."
  0001406a00a4: jmp      0x1406a0108                                 
  0001406a00a6: mov      ecx, dword ptr [rdi + 0x18]                 
  0001406a00a9: lea      r8, [rip + 0x2438bc8]                         ; 0x142ad8c78 "ForceOldPathingCalc"
  0001406a00b0: mov      eax, dword ptr [rdi + 0x1c]                 
  0001406a00b3: lea      rdx, [rip + 0x2438bd1]                        ; 0x142ad8c8b .rdata 0x142ad8c8b (u32=0x0, f32=0, f64=1.7061e+214)
  0001406a00ba: shr      ecx, 2                                      
  0001406a00bd: shr      eax, 1                                      
  0001406a00bf: mov      qword ptr [rbp - 0x10], r8                  
  0001406a00c3: mov      qword ptr [rbp - 8], rdx                    
  0001406a00c7: test     al, 1                                       
  0001406a00c9: je       0x1406a00ce                                 
  0001406a00cb: mov      rbx, qword ptr [rbx]                        
  0001406a00ce: add      rcx, rbx                                    
  0001406a00d1: mov      qword ptr [rbp - 0x20], rbx                 
  0001406a00d5: mov      qword ptr [rbp - 0x18], rcx                 
  0001406a00d9: sub      edx, r8d                                    
  0001406a00dc: sub      ecx, ebx                                    
  0001406a00de: cmp      ecx, edx                                    
  0001406a00e0: jne      0x1406a011f                                 
  0001406a00e2: xor      r8d, r8d                                    
  0001406a00e5: lea      rdx, [rbp - 0x10]                           
  0001406a00e9: lea      rcx, [rbp - 0x20]                           
  0001406a00ed: call     0x140135ba0                                   ; FUN_140135ba0 (142B)
  0001406a00f2: test     eax, eax                                    
  0001406a00f4: jne      0x1406a011f                                 
  0001406a00f6: lea      r8d, [rax + 0xf]                            
  0001406a00fa: lea      rax, [rip + 0x2438baf]                        ; 0x142ad8cb0 "Will use new pathing code."
  0001406a0101: lea      r9, [rip + 0x2438b88]                         ; 0x142ad8c90 "Will use old pathing code."
  0001406a0108: mov      byte ptr [rsp + 0x28], 1                    
  0001406a010d: mov      rdx, rdi                                    
  0001406a0110: mov      rcx, rsi                                    
  0001406a0113: mov      qword ptr [rsp + 0x20], rax                 
  0001406a0118: call     0x1406a2420                                   ; FUN_1406a2420 (496B)
  0001406a011d: jmp      0x1406a0121                                 
  0001406a011f: xor      al, al                                      
  0001406a0121: mov      rbx, qword ptr [rsp + 0x60]                 
  0001406a0126: mov      rsi, qword ptr [rsp + 0x68]                 
  0001406a012b: mov      rdi, qword ptr [rsp + 0x70]                 
  0001406a0130: add      rsp, 0x50                                   
  0001406a0134: pop      rbp                                         
  0001406a0135: ret                                                  

=== 0x1406a9540 [no .pdata, showing=256B] ===
  0001406a9540: cmp      dword ptr [rip + 0x3c8b15d], 0                ; 0x1443346a4 DAT_1443346a4 (.bss)
  0001406a9547: lea      rdx, [rip + 0x3c8b15a]                        ; 0x1443346a8 DAT_1443346a8 (.bss)
  0001406a954e: mov      eax, ecx                                    
  0001406a9550: lea      rcx, [rax*8]                                
  0001406a9558: lea      rax, [rip + 0x3c8b1c1]                        ; 0x144334720 DAT_144334720 (.bss)
  0001406a955f: cmove    rax, rdx                                    
  0001406a9563: add      rax, rcx                                    
  0001406a9566: ret                                                  
  0001406a9567: int3                                                 
  0001406a9568: int3                                                 
  0001406a9569: int3                                                 
  0001406a956a: int3                                                 
  0001406a956b: int3                                                 
  0001406a956c: int3                                                 
  0001406a956d: int3                                                 
  0001406a956e: int3                                                 
  0001406a956f: int3                                                 
  0001406a9570: mov      qword ptr [rsp + 8], rbx                    
  0001406a9575: mov      qword ptr [rsp + 0x10], rbp                 
  0001406a957a: mov      qword ptr [rsp + 0x18], rsi                 
  0001406a957f: push     rdi                                         
  0001406a9580: sub      rsp, 0x20                                   
  0001406a9584: mov      edi, 0xf                                    
  0001406a9589: mov      qword ptr [rip + 0x3c8b10c], 1                ; 0x1443346a0 DAT_1443346a0 (.bss)
  0001406a9594: mov      esi, edi                                    
  0001406a9596: lea      rbx, [rip + 0x3c8b10b]                        ; 0x1443346a8 DAT_1443346a8 (.bss)
  0001406a959d: mov      ebp, ecx                                    
  0001406a959f: nop                                                  
  0001406a95a0: mov      edx, ebp                                    
  0001406a95a2: mov      rcx, rbx                                    
  0001406a95a5: call     0x140188830                                 
  0001406a95aa: add      rbx, 8                                      
  0001406a95ae: sub      rsi, 1                                      
  0001406a95b2: jne      0x1406a95a0                                 
  0001406a95b4: lea      rbx, [rip + 0x3c8b165]                        ; 0x144334720 DAT_144334720 (.bss)
  0001406a95bb: nop      dword ptr [rax + rax]                       
  0001406a95c0: xor      edx, edx                                    
  0001406a95c2: mov      rcx, rbx                                    
  0001406a95c5: call     0x140188830                                 
  0001406a95ca: add      rbx, 8                                      
  0001406a95ce: sub      rdi, 1                                      
  0001406a95d2: jne      0x1406a95c0                                 
  0001406a95d4: mov      rbx, qword ptr [rsp + 0x30]                 
  0001406a95d9: mov      rbp, qword ptr [rsp + 0x38]                 
  0001406a95de: mov      rsi, qword ptr [rsp + 0x40]                 
  0001406a95e3: add      rsp, 0x20                                   
  0001406a95e7: pop      rdi                                         
  0001406a95e8: ret                                                  
  0001406a95e9: int3                                                 
  0001406a95ea: int3                                                 
  0001406a95eb: int3                                                 
  0001406a95ec: int3                                                 
  0001406a95ed: int3                                                 
  0001406a95ee: int3                                                 
  0001406a95ef: int3                                                 
  0001406a95f0: cmp      dword ptr [rip + 0x3c8b0ad], 0                ; 0x1443346a4 DAT_1443346a4 (.bss)
  0001406a95f7: setne    al                                          
  0001406a95fa: ret                                                  
  0001406a95fb: int3                                                 
  0001406a95fc: int3                                                 
  0001406a95fd: int3                                                 
  0001406a95fe: int3                                                 
  0001406a95ff: int3                                                 
  0001406a9600: mov      qword ptr [rsp + 8], rbx                    
  0001406a9605: mov      qword ptr [rsp + 0x10], rbp                 
  0001406a960a: mov      qword ptr [rsp + 0x18], rsi                 
  0001406a960f: mov      qword ptr [rsp + 0x20], rdi                 
  0001406a9614: push     r14                                         
  0001406a9616: sub      rsp, 0x20                                   
  0001406a961a: xor      ebx, ebx                                    
  0001406a961c: lea      rbp, [rip + 0x3c8b0fd]                        ; 0x144334720 DAT_144334720 (.bss)
  0001406a9623: mov      esi, ecx                                    
  0001406a9625: lea      r14, [rip + 0x3c8b07c]                        ; 0x1443346a8 DAT_1443346a8 (.bss)
  0001406a962c: lea      edi, [rbx + 0xf]                            
  0001406a962f: nop                                                  
  0001406a9630: cmp      dword ptr [rip + 0x3c8b06d], 0                ; 0x1443346a4 DAT_1443346a4 (.bss)
  0001406a9637: mov      rcx, rbp                                    
  0001406a963a: mov      edx, esi                                    
  0001406a963c: cmove    rcx, r14                                    

=== FUN_14216e130 @ 0x14216e130 [0x14216e130..0x14216e179, total=73B, showing=73B] ===
  00014216e130: mov      qword ptr [rsp + 8], rbx                    
  00014216e135: mov      qword ptr [rsp + 0x10], rsi                 
  00014216e13a: push     rdi                                         
  00014216e13b: sub      rsp, 0x20                                   
  00014216e13f: mov      ebx, dword ptr [rcx + 4]                    
  00014216e142: mov      rdi, rcx                                    
  00014216e145: sub      ebx, dword ptr [rcx]                        
  00014216e147: mov      rsi, rdx                                    
  00014216e14a: mov      rcx, r8                                     
  00014216e14d: call     0x1401881e0                                   ; FUN_1401881e0 (217B)
  00014216e152: and      eax, 0xfff                                  
  00014216e157: movsxd   r8, ebx                                     
  00014216e15a: mov      rbx, qword ptr [rsp + 0x30]                 
  00014216e15f: imul     rax, r8                                     
  00014216e163: sar      rax, 0xc                                    
  00014216e167: add      eax, dword ptr [rdi]                        
  00014216e169: mov      dword ptr [rsi], eax                        
  00014216e16b: mov      rax, rsi                                    
  00014216e16e: mov      rsi, qword ptr [rsp + 0x38]                 
  00014216e173: add      rsp, 0x20                                   
  00014216e177: pop      rdi                                         
  00014216e178: ret                                                  
