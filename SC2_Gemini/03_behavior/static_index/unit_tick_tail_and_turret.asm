
=== FUN_14057e299 @ 0x14057e299 [0x14057e299..0x14057e31b, total=130B, showing=130B] ===
  00014057e299: mov      qword ptr [rsp + 0x60], rbp                 
  00014057e29e: mov      dword ptr [rsp + 0x20], 0x1a                
  00014057e2a6: mov      byte ptr [rsp + 0x24], r15b                 
  00014057e2ab: mov      dword ptr [rsp + 0x28], ebx                 
  00014057e2af: mov      dword ptr [rsp + 0x2c], r15d                
  00014057e2b4: je       0x14057e2ce                                 
  00014057e2b6: lea      rdx, [rsp + 0x20]                           
  00014057e2bb: mov      rcx, rsi                                    
  00014057e2be: call     0x14071bb70                                   ; FUN_14071bb70 (144B)
  00014057e2c3: mov      rcx, qword ptr [rdi + 0x140]                
  00014057e2ca: mov      eax, dword ptr [rsp + 0x28]                 
  00014057e2ce: movsxd   r8, dword ptr [rdi + 0x208]                 
  00014057e2d5: movsxd   rdx, eax                                    
  00014057e2d8: imul     r8, rdx                                     
  00014057e2dc: lea      rdx, [rsp + 0x50]                           
  00014057e2e1: sar      r8, 0xc                                     
  00014057e2e5: mov      dword ptr [rsp + 0x50], r8d                 
  00014057e2ea: call     0x1405c4c20                                   ; FUN_1405c4c20 (55B)
  00014057e2ef: mov      rbp, qword ptr [rdi + 0x140]                
  00014057e2f6: cmp      qword ptr [rbp], r15                        
  00014057e2fa: jne      0x14057e316                                 
  00014057e2fc: mov      rcx, rbp                                    
  00014057e2ff: call     0x140574700                                   ; FUN_140574700 (62B)
  00014057e304: mov      rdx, r14                                    
  00014057e307: mov      rcx, rbp                                    
  00014057e30a: call     0x141bba4a4                                 
  00014057e30f: mov      qword ptr [rdi + 0x140], r15                
  00014057e316: mov      rbp, qword ptr [rsp + 0x60]                 

=== FUN_140617b30 @ 0x140617b30 [0x140617b30..0x140617b70, total=64B, showing=64B] ===
  000140617b30: push     rbp                                         
  000140617b32: push     rdi                                         
  000140617b33: mov      rbp, rsp                                    
  000140617b36: sub      rsp, 0x48                                   
  000140617b3a: mov      rdi, rcx                                    
  000140617b3d: movzx    ecx, byte ptr [rcx + 0x55]                  
  000140617b41: movzx    eax, cl                                     
  000140617b44: not      al                                          
  000140617b46: test     al, 1                                       
  000140617b48: jne      0x140617f7b                                 
  000140617b4e: test     cl, cl                                      
  000140617b50: js       0x140617f7b                                 
  000140617b56: test     cl, 0x40                                    
  000140617b59: je       0x140617b69                                 
  000140617b5b: mov      rcx, rdi                                    
  000140617b5e: add      rsp, 0x48                                   
  000140617b62: pop      rdi                                         
  000140617b63: pop      rbp                                         
  000140617b64: jmp      0x1406140a0                                   ; FUN_1406140a0 (32B)
  000140617b69: mov      rax, qword ptr [rdi + 0xd8]                 

=== 0x140613b10 [no .pdata, showing=256B] ===
  000140613b10: mov      rdx, qword ptr [rcx + 0xd8]                 
  000140613b17: mov      r8, rdx                                     
  000140613b1a: shr      rdx, 0x3b                                   
  000140613b1e: shl      r8, 5                                       
  000140613b22: mov      rax, qword ptr [r8 + 0x18]                  
  000140613b26: mov      rdx, qword ptr [rax + rdx*8]                
  000140613b2a: mov      rax, qword ptr [rcx + 0x58]                 
  000140613b2e: and      rax, 0xfffffffffffffffe                     
  000140613b32: mov      r9d, dword ptr [rdx + 0x88]                 
  000140613b39: mov      ecx, dword ptr [rax + 0x11c]                
  000140613b3f: test     r9d, r9d                                    
  000140613b42: je       0x140613b4c                                 
  000140613b44: cmp      ecx, r9d                                    
  000140613b47: jae      0x140613b5d                                 
  000140613b49: xor      al, al                                      
  000140613b4b: ret                                                  
  000140613b4c: test     ecx, ecx                                    
  000140613b4e: je       0x140613b49                                 
  000140613b50: mov      eax, dword ptr [r8 + 0x134]                 
  000140613b57: shr      eax, 1                                      
  000140613b59: test     al, 1                                       
  000140613b5b: je       0x140613b49                                 
  000140613b5d: mov      al, 1                                       
  000140613b5f: ret                                                  
  000140613b60: mov      qword ptr [rsp + 8], rbx                    
  000140613b65: mov      qword ptr [rsp + 0x10], rbp                 
  000140613b6a: mov      qword ptr [rsp + 0x20], rsi                 
  000140613b6f: push     rdi                                         
  000140613b70: sub      rsp, 0x30                                   
  000140613b74: cmp      qword ptr [r8], 0                           
  000140613b78: mov      rdi, r9                                     
  000140613b7b: mov      rsi, r8                                     
  000140613b7e: mov      rbx, rdx                                    
  000140613b81: mov      rbp, rcx                                    
  000140613b84: je       0x140613c9a                                 
  000140613b8a: mov      rcx, r8                                     
  000140613b8d: call     0x1401fcfc0                                   ; FUN_1401fcfc0 (54B)
  000140613b92: test     rax, rax                                    
  000140613b95: je       0x140613c9a                                 
  000140613b9b: mov      rcx, qword ptr [rdi]                        
  000140613b9e: lea      rbp, [rbp + 0x10]                           
  000140613ba2: and      rcx, 0xfffffffffffffffe                     
  000140613ba6: jne      0x140613c59                                 
  000140613bac: mov      r9b, 1                                      
  000140613baf: mov      byte ptr [rsp + 0x20], 1                    
  000140613bb4: movzx    r8d, r9b                                    
  000140613bb8: lea      rcx, [rsp + 0x50]                           
  000140613bbd: mov      edx, 1                                      
  000140613bc2: call     0x140714790                                   ; FUN_140714790 (32B)
  000140613bc7: mov      rdi, qword ptr [rsp + 0x50]                 
  000140613bcc: xor      r8d, r8d                                    
  000140613bcf: and      rdi, 0xfffffffffffffffe                     
  000140613bd3: mov      rdx, rbp                                    
  000140613bd6: mov      rcx, rdi                                    
  000140613bd9: call     0x140612bc0                                   ; FUN_140612bc0 (127B)
  000140613bde: mov      rdx, qword ptr [rsp + 0x60]                 
  000140613be3: lea      rcx, [rdi + 0x68]                           
  000140613be7: inc      dword ptr [rdi + 0x1f0]                     
  000140613bed: cmp      rdx, rcx                                    
  000140613bf0: je       0x140613c2e                                 
  000140613bf2: mov      eax, dword ptr [rdx]                        
  000140613bf4: mov      dword ptr [rcx], eax                        
  000140613bf6: mov      rax, qword ptr [rdx + 8]                    
  000140613bfa: mov      qword ptr [rcx + 8], rax                    
  000140613bfe: mov      eax, dword ptr [rdx + 0x10]                 
  000140613c01: mov      dword ptr [rcx + 0x10], eax                 
  000140613c04: mov      eax, dword ptr [rdx + 0x14]                 
  000140613c07: mov      dword ptr [rcx + 0x14], eax                 
  000140613c0a: mov      eax, dword ptr [rdx + 0x18]                 
  000140613c0d: mov      dword ptr [rcx + 0x18], eax                 

=== FUN_140721640 @ 0x140721640 [0x140721640..0x140721650, total=16B, showing=16B] ===
  000140721640: push     rsi                                         
  000140721642: sub      rsp, 0x20                                   
  000140721646: movzx    eax, byte ptr [rcx + 0x68]                  
  00014072164a: lea      rsi, [rcx + 0x68]                           
  00014072164e: shr      al, 1                                       

=== FUN_14048c630 @ 0x14048c630 [0x14048c630..0x14048cc01, total=1489B, showing=1489B] ===
  00014048c630: mov      qword ptr [rsp + 8], rbx                    
  00014048c635: mov      qword ptr [rsp + 0x18], rsi                 
  00014048c63a: mov      qword ptr [rsp + 0x20], rdi                 
  00014048c63f: push     rbp                                         
  00014048c640: push     r12                                         
  00014048c642: push     r13                                         
  00014048c644: push     r14                                         
  00014048c646: push     r15                                         
  00014048c648: lea      rbp, [rsp - 0x37]                           
  00014048c64d: sub      rsp, 0xa0                                   
  00014048c654: mov      r15, rcx                                    
  00014048c657: call     0x14053a450                                   ; FUN_14053a450 (236B)
  00014048c65c: lea      rdx, [rip + 0x3267aed]                        ; 0x1436f4150 .rdata 0x1436f4150 (u32=0x436f41a8, f32=239.26, f64=2.681e-314)
  00014048c663: mov      rcx, r15                                    
  00014048c666: call     0x141673610                                   ; FUN_141673610 (61B)
  00014048c66b: mov      r13, rax                                    
  00014048c66e: lea      r8, [rip - 0xd5]                              ; 0x14048c5a0 .text+0x48c5a0
  00014048c675: lea      rax, [rip + 0x3238cec]                        ; 0x1436c5368 "SFidget"
  00014048c67c: mov      r9d, 0xffffffff                             
  00014048c682: mov      qword ptr [rbp - 0x39], rax                 
  00014048c686: lea      rdx, [rbp - 0x39]                           
  00014048c68a: lea      rax, [rip + 0x3238cde]                        ; 0x1436c536f .rdata 0x1436c536f (u32=0x65425300, f32=5.7354e+22, f64=9.0768e+223)
  00014048c691: mov      rcx, r15                                    
  00014048c694: mov      qword ptr [rbp - 0x31], rax                 
  00014048c698: call     0x141673f20                                   ; FUN_141673f20 (119B)
  00014048c69d: mov      r12, rax                                    
  00014048c6a0: lea      r8, [rip - 0x1b7]                             ; 0x14048c4f0 .text+0x48c4f0
  00014048c6a7: lea      rax, [rip + 0x3267b02]                        ; 0x1436f41b0 "ETurretIdle"
  00014048c6ae: mov      r9d, 2                                      
  00014048c6b4: mov      qword ptr [rbp - 0x29], rax                 
  00014048c6b8: lea      rdx, [rbp - 0x29]                           
  00014048c6bc: lea      rax, [rip + 0x3267af8]                        ; 0x1436f41bb .rdata 0x1436f41bb (u32=0x6c644900, f32=1.1039e+27, f64=2.1522e-312)
  00014048c6c3: mov      rcx, r15                                    
  00014048c6c6: mov      qword ptr [rbp - 0x21], rax                 
  00014048c6ca: call     0x141673f20                                   ; FUN_141673f20 (119B)
  00014048c6cf: mov      rbx, rax                                    
  00014048c6d2: lea      r8, [rip - 0x27be49]                          ; 0x140210890 .text+0x210890
  00014048c6d9: lea      rax, [rip + 0x3239330]                        ; 0x1436c5a10 "CFangle"
  00014048c6e0: mov      r9d, 0xffffffff                             
  00014048c6e6: mov      qword ptr [rbp - 0x19], rax                 
  00014048c6ea: lea      rdx, [rbp - 0x19]                           
  00014048c6ee: lea      rax, [rip + 0x3239322]                        ; 0x1436c5a17 .rdata 0x1436c5a17 (u32=0x61464300, f32=2.2858e+20, f64=3.6832e+180)
  00014048c6f5: mov      rcx, r15                                    
  00014048c6f8: mov      qword ptr [rbp - 0x11], rax                 
  00014048c6fc: call     0x141673f20                                   ; FUN_141673f20 (119B)
  00014048c701: mov      rdi, rax                                    
  00014048c704: lea      r8, [rip - 0x27be7b]                          ; 0x140210890 .text+0x210890
  00014048c70b: lea      rax, [rip + 0x323bb9e]                        ; 0x1436c82b0 "CFangleArc"
  00014048c712: mov      r9d, 0xffffffff                             
  00014048c718: mov      qword ptr [rbp - 9], rax                    
  00014048c71c: lea      rdx, [rbp - 9]                              
  00014048c720: lea      rax, [rip + 0x323bb93]                        ; 0x1436c82ba .rdata 0x1436c82ba (u32=0x0, f32=0, f64=1.0696e+16)
  00014048c727: mov      rcx, r15                                    
  00014048c72a: mov      qword ptr [rbp - 1], rax                    
  00014048c72e: call     0x141673f20                                   ; FUN_141673f20 (119B)
  00014048c733: mov      rsi, rax                                    
  00014048c736: lea      r8, [rip - 0x27ca0d]                          ; 0x14020fd30 .text+0x20fd30
  00014048c73d: lea      rax, [rip + 0x32392d4]                        ; 0x1436c5a18 "CFangleRate"
  00014048c744: mov      r9d, 0xffffffff                             
  00014048c74a: mov      qword ptr [rbp + 7], rax                    
  00014048c74e: lea      rdx, [rbp + 7]                              
  00014048c752: lea      rax, [rip + 0x32392ca]                        ; 0x1436c5a23 .rdata 0x1436c5a23 (u32=0x0, f32=0, f64=1.7055e+161)
  00014048c759: mov      rcx, r15                                    
  00014048c75c: mov      qword ptr [rbp + 0xf], rax                  
  00014048c760: call     0x141673f20                                   ; FUN_141673f20 (119B)
  00014048c765: mov      r14, rax                                    
  00014048c768: lea      r8, [rip - 0x27ca3f]                          ; 0x14020fd30 .text+0x20fd30
  00014048c76f: lea      rax, [rip + 0x32392a2]                        ; 0x1436c5a18 "CFangleRate"
  00014048c776: mov      r9d, 0xffffffff                             
  00014048c77c: mov      qword ptr [rbp + 0x17], rax                 
  00014048c780: lea      rdx, [rbp + 0x17]                           
  00014048c784: lea      rax, [rip + 0x3239298]                        ; 0x1436c5a23 .rdata 0x1436c5a23 (u32=0x0, f32=0, f64=1.7055e+161)
  00014048c78b: mov      rcx, r15                                    
  00014048c78e: mov      qword ptr [rbp + 0x1f], rax                 
  00014048c792: call     0x141673f20                                   ; FUN_141673f20 (119B)
  00014048c797: mov      r15, rax                                    
  00014048c79a: mov      dword ptr [rsp + 0x20], 4                   
  00014048c7a2: lea      rax, [rip + 0x3267a13]                        ; 0x1436f41bc "Idle"
  00014048c7a9: mov      r9d, 4                                      
  00014048c7af: mov      qword ptr [rbp + 0x27], rax                 
  00014048c7b3: lea      rdx, [rbp + 0x27]                           
  00014048c7b7: lea      rax, [rip + 0x3267a02]                        ; 0x1436f41c0 .rdata 0x1436f41c0 (u32=0x0, f32=0, f64=0)
  00014048c7be: mov      r8, rbx                                     
  00014048c7c1: mov      rcx, r13                                    
  00014048c7c4: mov      qword ptr [rbp + 0x2f], rax                 
  00014048c7c8: call     0x1416707f0                                   ; FUN_1416707f0 (172B)
  00014048c7cd: mov      qword ptr [rbp + 0x6f], rax                 
  00014048c7d1: lea      rax, [rip + 0x32679f0]                        ; 0x1436f41c8 "YawStart"
  00014048c7d8: mov      qword ptr [rbp - 0x29], rax                 
  00014048c7dc: lea      rax, [rip + 0x32679ed]                        ; 0x1436f41d0 .rdata 0x1436f41d0 (u32=0x0, f32=0, f64=2.4516e+07)
  00014048c7e3: mov      qword ptr [rbp - 0x21], rax                 
  00014048c7e7: mov      r9d, 8                                      
  00014048c7ed: mov      dword ptr [rsp + 0x20], 4                   
  00014048c7f5: mov      r8, rdi                                     
  00014048c7f8: lea      rdx, [rbp - 0x29]                           
  00014048c7fc: mov      rcx, r13                                    
  00014048c7ff: call     0x1416707f0                                   ; FUN_1416707f0 (172B)
  00014048c804: mov      rbx, rax                                    
  00014048c807: mov      dword ptr [rsp + 0x20], 4                   
  00014048c80f: lea      rax, [rip + 0x32679be]                        ; 0x1436f41d4 "YawArc"
  00014048c816: mov      r9d, 0xc                                    
  00014048c81c: mov      qword ptr [rbp - 0x19], rax                 
  00014048c820: lea      rdx, [rbp - 0x19]                           
  00014048c824: lea      rax, [rip + 0x32679af]                        ; 0x1436f41da .rdata 0x1436f41da (u32=0x0, f32=0, f64=8.7869e+160)
  00014048c82b: mov      r8, rsi                                     
  00014048c82e: mov      rcx, r13                                    
  00014048c831: mov      qword ptr [rbp - 0x11], rax                 
  00014048c835: call     0x1416707f0                                   ; FUN_1416707f0 (172B)
  00014048c83a: mov      rdi, rax                                    
  00014048c83d: mov      dword ptr [rsp + 0x20], 4                   
  00014048c845: lea      rax, [rip + 0x3267994]                        ; 0x1436f41e0 "YawRate"
  00014048c84c: mov      r9d, 0x10                                   
  00014048c852: mov      qword ptr [rbp - 9], rax                    
  00014048c856: lea      rdx, [rbp - 9]                              
  00014048c85a: lea      rax, [rip + 0x3267986]                        ; 0x1436f41e7 .rdata 0x1436f41e7 (u32=0x77615900, f32=4.5706e+33, f64=3.6816e+180)
  00014048c861: mov      r8, r14                                     
  00014048c864: mov      rcx, r13                                    
  00014048c867: mov      qword ptr [rbp - 1], rax                    
  00014048c86b: call     0x1416707f0                                   ; FUN_1416707f0 (172B)
  00014048c870: mov      rsi, rax                                    
  00014048c873: mov      dword ptr [rsp + 0x20], 4                   
  00014048c87b: lea      rax, [rip + 0x3267966]                        ; 0x1436f41e8 "YawIdleRate"
  00014048c882: mov      r9d, 0x14                                   
  00014048c888: mov      qword ptr [rbp + 7], rax                    
  00014048c88c: lea      rdx, [rbp + 7]                              
  00014048c890: lea      rax, [rip + 0x326795c]                        ; 0x1436f41f3 .rdata 0x1436f41f3 (u32=0x64694600, f32=1.7213e+22, f64=1.8153e-306)
  00014048c897: mov      r8, r15                                     
  00014048c89a: mov      rcx, r13                                    
  00014048c89d: mov      qword ptr [rbp + 0xf], rax                  
  00014048c8a1: call     0x1416707f0                                   ; FUN_1416707f0 (172B)
  00014048c8a6: mov      r14, rax                                    
  00014048c8a9: mov      dword ptr [rsp + 0x20], 0x1c                
  00014048c8b1: lea      rax, [rip + 0x326793c]                        ; 0x1436f41f4 "Fidget"
  00014048c8b8: mov      r9d, 0x18                                   
  00014048c8be: mov      qword ptr [rbp + 0x17], rax                 
  00014048c8c2: lea      rdx, [rbp + 0x17]                           
  00014048c8c6: lea      rax, [rip + 0x326792d]                        ; 0x1436f41fa .rdata 0x1436f41fa (u32=0x37310000, f32=1.055e-05, f64=5.29e-38)
  00014048c8cd: mov      r8, r12                                     
  00014048c8d0: mov      rcx, r13                                    
  00014048c8d3: mov      qword ptr [rbp + 0x1f], rax                 
  00014048c8d7: call     0x1416707f0                                   ; FUN_1416707f0 (172B)
  00014048c8dc: mov      r15, qword ptr [rbp + 0x6f]                 
  00014048c8e0: lea      r8, [rip - 0x279127]                          ; 0x1402137c0 FUN_1402137c0 (size=92)
  00014048c8e7: lea      rdx, [rip - 0x2790ce]                         ; 0x140213820 FUN_140213820 (size=127)
  00014048c8ee: lea      rcx, [rip - 0x4b5]                            ; 0x14048c440 .text+0x48c440
  00014048c8f5: mov      qword ptr [r15 + 0xb8], rcx                 
  00014048c8fc: lea      rcx, [rip - 0x25fee3]                         ; 0x14022ca20 .text+0x22ca20
  00014048c903: mov      qword ptr [r15 + 0xa0], r8                  
  00014048c90a: mov      qword ptr [r15 + 0xa8], rdx                 
  00014048c911: mov      qword ptr [rbx + 0xb8], rcx                 
  00014048c918: mov      qword ptr [rbx + 0xa0], r8                  
  00014048c91f: mov      qword ptr [rbx + 0xa8], rdx                 
  00014048c926: mov      qword ptr [rdi + 0xb8], rcx                 
  00014048c92d: lea      rcx, [rip - 0x20cbb4]                         ; 0x14027fd80 .text+0x27fd80
  00014048c934: mov      qword ptr [rdi + 0xa0], r8                  
  00014048c93b: mov      qword ptr [rdi + 0xa8], rdx                 
  00014048c942: mov      qword ptr [rsi + 0xb8], rcx                 
  00014048c949: mov      qword ptr [rsi + 0xa0], r8                  
  00014048c950: mov      qword ptr [rsi + 0xa8], rdx                 
  00014048c957: mov      qword ptr [r14 + 0xb8], rcx                 
  00014048c95e: lea      rcx, [rip - 0x555]                            ; 0x14048c410 .text+0x48c410
  00014048c965: mov      qword ptr [r14 + 0xa0], r8                  
  00014048c96c: mov      qword ptr [r14 + 0xa8], rdx                 
  00014048c973: mov      qword ptr [rax + 0xa0], r8                  
  00014048c97a: lea      r8, [rip + 0x11e5d8f]                         ; 0x141672710 .text+0x1672710
  00014048c981: mov      qword ptr [rax + 0xb8], rcx                 
  00014048c988: mov      qword ptr [rax + 0xa8], rdx                 
  00014048c98f: mov      rax, qword ptr [r15 + 0xc0]                 
  00014048c996: test     rax, rax                                    
  00014048c999: je       0x14048c9a4                                 
  00014048c99b: cmp      rax, r8                                     
  00014048c99e: je       0x14048c9a4                                 
  00014048c9a0: mov      dl, 1                                       
  00014048c9a2: jmp      0x14048c9a6                                 
  00014048c9a4: xor      dl, dl                                      
  00014048c9a6: mov      ecx, dword ptr [r15 + 0x34]                 
  00014048c9aa: mov      eax, ecx                                    
  00014048c9ac: and      eax, 0xfffffffd                             
  00014048c9af: or       ecx, 2                                      
  00014048c9b2: test     dl, dl                                      
  00014048c9b4: cmovne   ecx, eax                                    
  00014048c9b7: and      ecx, 0xfffffffb                             
  00014048c9ba: mov      dword ptr [r15 + 0x34], ecx                 
  00014048c9be: mov      rax, qword ptr [rbx + 0xc0]                 
  00014048c9c5: test     rax, rax                                    
  00014048c9c8: je       0x14048c9d3                                 
  00014048c9ca: cmp      rax, r8                                     
  00014048c9cd: je       0x14048c9d3                                 
  00014048c9cf: mov      dl, 1                                       
  00014048c9d1: jmp      0x14048c9d5                                 
  00014048c9d3: xor      dl, dl                                      
  00014048c9d5: mov      ecx, dword ptr [rbx + 0x34]                 
  00014048c9d8: mov      eax, ecx                                    
  00014048c9da: and      eax, 0xfffffffd                             
  00014048c9dd: or       ecx, 2                                      
  00014048c9e0: test     dl, dl                                      
  00014048c9e2: cmovne   ecx, eax                                    
  00014048c9e5: and      ecx, 0xfffffffb                             
  00014048c9e8: mov      dword ptr [rbx + 0x34], ecx                 
  00014048c9eb: mov      rax, qword ptr [rdi + 0xc0]                 
  00014048c9f2: test     rax, rax                                    
  00014048c9f5: je       0x14048ca00                                 
  00014048c9f7: cmp      rax, r8                                     
  00014048c9fa: je       0x14048ca00                                 
  00014048c9fc: mov      dl, 1                                       
  00014048c9fe: jmp      0x14048ca02                                 
  00014048ca00: xor      dl, dl                                      
  00014048ca02: mov      ecx, dword ptr [rdi + 0x34]                 
  00014048ca05: mov      eax, ecx                                    
  00014048ca07: and      eax, 0xfffffffd                             
  00014048ca0a: or       ecx, 2                                      
  00014048ca0d: test     dl, dl                                      
  00014048ca0f: cmovne   ecx, eax                                    
  00014048ca12: and      ecx, 0xfffffffb                             
  00014048ca15: mov      dword ptr [rdi + 0x34], ecx                 
  00014048ca18: mov      rax, qword ptr [rsi + 0xc0]                 
  00014048ca1f: test     rax, rax                                    
  00014048ca22: je       0x14048ca2d                                 
  00014048ca24: cmp      rax, r8                                     
  00014048ca27: je       0x14048ca2d                                 
  00014048ca29: mov      dl, 1                                       
  00014048ca2b: jmp      0x14048ca2f                                 
  00014048ca2d: xor      dl, dl                                      
  00014048ca2f: mov      ecx, dword ptr [rsi + 0x34]                 
  00014048ca32: mov      eax, ecx                                    
  00014048ca34: and      eax, 0xfffffffd                             
  00014048ca37: or       ecx, 2                                      
  00014048ca3a: test     dl, dl                                      
  00014048ca3c: cmovne   ecx, eax                                    
  00014048ca3f: and      ecx, 0xfffffffb                             
  00014048ca42: mov      dword ptr [rsi + 0x34], ecx                 
  00014048ca45: mov      rax, qword ptr [r14 + 0xc0]                 
  00014048ca4c: test     rax, rax                                    
  00014048ca4f: je       0x14048ca5a                                 
  00014048ca51: cmp      rax, r8                                     
  00014048ca54: je       0x14048ca5a                                 
  00014048ca56: mov      dl, 1                                       
  00014048ca58: jmp      0x14048ca5c                                 
  00014048ca5a: xor      dl, dl                                      
  00014048ca5c: mov      ecx, dword ptr [r14 + 0x34]                 
  00014048ca60: mov      eax, ecx                                    
  00014048ca62: and      eax, 0xfffffffd                             
  00014048ca65: or       ecx, 2                                      
  00014048ca68: test     dl, dl                                      
  00014048ca6a: lea      rdx, [rbp + 0x17]                           
  00014048ca6e: cmovne   ecx, eax                                    
  00014048ca71: lea      rax, [rip + 0x3256070]                        ; 0x1436e2ae8 "-180"
  00014048ca78: and      ecx, 0xfffffffb                             
  00014048ca7b: mov      qword ptr [rbp + 0x17], rax                 
  00014048ca7f: mov      dword ptr [r14 + 0x34], ecx                 
  00014048ca83: lea      rax, [rip + 0x3256062]                        ; 0x1436e2aec .rdata 0x1436e2aec (u32=0x0, f32=0, f64=1.2353e-307)
  00014048ca8a: lea      rcx, [rbx + 0x50]                           
  00014048ca8e: mov      qword ptr [rbp + 0x1f], rax                 
  00014048ca92: call     0x140137ab0                                   ; FUN_140137ab0 (133B)
  00014048ca97: lea      rax, [rip + 0x326775e]                        ; 0x1436f41fc "179"
  00014048ca9e: mov      qword ptr [rbp + 0x17], rax                 
  00014048caa2: lea      rcx, [rbx + 0x60]                           
  00014048caa6: lea      rax, [rip + 0x3267752]                        ; 0x1436f41ff .rdata 0x1436f41ff (u32=0x35383200, f32=6.8618e-07, f64=1.1782e-307)
  00014048caad: lea      rdx, [rbp + 0x17]                           
  00014048cab1: mov      qword ptr [rbp + 0x1f], rax                 
  00014048cab5: call     0x140137ab0                                   ; FUN_140137ab0 (133B)
  00014048caba: lea      rax, [rip - 0x259991]                         ; 0x140233130 FUN_140233130 (size=222)
  00014048cac1: lea      r13, [rip + 0x3238d54]                        ; 0x1436c581c .rdata 0x1436c581c (u32=0x30, f32=6.7262e-44, f64=2.8352e-310)
  00014048cac8: mov      qword ptr [rbx + 0xf8], rax                 
  00014048cacf: lea      r12, [rip + 0x3238d47]                        ; 0x1436c581d .rdata 0x1436c581d (u32=0x31000000, f32=1.8626e-09, f64=1.1075e-312)
  00014048cad6: mov      qword ptr [rbp + 0x17], r13                 
  00014048cada: lea      rcx, [rdi + 0x50]                           
  00014048cade: mov      qword ptr [rbp + 0x1f], r12                 
  00014048cae2: lea      rdx, [rbp + 0x17]                           
  00014048cae6: call     0x140137ab0                                   ; FUN_140137ab0 (133B)
  00014048caeb: lea      rax, [rip + 0x323bc72]                        ; 0x1436c8764 "360"
  00014048caf2: mov      qword ptr [rbp + 0x17], rax                 
  00014048caf6: lea      rcx, [rdi + 0x60]                           
  00014048cafa: lea      rax, [rip + 0x323bc66]                        ; 0x1436c8767 .rdata 0x1436c8767 (u32=0x302c3000, f32=6.2641e-10, f64=3.993e-315)
  00014048cb01: lea      rdx, [rbp + 0x17]                           
  00014048cb05: mov      qword ptr [rbp + 0x1f], rax                 
  00014048cb09: call     0x140137ab0                                   ; FUN_140137ab0 (133B)
  00014048cb0e: lea      rax, [rip - 0x2599e5]                         ; 0x140233130 FUN_140233130 (size=222)
  00014048cb15: mov      qword ptr [rbp + 0x17], r13                 
  00014048cb19: lea      rcx, [rsi + 0x50]                           
  00014048cb1d: mov      qword ptr [rdi + 0xf8], rax                 
  00014048cb24: lea      rdx, [rbp + 0x17]                           
  00014048cb28: mov      qword ptr [rbp + 0x1f], r12                 
  00014048cb2c: call     0x140137ab0                                   ; FUN_140137ab0 (133B)
  00014048cb31: lea      rax, [rip + 0x32676c8]                        ; 0x1436f4200 "2857.5"
  00014048cb38: lea      r12, [rip + 0x32676c7]                        ; 0x1436f4206 .rdata 0x1436f4206 (u32=0x322d0000, f32=1.007e-08, f64=4.6666e-86)
  00014048cb3f: mov      qword ptr [rbp + 0x17], rax                 
  00014048cb43: lea      rcx, [rsi + 0x60]                           
  00014048cb47: mov      qword ptr [rbp + 0x1f], r12                 
  00014048cb4b: lea      rdx, [rbp + 0x17]                           
  00014048cb4f: call     0x140137ab0                                   ; FUN_140137ab0 (133B)
  00014048cb54: lea      rax, [rip + 0x32676ad]                        ; 0x1436f4208 "-2857.5"
  00014048cb5b: mov      qword ptr [rbp + 0x17], rax                 
  00014048cb5f: lea      r13, [rip - 0x27e536]                         ; 0x14020e630 FUN_14020e630 (size=325)
  00014048cb66: lea      rax, [rip + 0x32676a2]                        ; 0x1436f420f .rdata 0x1436f420f (u32=0x6e05a800, f32=1.0341e+28, f64=6.8632e-312)
  00014048cb6d: mov      qword ptr [rsi + 0xf8], r13                 
  00014048cb74: lea      rcx, [r14 + 0x50]                           
  00014048cb78: mov      qword ptr [rbp + 0x1f], rax                 
  00014048cb7c: lea      rdx, [rbp + 0x17]                           
  00014048cb80: call     0x140137ab0                                   ; FUN_140137ab0 (133B)
  00014048cb85: lea      rax, [rip + 0x3267674]                        ; 0x1436f4200 "2857.5"
  00014048cb8c: mov      qword ptr [rbp + 0x1f], r12                 
  00014048cb90: lea      rcx, [r14 + 0x60]                           
  00014048cb94: mov      qword ptr [rbp + 0x17], rax                 
  00014048cb98: lea      rdx, [rbp + 0x17]                           
  00014048cb9c: call     0x140137ab0                                   ; FUN_140137ab0 (133B)
  00014048cba1: mov      qword ptr [r14 + 0xf8], r13                 
  00014048cba8: lea      rax, [rip - 0x27ff3f]                         ; 0x14020cc70 FUN_14020cc70 (size=52)
  00014048cbaf: mov      qword ptr [rbx + 0xb0], rax                 
  00014048cbb6: lea      r11, [rsp + 0xa0]                           
  00014048cbbe: mov      rbx, qword ptr [r11 + 0x30]                 
  00014048cbc2: mov      qword ptr [rdi + 0xb0], rax                 
  00014048cbc9: lea      rax, [rip - 0x201470]                         ; 0x14028b760 FUN_14028b760 (size=165)
  00014048cbd0: mov      rdi, qword ptr [r11 + 0x48]                 
  00014048cbd4: mov      qword ptr [rsi + 0xb0], rax                 
  00014048cbdb: mov      rsi, qword ptr [r11 + 0x40]                 
  00014048cbdf: mov      qword ptr [r14 + 0xb0], rax                 
  00014048cbe6: lea      rax, [rip - 0x27934d]                         ; 0x1402138a0 FUN_1402138a0 (size=50)
  00014048cbed: mov      qword ptr [r15 + 0xb0], rax                 
  00014048cbf4: mov      rsp, r11                                    
  00014048cbf7: pop      r15                                         
  00014048cbf9: pop      r14                                         
  00014048cbfb: pop      r13                                         
  00014048cbfd: pop      r12                                         
  00014048cbff: pop      rbp                                         
  00014048cc00: ret                                                  
