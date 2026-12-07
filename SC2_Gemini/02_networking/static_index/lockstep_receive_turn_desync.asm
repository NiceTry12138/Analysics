
=== FUN_14136f92e @ 0x14136f92e [0x14136f92e..0x14136fc27, total=761B, showing=761B] ===
  00014136f92e: mov      qword ptr [rsp + 0x68], rsi                 
  00014136f933: mov      rsi, qword ptr [rdi]                        
  00014136f936: mov      eax, dword ptr [rsi + 0x10]                 
  00014136f939: and      eax, 0xffff0000                             
  00014136f93e: cmp      eax, 0x10000                                
  00014136f943: jne      0x14136fc20                                 
  00014136f949: inc      dword ptr [rbx + 0x80]                      
  00014136f94f: mov      rax, qword ptr [rdi]                        
  00014136f952: mov      edx, dword ptr [rax + 0x10]                 
  00014136f955: cmp      edx, 0x1002d                                
  00014136f95b: jne      0x14136fae1                                 
  00014136f961: movzx    edx, byte ptr [rsi + 0x28]                  
  00014136f965: lea      rcx, [rbx + 0x30]                           
  00014136f969: xor      r8d, r8d                                    
  00014136f96c: call     0x140935340                                   ; FUN_140935340 (131B)
  00014136f971: movzx    edx, byte ptr [rsi + 0x28]                  
  00014136f975: lea      rcx, [rbx + 0x40]                           
  00014136f979: xor      r8d, r8d                                    
  00014136f97c: call     0x140935340                                   ; FUN_140935340 (131B)
  00014136f981: movzx    edx, byte ptr [rsi + 0x28]                  
  00014136f985: lea      rcx, [rbx + 0x50]                           
  00014136f989: xor      r8d, r8d                                    
  00014136f98c: call     0x140935340                                   ; FUN_140935340 (131B)
  00014136f991: movzx    edx, byte ptr [rsi + 0x28]                  
  00014136f995: xor      r8d, r8d                                    
  00014136f998: mov      rcx, rbp                                    
  00014136f99b: call     0x140935340                                   ; FUN_140935340 (131B)
  00014136f9a0: mov      rdi, qword ptr [rbx]                        
  00014136f9a3: lea      rdx, [rsp + 0x60]                           
  00014136f9a8: movzx    r8d, byte ptr [rsi + 0x28]                  
  00014136f9ad: mov      rcx, rbx                                    
  00014136f9b0: call     qword ptr [rdi + 0x118]                     
  00014136f9b6: movzx    r8d, byte ptr [rsi + 0x28]                  
  00014136f9bb: lea      rdx, [rsp + 0x30]                           
  00014136f9c0: mov      rcx, rbx                                    
  00014136f9c3: movzx    r9d, byte ptr [rax]                         
  00014136f9c7: lea      rax, [rip + 0x1893fea]                        ; 0x142c039b8 "ReceiveTurn-Before-Dispatch-CSessionUserLeaveEvent"
  00014136f9ce: mov      qword ptr [rsp + 0x30], rax                 
  00014136f9d3: lea      rax, [rip + 0x1894010]                        ; 0x142c039ea .rdata 0x142c039ea (u32=0x0, f32=0, f64=1.1671e+180)
  00014136f9da: mov      qword ptr [rsp + 0x38], rax                 
  00014136f9df: call     qword ptr [rdi + 0x410]                     
  00014136f9e5: mov      ecx, dword ptr [rsi + 0x3c]                 
  00014136f9e8: lea      eax, [rcx - 6]                              
  00014136f9eb: test     eax, 0xfffffff7                             
  00014136f9f0: je       0x14136fa3b                                 
  00014136f9f2: test     ecx, ecx                                    
  00014136f9f4: jne      0x14136fad1                                 
  00014136f9fa: cmp      byte ptr [rbx + 0x79], cl                   
  00014136f9fd: je       0x14136fad1                                 
  00014136fa03: mov      rcx, qword ptr [rip + 0x47ca746]              ; 0x145b3a150 DAT_145b3a150 (.bss)
  00014136fa0a: lea      rdx, [rsp + 0x60]                           
  00014136fa0f: mov      rax, qword ptr [rcx]                        
  00014136fa12: call     qword ptr [rax + 0x178]                     
  00014136fa18: movzx    ecx, byte ptr [rax]                         
  00014136fa1b: cmp      byte ptr [rsi + 0x28], cl                   
  00014136fa1e: jne      0x14136fad1                                 
  00014136fa24: movzx    eax, byte ptr [rsi + 0x28]                  
  00014136fa28: mov      dword ptr [rsi + 0x3c], 0xa                 
  00014136fa2f: inc      dword ptr [rbx + rax*4 + 0x314]             
  00014136fa36: jmp      0x14136fc1a                                 
  00014136fa3b: mov      rax, qword ptr [rbx]                        
  00014136fa3e: mov      rcx, rbx                                    
  00014136fa41: call     qword ptr [rax + 0x320]                     
  00014136fa47: test     al, al                                      
  00014136fa49: je       0x14136fa51                                 
  00014136fa4b: cmp      dword ptr [rsi + 0x3c], 0xe                 
  00014136fa4f: jne      0x14136faca                                 
  00014136fa51: mov      rdi, qword ptr [rbx]                        
  00014136fa54: lea      rdx, [rsp + 0x60]                           
  00014136fa59: movzx    r8d, byte ptr [rsi + 0x28]                  
  00014136fa5e: mov      rcx, rbx                                    
  00014136fa61: call     qword ptr [rdi + 0x118]                     
  00014136fa67: cmp      dword ptr [rsi + 0x3c], 0xe                 
  00014136fa6b: lea      rcx, [rip + 0x1893f9e]                        ; 0x142c03a10 "ReceiveTurn-DESYNC"
  00014136fa72: movzx    r9d, byte ptr [rax]                         
  00014136fa76: lea      rax, [rip + 0x1893f73]                        ; 0x142c039f0 "ReceiveTurn-CATCHUP-DESYNC"
  00014136fa7d: cmove    rcx, rax                                    
  00014136fa81: mov      rax, 0xffffffffffffffff                     
  00014136fa88: mov      qword ptr [rsp + 0x30], rcx                 
  00014136fa8d: nop      dword ptr [rax]                             
  00014136fa90: inc      rax                                         
  00014136fa93: cmp      byte ptr [rcx + rax], 0                     
  00014136fa97: jne      0x14136fa90                                 
  00014136fa99: movzx    r8d, byte ptr [rsi + 0x28]                  
  00014136fa9e: lea      rdx, [rsp + 0x30]                           
  00014136faa3: add      rax, rcx                                    
  00014136faa6: mov      rcx, rbx                                    
  00014136faa9: mov      qword ptr [rsp + 0x38], rax                 
  00014136faae: call     qword ptr [rdi + 0x410]                     
  00014136fab4: movzx    edx, byte ptr [rsi + 0x28]                  
  00014136fab8: lea      r8, [rip + 0x1893f69]                         ; 0x142c03a28 "UserLeave"
  00014136fabf: xor      r9d, r9d                                    
  00014136fac2: mov      rcx, rbx                                    
  00014136fac5: call     0x14136b6b0                                   ; FUN_14136b6b0 (215B)
  00014136faca: mov      dword ptr [rsi + 0x3c], 0                   
  00014136fad1: movzx    eax, byte ptr [rsi + 0x28]                  
  00014136fad5: inc      dword ptr [rbx + rax*4 + 0x314]             
  00014136fadc: jmp      0x14136fc1a                                 
  00014136fae1: cmp      edx, 0x10031                                
  00014136fae7: jne      0x14136fb68                                 
  00014136fae9: mov      rdi, qword ptr [rbx]                        
  00014136faec: lea      rdx, [rsp + 0x60]                           
  00014136faf1: movzx    r8d, byte ptr [rsi + 0x28]                  
  00014136faf6: mov      rcx, rbx                                    
  00014136faf9: call     qword ptr [rdi + 0x118]                     
  00014136faff: movzx    r8d, byte ptr [rsi + 0x28]                  
  00014136fb04: lea      rdx, [rsp + 0x30]                           
  00014136fb09: mov      rcx, rbx                                    
  00014136fb0c: movzx    r9d, byte ptr [rax]                         
  00014136fb10: lea      rax, [rip + 0x1893f21]                        ; 0x142c03a38 "ReceiveTurn-CSessionSetHostEvent"
  00014136fb17: mov      qword ptr [rsp + 0x30], rax                 
  00014136fb1c: lea      rax, [rip + 0x1893f35]                        ; 0x142c03a58 .rdata 0x142c03a58 (u32=0x0, f32=0, f64=0)
  00014136fb23: mov      qword ptr [rsp + 0x38], rax                 
  00014136fb28: call     qword ptr [rdi + 0x410]                     
  00014136fb2e: movzx    eax, byte ptr [rsi + 0x28]                  
  00014136fb32: mov      byte ptr [rbx + 0x1364c], 0                 
  00014136fb39: cmp      al, 0x10                                    
  00014136fb3b: jae      0x14136fb4f                                 
  00014136fb3d: mov      byte ptr [rbx + 0x1363d], al                
  00014136fb43: mov      byte ptr [rbx + 0x1363c], 1                 
  00014136fb4a: jmp      0x14136fc1a                                 
  00014136fb4f: cmp      byte ptr [rbx + 0x1363c], 0                 
  00014136fb56: je       0x14136fc1a                                 
  00014136fb5c: mov      byte ptr [rbx + 0x1363c], 0                 
  00014136fb63: jmp      0x14136fc1a                                 
  00014136fb68: cmp      edx, 0x10030                                
  00014136fb6e: jne      0x14136fc1a                                 
  00014136fb74: mov      rdi, qword ptr [rbx]                        
  00014136fb77: lea      rdx, [rsp + 0x60]                           
  00014136fb7c: movzx    r8d, byte ptr [rsi + 0x28]                  
  00014136fb81: mov      rcx, rbx                                    
  00014136fb84: call     qword ptr [rdi + 0x118]                     
  00014136fb8a: movzx    r8d, byte ptr [rsi + 0x28]                  
  00014136fb8f: lea      rdx, [rsp + 0x30]                           
  00014136fb94: mov      rcx, rbx                                    
  00014136fb97: movzx    r9d, byte ptr [rax]                         
  00014136fb9b: lea      rax, [rip + 0x1893ebe]                        ; 0x142c03a60 "ReceiveTurn-CSessionOverEvent"
  00014136fba2: mov      qword ptr [rsp + 0x30], rax                 
  00014136fba7: lea      rax, [rip + 0x1893ecf]                        ; 0x142c03a7d .rdata 0x142c03a7d (u32=0x52000000, f32=1.3744e+11, f64=5.1161e+199)
  00014136fbae: mov      qword ptr [rsp + 0x38], rax                 
  00014136fbb3: call     qword ptr [rdi + 0x410]                     
  00014136fbb9: cmp      dword ptr [rsi + 0x3c], 6                   
  00014136fbbd: jne      0x14136fc1a                                 
  00014136fbbf: mov      rdi, qword ptr [rbx]                        
  00014136fbc2: lea      rdx, [rsp + 0x60]                           
  00014136fbc7: movzx    r8d, byte ptr [rsi + 0x28]                  
  00014136fbcc: mov      rcx, rbx                                    
  00014136fbcf: call     qword ptr [rdi + 0x118]                     
  00014136fbd5: movzx    r8d, byte ptr [rsi + 0x28]                  
  00014136fbda: lea      rdx, [rsp + 0x30]                           
  00014136fbdf: mov      rcx, rbx                                    
  00014136fbe2: movzx    r9d, byte ptr [rax]                         
  00014136fbe6: lea      rax, [rip + 0x1893e93]                        ; 0x142c03a80 "ReceiveTurn-CSessionOverEvent-DESYNC"
  00014136fbed: mov      qword ptr [rsp + 0x30], rax                 
  00014136fbf2: lea      rax, [rip + 0x1893eab]                        ; 0x142c03aa4 .rdata 0x142c03aa4 (u32=0x0, f32=0, f64=1.3561e+248)
  00014136fbf9: mov      qword ptr [rsp + 0x38], rax                 
  00014136fbfe: call     qword ptr [rdi + 0x410]                     
  00014136fc04: movzx    edx, byte ptr [rsi + 0x28]                  
  00014136fc08: lea      r8, [rip + 0x1893e99]                         ; 0x142c03aa8 "SessionOver"
  00014136fc0f: xor      r9d, r9d                                    
  00014136fc12: mov      rcx, rbx                                    
  00014136fc15: call     0x14136b6b0                                   ; FUN_14136b6b0 (215B)
  00014136fc1a: dec      dword ptr [rbx + 0x80]                      
  00014136fc20: mov      rsi, qword ptr [rsp + 0x68]                 
  00014136fc25: mov      al, 1                                       

=== FUN_14136b9af @ 0x14136b9af [0x14136b9af..0x14136be9c, total=1261B, showing=1261B] ===
  00014136b9af: mov      qword ptr [rsp + 0x1008], r13               
  00014136b9b7: mov      qword ptr [rsp + 0x30], rax                 
  00014136b9bc: lea      rdx, [rsp + 0x30]                           
  00014136b9c1: lea      rax, [rip + 0x1897c0f]                        ; 0x142c035d7 .rdata 0x142c035d7 (u32=0x6c702000, f32=1.1612e+27, f64=1.1455e+243)
  00014136b9c8: lea      rcx, [rsp + 0x60]                           
  00014136b9cd: mov      qword ptr [rsp + 0x38], rax                 
  00014136b9d2: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136b9d7: mov      edx, esi                                    
  00014136b9d9: lea      rcx, [rsp + 0x60]                           
  00014136b9de: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  00014136b9e3: lea      rcx, [rip + 0x1897bee]                        ; 0x142c035d8 " players"
  00014136b9ea: mov      qword ptr [rsp + 0x30], rcx                 
  00014136b9ef: lea      rdx, [rsp + 0x30]                           
  00014136b9f4: lea      rcx, [rip + 0x1897be5]                        ; 0x142c035e0 .rdata 0x142c035e0 (u32=0x0, f32=0, f64=0)
  00014136b9fb: mov      qword ptr [rsp + 0x38], rcx                 
  00014136ba00: mov      rcx, rax                                    
  00014136ba03: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136ba08: mov      edx, 0x400                                  
  00014136ba0d: lea      rcx, [rbp + 0xb0]                           
  00014136ba14: mov      r8d, 1                                      
  00014136ba1a: call     0x140134750                                 
  00014136ba1f: test     r12, r12                                    
  00014136ba22: je       0x14136bc85                                 
  00014136ba28: lea      rax, [rip + 0x1749981]                        ; 0x142ab53b0 .rdata 0x142ab53b0 (u32=0xa, f32=1.4013e-44, f64=4.9407e-323)
  00014136ba2f: mov      qword ptr [rsp + 0x30], rax                 
  00014136ba34: lea      rdx, [rsp + 0x30]                           
  00014136ba39: lea      rax, [rip + 0x1749971]                        ; 0x142ab53b1 .rdata 0x142ab53b1 (u32=0x0, f32=0, f64=0)
  00014136ba40: lea      rcx, [rbp + 0xb0]                           
  00014136ba47: mov      qword ptr [rsp + 0x38], rax                 
  00014136ba4c: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136ba51: xor      r13d, r13d                                  
  00014136ba54: cmp      dword ptr [r12 + 8], r13d                   
  00014136ba59: jbe      0x14136bc85                                 
  00014136ba5f: lea      rcx, [rip + 0x1897b82]                        ; 0x142c035e8 "[Desync.Partition<"
  00014136ba66: lea      rdx, [rip + 0x1897b8d]                        ; 0x142c035fa .rdata 0x142c035fa (u32=0x3a3e0000, f32=0.00072479, f64=5.6301e-311)
  00014136ba6d: lea      rbx, [rip + 0x1897b88]                        ; 0x142c035fc .rdata 0x142c035fc (u32=0xa5d3a3e, f32=1.0652e-32, f64=8.5909e-316)
  00014136ba74: lea      rdi, [rip + 0x1897b85]                        ; 0x142c03600 .rdata 0x142c03600 (u32=0x0, f32=0, f64=0)
  00014136ba7b: nop      dword ptr [rax + rax]                       
  00014136ba80: mov      qword ptr [rsp + 0x30], rcx                 
  00014136ba85: lea      rcx, [rbp + 0xb0]                           
  00014136ba8c: mov      qword ptr [rsp + 0x38], rdx                 
  00014136ba91: lea      rdx, [rsp + 0x30]                           
  00014136ba96: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136ba9b: mov      edx, r13d                                   
  00014136ba9e: lea      rcx, [rbp + 0xb0]                           
  00014136baa5: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  00014136baaa: lea      rdx, [rsp + 0x40]                           
  00014136baaf: mov      qword ptr [rsp + 0x40], rbx                 
  00014136bab4: mov      rcx, rax                                    
  00014136bab7: mov      qword ptr [rsp + 0x48], rdi                 
  00014136babc: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136bac1: xor      ebx, ebx                                    
  00014136bac3: xor      esi, esi                                    
  00014136bac5: xor      edi, edi                                    
  00014136bac7: lea      r14d, [rbx + 0x10]                          
  00014136bacb: nop      dword ptr [rax + rax]                       
  00014136bad0: cmp      rbx, qword ptr [r15 + 0x40]                 
  00014136bad4: jb       0x14136bb01                                 
  00014136bad6: lea      rax, [rip + 0x1745bbb]                        ; 0x142ab1698 "Asrt"
  00014136badd: mov      edx, 0x28b                                  
  00014136bae2: lea      r9, [rip + 0x17784c7]                         ; 0x142ae3fb0 "ASSERT(i < count)"
  00014136bae9: mov      qword ptr [rsp + 0x20], rax                 
  00014136baee: lea      r8, [rip + 0x17784d3]                         ; 0x142ae3fc8 "BSN::BitArray<16>::Get"
  00014136baf5: lea      rcx, [rip + 0x1745ba4]                        ; 0x142ab16a0 "D:\work\branches\SC2.5.0.c\Code\Game\Packages\bsnc\2.2.13-forked\noarch\include\BSN\Types.h"
  00014136bafc: call     0x141c075e0                                 
  00014136bb01: mov      rax, rbx                                    
  00014136bb04: movzx    ecx, bl                                     
  00014136bb07: and      cl, 7                                       
  00014136bb0a: shr      rax, 3                                      
  00014136bb0e: mov      edx, 1                                      
  00014136bb13: shl      edx, cl                                     
  00014136bb15: test     byte ptr [rax + r15 + 0x48], dl             
  00014136bb1a: je       0x14136bbe9                                 
  00014136bb20: mov      rcx, qword ptr [r12]                        
  00014136bb24: movzx    eax, word ptr [r12 + r13*2 + 0xc]           
  00014136bb2a: cmp      word ptr [rdi + rcx], ax                    
  00014136bb2e: jne      0x14136bbe9                                 
  00014136bb34: lea      rax, [rip + 0x174b181]                        ; 0x142ab6cbc .rdata 0x142ab6cbc (u32=0x2020, f32=1.1524e-41, f64=5.0281e+223)
  00014136bb3b: mov      qword ptr [rbp - 0x50], rax                 
  00014136bb3f: lea      rdx, [rbp - 0x50]                           
  00014136bb43: lea      rax, [rip + 0x174b174]                        ; 0x142ab6cbe .rdata 0x142ab6cbe (u32=0x633c0000, f32=3.468e+21, f64=3.3552e+251)
  00014136bb4a: lea      rcx, [rbp + 0xb0]                           
  00014136bb51: mov      qword ptr [rbp - 0x48], rax                 
  00014136bb55: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136bb5a: cmp      rbx, qword ptr [r15 + 0x398]                
  00014136bb61: jb       0x14136bb8e                                 
  00014136bb63: lea      rax, [rip + 0x1745b2e]                        ; 0x142ab1698 "Asrt"
  00014136bb6a: mov      edx, 0x19f                                  
  00014136bb6f: lea      r9, [rip + 0x17464f2]                         ; 0x142ab2068 "ASSERT(i < elementCount)"
  00014136bb76: mov      qword ptr [rsp + 0x20], rax                 
  00014136bb7b: lea      r8, [rip + 0x175ac56]                         ; 0x142ac67d8 "BSN::Array<struct NNet::SUserInitialData,16>::operator []"
  00014136bb82: lea      rcx, [rip + 0x1745b17]                        ; 0x142ab16a0 "D:\work\branches\SC2.5.0.c\Code\Game\Packages\bsnc\2.2.13-forked\noarch\include\BSN\Types.h"
  00014136bb89: call     0x141c075e0                                 
  00014136bb8e: lea      rcx, [r15 + 0x3b0]                          
  00014136bb95: mov      rax, 0xffffffffffffffff                     
  00014136bb9c: add      rcx, rsi                                    
  00014136bb9f: mov      qword ptr [rbp - 0x40], rcx                 
  00014136bba3: inc      rax                                         
  00014136bba6: cmp      byte ptr [rcx + rax], 0                     
  00014136bbaa: jne      0x14136bba3                                 
  00014136bbac: add      rcx, rax                                    
  00014136bbaf: lea      rdx, [rbp - 0x40]                           
  00014136bbb3: mov      qword ptr [rbp - 0x38], rcx                 
  00014136bbb7: lea      rcx, [rbp + 0xb0]                           
  00014136bbbe: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136bbc3: lea      rax, [rip + 0x17497e6]                        ; 0x142ab53b0 .rdata 0x142ab53b0 (u32=0xa, f32=1.4013e-44, f64=4.9407e-323)
  00014136bbca: mov      qword ptr [rbp - 0x30], rax                 
  00014136bbce: lea      rdx, [rbp - 0x30]                           
  00014136bbd2: lea      rax, [rip + 0x17497d8]                        ; 0x142ab53b1 .rdata 0x142ab53b1 (u32=0x0, f32=0, f64=0)
  00014136bbd9: lea      rcx, [rbp + 0xb0]                           
  00014136bbe0: mov      qword ptr [rbp - 0x28], rax                 
  00014136bbe4: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136bbe9: inc      rbx                                         
  00014136bbec: add      rdi, 0x10                                   
  00014136bbf0: add      rsi, 0x810                                  
  00014136bbf7: sub      r14, 1                                      
  00014136bbfb: jne      0x14136bad0                                 
  00014136bc01: lea      rax, [rip + 0x1897a00]                        ; 0x142c03608 "[:Desync.Partition<"
  00014136bc08: mov      qword ptr [rbp - 0x20], rax                 
  00014136bc0c: lea      rdx, [rbp - 0x20]                           
  00014136bc10: lea      rax, [rip + 0x1897a04]                        ; 0x142c0361b .rdata 0x142c0361b (u32=0xa5d3e00, f32=1.0652e-32, f64=7.4344e+247)
  00014136bc17: lea      rcx, [rbp + 0xb0]                           
  00014136bc1e: mov      qword ptr [rbp - 0x18], rax                 
  00014136bc22: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136bc27: mov      edx, r13d                                   
  00014136bc2a: lea      rcx, [rbp + 0xb0]                           
  00014136bc31: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  00014136bc36: lea      rcx, [rip + 0x18979df]                        ; 0x142c0361c .rdata 0x142c0361c (u32=0xa5d3e, f32=9.518e-40, f64=1.0744e+277)
  00014136bc3d: mov      qword ptr [rsp + 0x50], rcx                 
  00014136bc42: lea      rdx, [rsp + 0x50]                           
  00014136bc47: lea      rcx, [rip + 0x18979d1]                        ; 0x142c0361f .rdata 0x142c0361f (u32=0x73654400, f32=1.8164e+31, f64=8.6473e-307)
  00014136bc4e: mov      qword ptr [rsp + 0x58], rcx                 
  00014136bc53: mov      rcx, rax                                    
  00014136bc56: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136bc5b: inc      r13d                                        
  00014136bc5e: lea      rcx, [rip + 0x1897983]                        ; 0x142c035e8 "[Desync.Partition<"
  00014136bc65: lea      rdx, [rip + 0x189798e]                        ; 0x142c035fa .rdata 0x142c035fa (u32=0x3a3e0000, f32=0.00072479, f64=5.6301e-311)
  00014136bc6c: lea      rbx, [rip + 0x1897989]                        ; 0x142c035fc .rdata 0x142c035fc (u32=0xa5d3a3e, f32=1.0652e-32, f64=8.5909e-316)
  00014136bc73: lea      rdi, [rip + 0x1897986]                        ; 0x142c03600 .rdata 0x142c03600 (u32=0x0, f32=0, f64=0)
  00014136bc7a: cmp      r13d, dword ptr [r12 + 8]                   
  00014136bc7f: jb       0x14136ba80                                 
  00014136bc85: lea      r8, [rip + 0x1897994]                         ; 0x142c03620 "Desync"
  00014136bc8c: mov      edx, 4                                      
  00014136bc91: lea      r9, [rip + 0x1897990]                         ; 0x142c03628 "A desync occurred:"
  00014136bc98: mov      qword ptr [rsp + 0x20], r8                  
  00014136bc9d: lea      rcx, [rbp + 0x40]                           
  00014136bca1: call     0x14012fc50                                 
  00014136bca6: mov      eax, dword ptr [rbp - 0xc]                  
  00014136bca9: shr      eax, 1                                      
  00014136bcab: test     al, 1                                       
  00014136bcad: mov      dword ptr [rbp + 0xac], 0                   
  00014136bcb7: lea      rax, [rbp - 8]                              
  00014136bcbb: cmovne   rax, qword ptr [rbp - 8]                    
  00014136bcc0: mov      qword ptr [rbp + 0x70], rax                 
  00014136bcc4: mov      eax, dword ptr [rsp + 0x64]                 
  00014136bcc8: shr      eax, 1                                      
  00014136bcca: test     al, 1                                       
  00014136bccc: lea      rax, [rsp + 0x68]                           
  00014136bcd1: cmovne   rax, qword ptr [rsp + 0x68]                 
  00014136bcd7: mov      qword ptr [rbp + 0x78], rax                 
  00014136bcdb: mov      eax, dword ptr [rbp + 0xb4]                 
  00014136bce1: shr      eax, 1                                      
  00014136bce3: test     al, 1                                       
  00014136bce5: lea      rax, [rbp + 0xb8]                           
  00014136bcec: cmovne   rax, qword ptr [rbp + 0xb8]                 
  00014136bcf4: cmp      dword ptr [r15 + 0x82bd4], 0                
  00014136bcfc: mov      qword ptr [rbp + 0x88], rax                 
  00014136bd03: jne      0x14136bd30                                 
  00014136bd05: lea      rax, [rip + 0x1897934]                        ; 0x142c03640 " SelectionLog.txt"
  00014136bd0c: xor      edx, edx                                    
  00014136bd0e: mov      qword ptr [rsp + 0x50], rax                 
  00014136bd13: lea      r8, [rsp + 0x50]                            
  00014136bd18: lea      rax, [rip + 0x1897932]                        ; 0x142c03651 .rdata 0x142c03651 (u32=0x0, f32=0, f64=8.2275e+62)
  00014136bd1f: lea      rcx, [rip - 0xe02a26]                         ; 0x140569300 FUN_140569300 (size=169)
  00014136bd26: mov      qword ptr [rsp + 0x58], rax                 
  00014136bd2b: call     0x1401945f0                                   ; FUN_1401945f0 (343B)
  00014136bd30: lea      rsi, [r15 + 0x141f0]                        
  00014136bd37: lea      rdi, [rsi + 0x38]                           
  00014136bd3b: mov      rcx, rdi                                    
  00014136bd3e: call     0x1401845d0                                 
  00014136bd43: test     al, al                                      
  00014136bd45: je       0x14136be67                                 
  00014136bd4b: mov      rcx, rsi                                    
  00014136bd4e: call     0x14018d060                                 
  00014136bd53: mov      ebx, dword ptr [r15 + 0x95ee8]              
  00014136bd5a: mov      edx, 4                                      
  00014136bd5f: mov      rcx, rsi                                    
  00014136bd62: call     0x140124340                                   ; FUN_140124340 (143B)
  00014136bd67: mov      dword ptr [rax], ebx                        
  00014136bd69: mov      r12d, dword ptr [r15 + 0x95ee8]             
  00014136bd70: mov      r13, qword ptr [r15 + 0x95ef8]              
  00014136bd77: test     r12d, r12d                                  
  00014136bd7a: je       0x14136be3b                                 
  00014136bd80: mov      rdi, r13                                    
  00014136bd83: mov      edx, 4                                      
  00014136bd88: mov      rcx, rsi                                    
  00014136bd8b: dec      r12d                                        
  00014136bd8e: add      r13, 0x20                                   
  00014136bd92: mov      ebx, dword ptr [rdi]                        
  00014136bd94: call     0x140124340                                   ; FUN_140124340 (143B)
  00014136bd99: mov      edx, 4                                      
  00014136bd9e: mov      rcx, rsi                                    
  00014136bda1: mov      dword ptr [rax], ebx                        
  00014136bda3: mov      ebx, dword ptr [rdi + 8]                    
  00014136bda6: call     0x140124340                                   ; FUN_140124340 (143B)
  00014136bdab: mov      dword ptr [rax], ebx                        
  00014136bdad: mov      r14d, dword ptr [rdi + 8]                   
  00014136bdb1: mov      r15, qword ptr [rdi + 0x18]                 
  00014136bdb5: test     r14d, r14d                                  
  00014136bdb8: je       0x14136be27                                 
  00014136bdba: nop      word ptr [rax + rax]                        
  00014136bdc0: mov      rdi, r15                                    
  00014136bdc3: mov      edx, 4                                      
  00014136bdc8: mov      rcx, rsi                                    
  00014136bdcb: add      r15, 0x410                                  
  00014136bdd2: mov      ebx, dword ptr [rdi]                        
  00014136bdd4: call     0x140124340                                   ; FUN_140124340 (143B)
  00014136bdd9: mov      edx, 2                                      
  00014136bdde: mov      rcx, rsi                                    
  00014136bde1: mov      dword ptr [rax], ebx                        
  00014136bde3: movzx    ebx, word ptr [rdi + 4]                     
  00014136bde7: call     0x140124340                                   ; FUN_140124340 (143B)
  00014136bdec: mov      edx, 4                                      
  00014136bdf1: mov      rcx, rsi                                    
  00014136bdf4: mov      word ptr [rax], bx                          
  00014136bdf7: lea      rbx, [rdi + 8]                              
  00014136bdfb: mov      edi, dword ptr [rdi + 8]                    
  00014136bdfe: call     0x140124340                                   ; FUN_140124340 (143B)
  00014136be03: mov      edx, edi                                    
  00014136be05: mov      r8b, 1                                      
  00014136be08: mov      rcx, rbx                                    
  00014136be0b: mov      dword ptr [rax], edi                        
  00014136be0d: call     0x1405693b0                                   ; FUN_1405693b0 (190B)
  00014136be12: lea      rdx, [rbx + 8]                              
  00014136be16: mov      r8d, edi                                    
  00014136be19: mov      rcx, rsi                                    
  00014136be1c: call     0x14018cdc0                                   ; FUN_14018cdc0 (40B)
  00014136be21: add      r14d, -1                                    
  00014136be25: jne      0x14136bdc0                                 
  00014136be27: test     r12d, r12d                                  
  00014136be2a: jne      0x14136bd80                                 
  00014136be30: mov      r15, qword ptr [rbp + 0xf30]                
  00014136be37: lea      rdi, [rsi + 0x38]                           
  00014136be3b: mov      ebx, dword ptr [r15 + 0x95f00]              
  00014136be42: mov      edx, 4                                      
  00014136be47: mov      rcx, rsi                                    
  00014136be4a: call     0x140124340                                   ; FUN_140124340 (143B)
  00014136be4f: mov      edx, 4                                      
  00014136be54: mov      rcx, rsi                                    
  00014136be57: mov      dword ptr [rax], ebx                        
  00014136be59: mov      ebx, dword ptr [r15 + 0x95f04]              
  00014136be60: call     0x140124340                                   ; FUN_140124340 (143B)
  00014136be65: mov      dword ptr [rax], ebx                        
  00014136be67: lea      rcx, [rbp + 0x40]                           
  00014136be6b: call     0x140132180                                   ; FUN_140132180 (147B)
  00014136be70: mov      rcx, rdi                                    
  00014136be73: call     0x1401845d0                                 
  00014136be78: mov      r14, qword ptr [rsp + 0x1000]               
  00014136be80: mov      r13, qword ptr [rsp + 0x1008]               
  00014136be88: mov      rdi, qword ptr [rsp + 0x1048]               
  00014136be90: mov      rbx, qword ptr [rsp + 0x1038]               
  00014136be98: test     al, al                                      
  00014136be9a: je       0x14136bea5                                 

=== FUN_14136bfac @ 0x14136bfac [0x14136bfac..0x14136c8d6, total=2346B, showing=2346B] ===
  00014136bfac: mov      qword ptr [rsp + 0x1238], rbx               
  00014136bfb4: mov      qword ptr [rsp + 0x1200], rsi               
  00014136bfbc: mov      esi, eax                                    
  00014136bfbe: mov      qword ptr [rsp + 0x11f8], r12               
  00014136bfc6: lea      r12, [rcx + 0x95f28]                        
  00014136bfcd: shr      esi, 0x10                                   
  00014136bfd0: xor      si, ax                                      
  00014136bfd3: mov      qword ptr [rsp + 0x11f0], r14               
  00014136bfdb: mov      rax, qword ptr [rcx]                        
  00014136bfde: call     qword ptr [rax + 0x1c0]                     
  00014136bfe4: xor      r8d, r8d                                    
  00014136bfe7: lea      rcx, [rbp + 0x20]                           
  00014136bfeb: mov      ebx, dword ptr [rax + 0x8108]               
  00014136bff1: lea      edx, [r8 + 0x40]                            
  00014136bff5: call     0x140134750                                 
  00014136bffa: lea      rax, [rip + 0x189756f]                        ; 0x142c03570 "(id = "
  00014136c001: mov      qword ptr [rsp + 0x30], rax                 
  00014136c006: lea      rdx, [rsp + 0x30]                           
  00014136c00b: lea      rax, [rip + 0x1897564]                        ; 0x142c03576 .rdata 0x142c03576 (u32=0x202c0000, f32=1.4569e-19, f64=3.9043e+233)
  00014136c012: lea      rcx, [rbp + 0x20]                           
  00014136c016: mov      qword ptr [rsp + 0x38], rax                 
  00014136c01b: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c020: mov      edx, ebx                                    
  00014136c022: lea      rcx, [rbp + 0x20]                           
  00014136c026: call     0x14012fb60                                   ; FUN_14012fb60 (185B)
  00014136c02b: mov      rbx, rax                                    
  00014136c02e: lea      rdx, [rsp + 0x30]                           
  00014136c033: lea      rax, [rip + 0x189753e]                        ; 0x142c03578 ", loop = "
  00014136c03a: mov      rcx, rbx                                    
  00014136c03d: mov      qword ptr [rsp + 0x30], rax                 
  00014136c042: lea      rax, [rip + 0x1897538]                        ; 0x142c03581 .rdata 0x142c03581 (u32=0x0, f32=0, f64=1.4917e-154)
  00014136c049: mov      qword ptr [rsp + 0x38], rax                 
  00014136c04e: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c053: mov      ecx, dword ptr [r15 + 0x82bd4]              
  00014136c05a: lea      rdx, [rsp + 0x40]                           
  00014136c05f: mov      qword ptr [rsp + 0x40], rcx                 
  00014136c064: xor      r14d, r14d                                  
  00014136c067: mov      rcx, rbx                                    
  00014136c06a: mov      dword ptr [rsp + 0x48], r14d                
  00014136c06f: mov      byte ptr [rsp + 0x4c], r14b                 
  00014136c074: call     0x14013b6e0                                   ; FUN_14013b6e0 (68B)
  00014136c079: lea      rcx, [rip + 0x1745bf4]                        ; 0x142ab1c74 .rdata 0x142ab1c74 (u32=0x29, f32=5.7453e-44, f64=5.0261e+180)
  00014136c080: mov      qword ptr [rsp + 0x30], rcx                 
  00014136c085: lea      rdx, [rsp + 0x30]                           
  00014136c08a: lea      rcx, [rip + 0x1745be4]                        ; 0x142ab1c75 .rdata 0x142ab1c75 (u32=0x42000000, f32=32, f64=9.5459e-307)
  00014136c091: mov      qword ptr [rsp + 0x38], rcx                 
  00014136c096: mov      rcx, rax                                    
  00014136c099: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c09e: lea      edx, [r14 + 0x40]                           
  00014136c0a2: lea      r8d, [r14 + 1]                              
  00014136c0a6: lea      rcx, [rbp - 0x30]                           
  00014136c0aa: call     0x140134750                                 
  00014136c0af: lea      rax, [rip + 0x1897782]                        ; 0x142c03838 " on game loop "
  00014136c0b6: mov      qword ptr [rsp + 0x30], rax                 
  00014136c0bb: lea      rdx, [rsp + 0x30]                           
  00014136c0c0: lea      rax, [rip + 0x189777f]                        ; 0x142c03846 .rdata 0x142c03846 (u32=0x61470000, f32=2.2943e+20, f64=5.146e+58)
  00014136c0c7: lea      rcx, [rbp - 0x30]                           
  00014136c0cb: mov      qword ptr [rsp + 0x38], rax                 
  00014136c0d0: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c0d5: mov      eax, dword ptr [r15 + 0x82bd4]              
  00014136c0dc: lea      rdx, [rsp + 0x40]                           
  00014136c0e1: lea      rcx, [rbp - 0x30]                           
  00014136c0e5: mov      qword ptr [rsp + 0x40], rax                 
  00014136c0ea: mov      dword ptr [rsp + 0x48], r14d                
  00014136c0ef: mov      byte ptr [rsp + 0x4c], r14b                 
  00014136c0f4: call     0x14013b6e0                                   ; FUN_14013b6e0 (68B)
  00014136c0f9: mov      edx, 0x1000                                 
  00014136c0fe: lea      r8d, [r14 + 1]                              
  00014136c102: lea      rcx, [rbp + 0xe0]                           
  00014136c109: call     0x140134750                                 
  00014136c10e: lea      rax, [rip + 0x1897733]                        ; 0x142c03848 "Game Loop: "
  00014136c115: mov      qword ptr [rsp + 0x30], rax                 
  00014136c11a: lea      rdx, [rsp + 0x30]                           
  00014136c11f: lea      rax, [rip + 0x189772d]                        ; 0x142c03853 .rdata 0x142c03853 (u32=0x0, f32=0, f64=6.0042e+19)
  00014136c126: lea      rcx, [rbp + 0xe0]                           
  00014136c12d: mov      qword ptr [rsp + 0x38], rax                 
  00014136c132: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c137: mov      edx, dword ptr [r15 + 0x82bd4]              
  00014136c13e: lea      rcx, [rbp + 0xe0]                           
  00014136c145: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  00014136c14a: lea      rax, [rip + 0x1897707]                        ; 0x142c03858 .rdata 0x142c03858 (u32=0x65440a0a, f32=5.7861e+22, f64=9.2007e+170)
  00014136c151: mov      qword ptr [rsp + 0x30], rax                 
  00014136c156: lea      rdx, [rsp + 0x30]                           
  00014136c15b: lea      rax, [rip + 0x18976ff]                        ; 0x142c03861 .rdata 0x142c03861 (u32=0xa000000, f32=6.163e-33, f64=1.5034e-154)
  00014136c162: lea      rcx, [rbp + 0xe0]                           
  00014136c169: mov      qword ptr [rsp + 0x38], rax                 
  00014136c16e: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c173: lea      rax, [rip + 0x18976ea]                        ; 0x142c03864 .rdata 0x142c03864 (u32=0x20200a, f32=2.9502e-39, f64=6.0135e-154)
  00014136c17a: lea      rcx, [rip + 0x18976e6]                        ; 0x142c03867 .rdata 0x142c03867 (u32=0x20202000, f32=1.3563e-19, f64=9.9174e+260)
  00014136c181: cmp      di, si                                      
  00014136c184: je       0x14136c20c                                 
  00014136c18a: mov      qword ptr [rsp + 0x38], rcx                 
  00014136c18f: lea      rdx, [rsp + 0x30]                           
  00014136c194: lea      rcx, [rbp + 0xe0]                           
  00014136c19b: mov      qword ptr [rsp + 0x30], rax                 
  00014136c1a0: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c1a5: movzx    edx, si                                     
  00014136c1a8: lea      rcx, [rbp + 0xe0]                           
  00014136c1af: call     0x1401d4ab0                                   ; FUN_1401d4ab0 (130B)
  00014136c1b4: mov      rbx, rax                                    
  00014136c1b7: lea      rdx, [rsp + 0x30]                           
  00014136c1bc: lea      rax, [rip + 0x18976a5]                        ; 0x142c03868 "      vs.  "
  00014136c1c3: mov      rcx, rbx                                    
  00014136c1c6: mov      qword ptr [rsp + 0x30], rax                 
  00014136c1cb: lea      rax, [rip + 0x18976a1]                        ; 0x142c03873 .rdata 0x142c03873 (u32=0x0, f32=0, f64=6.0133e-154)
  00014136c1d2: mov      qword ptr [rsp + 0x38], rax                 
  00014136c1d7: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c1dc: movzx    edx, di                                     
  00014136c1df: mov      rcx, rbx                                    
  00014136c1e2: call     0x1401d4ab0                                   ; FUN_1401d4ab0 (130B)
  00014136c1e7: lea      rcx, [rip + 0x189768a]                        ; 0x142c03878 "      GameSyncValue"
  00014136c1ee: mov      qword ptr [rsp + 0x30], rcx                 
  00014136c1f3: lea      rdx, [rsp + 0x30]                           
  00014136c1f8: lea      rcx, [rip + 0x189768c]                        ; 0x142c0388b .rdata 0x142c0388b (u32=0x0, f32=0, f64=9.9171e+260)
  00014136c1ff: mov      qword ptr [rsp + 0x38], rcx                 
  00014136c204: mov      rcx, rax                                    
  00014136c207: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c20c: test     r13, r13                                    
  00014136c20f: je       0x14136c3df                                 
  00014136c215: xor      bl, bl                                      
  00014136c217: lea      rsi, [r13 + 8]                              
  00014136c21b: xor      edi, edi                                    
  00014136c21d: lea      rax, [rip + 0x1745474]                        ; 0x142ab1698 "Asrt"
  00014136c224: mov      r15, r12                                    
  00014136c227: sub      r15, r13                                    
  00014136c22a: nop      word ptr [rax + rax]                        
  00014136c230: cmp      rdi, qword ptr [r12]                        
  00014136c234: jb       0x14136c261                                 
  00014136c236: lea      r9, [rip + 0x1745e2b]                         ; 0x142ab2068 "ASSERT(i < elementCount)"
  00014136c23d: mov      qword ptr [rsp + 0x20], rax                 
  00014136c242: lea      r8, [rip + 0x175a3b7]                         ; 0x142ac6600 "BSN::Array<unsigned int,255>::operator []"
  00014136c249: mov      edx, 0x19f                                  
  00014136c24e: lea      rcx, [rip + 0x174544b]                        ; 0x142ab16a0 "D:\work\branches\SC2.5.0.c\Code\Game\Packages\bsnc\2.2.13-forked\noarch\include\BSN\Types.h"
  00014136c255: call     0x141c075e0                                 
  00014136c25a: lea      rax, [rip + 0x1745437]                        ; 0x142ab1698 "Asrt"
  00014136c261: cmp      rdi, qword ptr [r13]                        
  00014136c265: jb       0x14136c28b                                 
  00014136c267: lea      r9, [rip + 0x1745dfa]                         ; 0x142ab2068 "ASSERT(i < elementCount)"
  00014136c26e: mov      qword ptr [rsp + 0x20], rax                 
  00014136c273: lea      r8, [rip + 0x175a386]                         ; 0x142ac6600 "BSN::Array<unsigned int,255>::operator []"
  00014136c27a: mov      edx, 0x19f                                  
  00014136c27f: lea      rcx, [rip + 0x174541a]                        ; 0x142ab16a0 "D:\work\branches\SC2.5.0.c\Code\Game\Packages\bsnc\2.2.13-forked\noarch\include\BSN\Types.h"
  00014136c286: call     0x141c075e0                                 
  00014136c28b: mov      eax, dword ptr [r15 + rsi]                  
  00014136c28f: cmp      dword ptr [rsi], eax                        
  00014136c291: je       0x14136c3a4                                 
  00014136c297: lea      rax, [rip + 0x18975c6]                        ; 0x142c03864 .rdata 0x142c03864 (u32=0x20200a, f32=2.9502e-39, f64=6.0135e-154)
  00014136c29e: mov      qword ptr [rsp + 0x30], rax                 
  00014136c2a3: lea      rdx, [rsp + 0x30]                           
  00014136c2a8: lea      rax, [rip + 0x18975b8]                        ; 0x142c03867 .rdata 0x142c03867 (u32=0x20202000, f32=1.3563e-19, f64=9.9174e+260)
  00014136c2af: lea      rcx, [rbp + 0xe0]                           
  00014136c2b6: mov      qword ptr [rsp + 0x38], rax                 
  00014136c2bb: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c2c0: cmp      rdi, qword ptr [r12]                        
  00014136c2c4: jb       0x14136c2f1                                 
  00014136c2c6: lea      rax, [rip + 0x17453cb]                        ; 0x142ab1698 "Asrt"
  00014136c2cd: mov      edx, 0x19f                                  
  00014136c2d2: lea      r9, [rip + 0x1745d8f]                         ; 0x142ab2068 "ASSERT(i < elementCount)"
  00014136c2d9: mov      qword ptr [rsp + 0x20], rax                 
  00014136c2de: lea      r8, [rip + 0x175a31b]                         ; 0x142ac6600 "BSN::Array<unsigned int,255>::operator []"
  00014136c2e5: lea      rcx, [rip + 0x17453b4]                        ; 0x142ab16a0 "D:\work\branches\SC2.5.0.c\Code\Game\Packages\bsnc\2.2.13-forked\noarch\include\BSN\Types.h"
  00014136c2ec: call     0x141c075e0                                 
  00014136c2f1: mov      edx, dword ptr [r15 + rsi]                  
  00014136c2f5: lea      rcx, [rbp + 0xe0]                           
  00014136c2fc: call     0x14012fb60                                   ; FUN_14012fb60 (185B)
  00014136c301: mov      rbx, rax                                    
  00014136c304: lea      rdx, [rsp + 0x40]                           
  00014136c309: lea      rax, [rip + 0x1897580]                        ; 0x142c03890 "  vs.  "
  00014136c310: mov      rcx, rbx                                    
  00014136c313: mov      qword ptr [rsp + 0x40], rax                 
  00014136c318: lea      rax, [rip + 0x1897578]                        ; 0x142c03897 .rdata 0x142c03897 (u32=0x20200a00, f32=1.3556e-19, f64=1.8753e-152)
  00014136c31f: mov      qword ptr [rsp + 0x48], rax                 
  00014136c324: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c329: cmp      rdi, qword ptr [r13]                        
  00014136c32d: jb       0x14136c35a                                 
  00014136c32f: lea      rax, [rip + 0x1745362]                        ; 0x142ab1698 "Asrt"
  00014136c336: mov      edx, 0x19f                                  
  00014136c33b: lea      r9, [rip + 0x1745d26]                         ; 0x142ab2068 "ASSERT(i < elementCount)"
  00014136c342: mov      qword ptr [rsp + 0x20], rax                 
  00014136c347: lea      r8, [rip + 0x175a2b2]                         ; 0x142ac6600 "BSN::Array<unsigned int,255>::operator []"
  00014136c34e: lea      rcx, [rip + 0x174534b]                        ; 0x142ab16a0 "D:\work\branches\SC2.5.0.c\Code\Game\Packages\bsnc\2.2.13-forked\noarch\include\BSN\Types.h"
  00014136c355: call     0x141c075e0                                 
  00014136c35a: mov      edx, dword ptr [rsi]                        
  00014136c35c: mov      rcx, rbx                                    
  00014136c35f: call     0x14012fb60                                   ; FUN_14012fb60 (185B)
  00014136c364: mov      rbx, rax                                    
  00014136c367: lea      rdx, [rsp + 0x50]                           
  00014136c36c: lea      rax, [rip + 0x174a949]                        ; 0x142ab6cbc .rdata 0x142ab6cbc (u32=0x2020, f32=1.1524e-41, f64=5.0281e+223)
  00014136c373: mov      rcx, rbx                                    
  00014136c376: mov      qword ptr [rsp + 0x50], rax                 
  00014136c37b: lea      rax, [rip + 0x174a93c]                        ; 0x142ab6cbe .rdata 0x142ab6cbe (u32=0x633c0000, f32=3.468e+21, f64=3.3552e+251)
  00014136c382: mov      qword ptr [rsp + 0x58], rax                 
  00014136c387: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c38c: lea      rdx, [rbp + 0x1148]                         
  00014136c393: mov      dword ptr [rbp + 0x1148], r14d              
  00014136c39a: mov      rcx, rbx                                    
  00014136c39d: call     0x1404fa590                                   ; FUN_1404fa590 (35B)
  00014136c3a2: mov      bl, 1                                       
  00014136c3a4: inc      r14d                                        
  00014136c3a7: lea      rax, [rip + 0x17452ea]                        ; 0x142ab1698 "Asrt"
  00014136c3ae: inc      rdi                                         
  00014136c3b1: add      rsi, 4                                      
  00014136c3b5: cmp      r14d, 0x4a                                  
  00014136c3b9: jl       0x14136c230                                 
  00014136c3bf: mov      r15, qword ptr [rbp + 0x1130]               
  00014136c3c6: test     bl, bl                                      
  00014136c3c8: jne      0x14136c408                                 
  00014136c3ca: lea      rax, [rip + 0x18974c7]                        ; 0x142c03898 .rdata 0x142c03898 (u32=0x2820200a, f32=8.8887e-15, f64=2.0325e+174)
  00014136c3d1: mov      qword ptr [rsp + 0x50], rax                 
  00014136c3d6: lea      rax, [rip + 0x18974e0]                        ; 0x142c038bd .rdata 0x142c038bd (u32=0xa000000, f32=6.163e-33, f64=4.5524e+169)
  00014136c3dd: jmp      0x14136c3f2                                 
  00014136c3df: lea      rax, [rip + 0x18974da]                        ; 0x142c038c0 .rdata 0x142c038c0 (u32=0x2820200a, f32=8.8887e-15, f64=6.4634e+170)
  00014136c3e6: mov      qword ptr [rsp + 0x50], rax                 
  00014136c3eb: lea      rax, [rip + 0x18974f9]                        ; 0x142c038eb .rdata 0x142c038eb (u32=0x0, f32=0, f64=2.648e+233)
  00014136c3f2: lea      rdx, [rsp + 0x50]                           
  00014136c3f7: mov      qword ptr [rsp + 0x58], rax                 
  00014136c3fc: lea      rcx, [rbp + 0xe0]                           
  00014136c403: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c408: mov      edx, dword ptr [r15 + 0x95ee8]              
  00014136c40f: lea      r9, [rip + 0x1748f9a]                         ; 0x142ab53b0 .rdata 0x142ab53b0 (u32=0xa, f32=1.4013e-44, f64=4.9407e-323)
  00014136c416: mov      esi, dword ptr [r15 + 0x95f04]              
  00014136c41d: lea      r10, [rip + 0x1748f8d]                        ; 0x142ab53b1 .rdata 0x142ab53b1 (u32=0x0, f32=0, f64=0)
  00014136c424: xor      r12d, r12d                                  
  00014136c427: mov      r14d, edx                                   
  00014136c42a: test     edx, edx                                    
  00014136c42c: je       0x14136c62a                                 
  00014136c432: mov      r8, qword ptr [r15 + 0x95ef8]               
  00014136c439: nop      dword ptr [rax]                             
  00014136c440: xor      eax, eax                                    
  00014136c442: lea      ecx, [rsi + 1]                              
  00014136c445: cmp      ecx, edx                                    
  00014136c447: cmovne   eax, ecx                                    
  00014136c44a: mov      esi, eax                                    
  00014136c44c: shl      rax, 5                                      
  00014136c450: cmp      dword ptr [rax + r8 + 8], r12d              
  00014136c455: jne      0x14136c467                                 
  00014136c457: lea      eax, [r14 - 1]                              
  00014136c45b: mov      r14d, eax                                   
  00014136c45e: test     eax, eax                                    
  00014136c460: jne      0x14136c440                                 
  00014136c462: jmp      0x14136c62a                                 
  00014136c467: lea      rbx, [rip + 0x189736a]                        ; 0x142c037d8 "Desync.History.GameChecksums.Turn<"
  00014136c46e: lea      rdi, [rip + 0x1897385]                        ; 0x142c037fa .rdata 0x142c037fa (u32=0x0, f32=0, f64=6.0323e-86)
  00014136c475: lea      rdx, [rsp + 0x50]                           
  00014136c47a: mov      qword ptr [rsp + 0x50], r9                  
  00014136c47f: lea      rcx, [rbp + 0xe0]                           
  00014136c486: mov      qword ptr [rsp + 0x58], r10                 
  00014136c48b: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c490: mov      edx, 0x40                                   
  00014136c495: lea      rcx, [rbp - 0x80]                           
  00014136c499: lea      r8d, [rdx - 0x3f]                           
  00014136c49d: call     0x140134750                                 
  00014136c4a2: lea      rdx, [rsp + 0x30]                           
  00014136c4a7: mov      qword ptr [rsp + 0x30], rbx                 
  00014136c4ac: lea      rcx, [rbp - 0x80]                           
  00014136c4b0: mov      qword ptr [rsp + 0x38], rdi                 
  00014136c4b5: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c4ba: mov      rax, qword ptr [r15 + 0x95ef8]              
  00014136c4c1: lea      rcx, [rbp - 0x80]                           
  00014136c4c5: mov      r13d, esi                                   
  00014136c4c8: shl      r13, 5                                      
  00014136c4cc: mov      edx, dword ptr [rax + r13]                  
  00014136c4d0: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  00014136c4d5: mov      rbx, rax                                    
  00014136c4d8: lea      rdx, [rsp + 0x40]                           
  00014136c4dd: lea      rax, [rip + 0x189731c]                        ; 0x142c03800 ">.GameLoop<"
  00014136c4e4: mov      rcx, rbx                                    
  00014136c4e7: mov      qword ptr [rsp + 0x40], rax                 
  00014136c4ec: lea      rax, [rip + 0x1897318]                        ; 0x142c0380b .rdata 0x142c0380b (u32=0x0, f32=0, f64=7.4344e+247)
  00014136c4f3: mov      qword ptr [rsp + 0x48], rax                 
  00014136c4f8: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c4fd: mov      ecx, r12d                                   
  00014136c500: imul     rdi, rcx, 0x410                             
  00014136c507: mov      rcx, qword ptr [r15 + 0x95ef8]              
  00014136c50e: mov      rdx, qword ptr [rcx + r13 + 0x18]           
  00014136c513: mov      rcx, rbx                                    
  00014136c516: mov      edx, dword ptr [rdi + rdx]                  
  00014136c519: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  00014136c51e: lea      rcx, [rip + 0x1745267]                        ; 0x142ab178c .rdata 0x142ab178c (u32=0x3e, f32=8.6881e-44, f64=3.0632e-322)
  00014136c525: mov      qword ptr [rsp + 0x60], rcx                 
  00014136c52a: lea      rdx, [rsp + 0x60]                           
  00014136c52f: lea      rcx, [rip + 0x1745257]                        ; 0x142ab178d .rdata 0x142ab178d (u32=0x0, f32=0, f64=7.2911e-304)
  00014136c536: mov      qword ptr [rsp + 0x68], rcx                 
  00014136c53b: mov      rcx, rax                                    
  00014136c53e: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c543: mov      edx, dword ptr [rbp - 0x80]                 
  00014136c546: lea      rcx, [rbp - 0x78]                           
  00014136c54a: mov      eax, dword ptr [rbp - 0x7c]                 
  00014136c54d: lea      r8, [rsp + 0x70]                            
  00014136c552: shr      edx, 2                                      
  00014136c555: shr      eax, 1                                      
  00014136c557: test     al, 1                                       
  00014136c559: mov      eax, edx                                    
  00014136c55b: cmovne   rcx, qword ptr [rbp - 0x78]                 
  00014136c560: add      rax, rcx                                    
  00014136c563: mov      qword ptr [rsp + 0x70], rcx                 
  00014136c568: mov      qword ptr [rsp + 0x78], rax                 
  00014136c56d: lea      rcx, [rbp + 0xe0]                           
  00014136c574: mov      rax, qword ptr [r15 + 0x95ef8]              
  00014136c57b: mov      rdx, qword ptr [rax + r13 + 0x18]           
  00014136c580: add      rdx, 8                                      
  00014136c584: add      rdx, rdi                                    
  00014136c587: call     0x14135ae00                                   ; FUN_14135ae00 (115B)
  00014136c58c: mov      eax, dword ptr [rbp - 0x7c]                 
  00014136c58f: test     al, 2                                       
  00014136c591: je       0x14136c5a2                                 
  00014136c593: test     al, 1                                       
  00014136c595: je       0x14136c5a2                                 
  00014136c597: mov      rcx, qword ptr [rbp - 0x78]                 
  00014136c59b: xor      edx, edx                                    
  00014136c59d: call     0x140133800                                   ; FUN_140133800 (39B)
  00014136c5a2: mov      rdx, qword ptr [r15 + 0x95ef8]              
  00014136c5a9: inc      r12d                                        
  00014136c5ac: cmp      r12d, dword ptr [rdx + r13 + 8]             
  00014136c5b1: jb       0x14136c5f7                                 
  00014136c5b3: lea      eax, [r14 - 1]                              
  00014136c5b7: xor      r12d, r12d                                  
  00014136c5ba: mov      r14d, eax                                   
  00014136c5bd: test     eax, eax                                    
  00014136c5bf: je       0x14136c5f7                                 
  00014136c5c1: mov      r8d, dword ptr [r15 + 0x95ee8]              
  00014136c5c8: nop      dword ptr [rax + rax]                       
  00014136c5d0: lea      ecx, [rsi + 1]                              
  00014136c5d3: xor      eax, eax                                    
  00014136c5d5: cmp      ecx, r8d                                    
  00014136c5d8: cmovne   eax, ecx                                    
  00014136c5db: mov      ecx, eax                                    
  00014136c5dd: mov      esi, eax                                    
  00014136c5df: shl      rax, 5                                      
  00014136c5e3: cmp      dword ptr [rax + rdx + 8], r12d             
  00014136c5e8: jne      0x14136c5f7                                 
  00014136c5ea: lea      eax, [r14 - 1]                              
  00014136c5ee: mov      esi, ecx                                    
  00014136c5f0: mov      r14d, eax                                   
  00014136c5f3: test     eax, eax                                    
  00014136c5f5: jne      0x14136c5d0                                 
  00014136c5f7: lea      rbx, [rip + 0x18971da]                        ; 0x142c037d8 "Desync.History.GameChecksums.Turn<"
  00014136c5fe: lea      rdi, [rip + 0x18971f5]                        ; 0x142c037fa .rdata 0x142c037fa (u32=0x0, f32=0, f64=6.0323e-86)
  00014136c605: lea      r9, [rip + 0x1748da4]                         ; 0x142ab53b0 .rdata 0x142ab53b0 (u32=0xa, f32=1.4013e-44, f64=4.9407e-323)
  00014136c60c: lea      r10, [rip + 0x1748d9e]                        ; 0x142ab53b1 .rdata 0x142ab53b1 (u32=0x0, f32=0, f64=0)
  00014136c613: test     r14d, r14d                                  
  00014136c616: jne      0x14136c475                                 
  00014136c61c: lea      r9, [rip + 0x1748d8d]                         ; 0x142ab53b0 .rdata 0x142ab53b0 (u32=0xa, f32=1.4013e-44, f64=4.9407e-323)
  00014136c623: lea      r10, [rip + 0x1748d87]                        ; 0x142ab53b1 .rdata 0x142ab53b1 (u32=0x0, f32=0, f64=0)
  00014136c62a: mov      edx, dword ptr [r15 + 0x95ec8]              
  00014136c631: xor      r12d, r12d                                  
  00014136c634: mov      esi, dword ptr [r15 + 0x95ee4]              
  00014136c63b: mov      r14d, edx                                   
  00014136c63e: test     edx, edx                                    
  00014136c640: je       0x14136c82a                                 
  00014136c646: mov      r8, qword ptr [r15 + 0x95ed8]               
  00014136c64d: nop      dword ptr [rax]                             
  00014136c650: xor      eax, eax                                    
  00014136c652: lea      ecx, [rsi + 1]                              
  00014136c655: cmp      ecx, edx                                    
  00014136c657: cmovne   eax, ecx                                    
  00014136c65a: mov      esi, eax                                    
  00014136c65c: shl      rax, 5                                      
  00014136c660: cmp      dword ptr [rax + r8 + 8], r12d              
  00014136c665: jne      0x14136c677                                 
  00014136c667: lea      eax, [r14 - 1]                              
  00014136c66b: mov      r14d, eax                                   
  00014136c66e: test     eax, eax                                    
  00014136c670: jne      0x14136c650                                 
  00014136c672: jmp      0x14136c82a                                 
  00014136c677: lea      rbx, [rip + 0x1897192]                        ; 0x142c03810 "Desync.History.SessionChecksums.Turn<"
  00014136c67e: lea      rdi, [rip + 0x18971b0]                        ; 0x142c03835 .rdata 0x142c03835 (u32=0x20000000, f32=1.0842e-19, f64=5.7195e+188)
  00014136c685: lea      rdx, [rsp + 0x70]                           
  00014136c68a: mov      qword ptr [rsp + 0x70], r9                  
  00014136c68f: lea      rcx, [rbp + 0xe0]                           
  00014136c696: mov      qword ptr [rsp + 0x78], r10                 
  00014136c69b: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c6a0: mov      edx, 0x40                                   
  00014136c6a5: lea      rcx, [rbp - 0x80]                           
  00014136c6a9: lea      r8d, [rdx - 0x3f]                           
  00014136c6ad: call     0x140134750                                 
  00014136c6b2: lea      rdx, [rsp + 0x60]                           
  00014136c6b7: mov      qword ptr [rsp + 0x60], rbx                 
  00014136c6bc: lea      rcx, [rbp - 0x80]                           
  00014136c6c0: mov      qword ptr [rsp + 0x68], rdi                 
  00014136c6c5: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c6ca: mov      rax, qword ptr [r15 + 0x95ed8]              
  00014136c6d1: lea      rcx, [rbp - 0x80]                           
  00014136c6d5: mov      r13d, esi                                   
  00014136c6d8: shl      r13, 5                                      
  00014136c6dc: mov      edx, dword ptr [rax + r13]                  
  00014136c6e0: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  00014136c6e5: mov      rbx, rax                                    
  00014136c6e8: lea      rdx, [rsp + 0x50]                           
  00014136c6ed: lea      rax, [rip + 0x189710c]                        ; 0x142c03800 ">.GameLoop<"
  00014136c6f4: mov      rcx, rbx                                    
  00014136c6f7: mov      qword ptr [rsp + 0x50], rax                 
  00014136c6fc: lea      rax, [rip + 0x1897108]                        ; 0x142c0380b .rdata 0x142c0380b (u32=0x0, f32=0, f64=7.4344e+247)
  00014136c703: mov      qword ptr [rsp + 0x58], rax                 
  00014136c708: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c70d: mov      rcx, qword ptr [r15 + 0x95ed8]              
  00014136c714: lea      rdi, [r12 + r12*8]                          
  00014136c718: shl      rdi, 4                                      
  00014136c71c: mov      rdx, qword ptr [rcx + r13 + 0x18]           
  00014136c721: mov      rcx, rbx                                    
  00014136c724: mov      edx, dword ptr [rdi + rdx]                  
  00014136c727: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  00014136c72c: lea      rcx, [rip + 0x1745059]                        ; 0x142ab178c .rdata 0x142ab178c (u32=0x3e, f32=8.6881e-44, f64=3.0632e-322)
  00014136c733: mov      qword ptr [rsp + 0x30], rcx                 
  00014136c738: lea      rdx, [rsp + 0x30]                           
  00014136c73d: lea      rcx, [rip + 0x1745049]                        ; 0x142ab178d .rdata 0x142ab178d (u32=0x0, f32=0, f64=7.2911e-304)
  00014136c744: mov      qword ptr [rsp + 0x38], rcx                 
  00014136c749: mov      rcx, rax                                    
  00014136c74c: call     0x140135540                                   ; FUN_140135540 (50B)
  00014136c751: mov      edx, dword ptr [rbp - 0x80]                 
  00014136c754: lea      rcx, [rbp - 0x78]                           
  00014136c758: mov      eax, dword ptr [rbp - 0x7c]                 
  00014136c75b: lea      r8, [rsp + 0x40]                            
  00014136c760: shr      edx, 2                                      
  00014136c763: shr      eax, 1                                      
  00014136c765: test     al, 1                                       
  00014136c767: mov      eax, edx                                    
  00014136c769: cmovne   rcx, qword ptr [rbp - 0x78]                 
  00014136c76e: add      rax, rcx                                    
  00014136c771: mov      qword ptr [rsp + 0x40], rcx                 
  00014136c776: mov      qword ptr [rsp + 0x48], rax                 
  00014136c77b: lea      rcx, [rbp + 0xe0]                           
  00014136c782: mov      rax, qword ptr [r15 + 0x95ed8]              
  00014136c789: mov      rdx, qword ptr [rax + r13 + 0x18]           
  00014136c78e: add      rdx, 8                                      
  00014136c792: add      rdx, rdi                                    
  00014136c795: call     0x14135b000                                   ; FUN_14135b000 (118B)
  00014136c79a: mov      eax, dword ptr [rbp - 0x7c]                 
  00014136c79d: test     al, 2                                       
  00014136c79f: je       0x14136c7b0                                 
  00014136c7a1: test     al, 1                                       
  00014136c7a3: je       0x14136c7b0                                 
  00014136c7a5: mov      rcx, qword ptr [rbp - 0x78]                 
  00014136c7a9: xor      edx, edx                                    
  00014136c7ab: call     0x140133800                                   ; FUN_140133800 (39B)
  00014136c7b0: mov      rdx, qword ptr [r15 + 0x95ed8]              
  00014136c7b7: inc      r12d                                        
  00014136c7ba: cmp      r12d, dword ptr [rdx + r13 + 8]             
  00014136c7bf: jb       0x14136c805                                 
  00014136c7c1: lea      eax, [r14 - 1]                              
  00014136c7c5: xor      r12d, r12d                                  
  00014136c7c8: mov      r14d, eax                                   
  00014136c7cb: test     eax, eax                                    
  00014136c7cd: je       0x14136c805                                 
  00014136c7cf: mov      r8d, dword ptr [r15 + 0x95ec8]              
  00014136c7d6: nop      word ptr [rax + rax]                        
  00014136c7e0: lea      ecx, [rsi + 1]                              
  00014136c7e3: xor      eax, eax                                    
  00014136c7e5: cmp      ecx, r8d                                    
  00014136c7e8: cmovne   eax, ecx                                    
  00014136c7eb: mov      ecx, eax                                    
  00014136c7ed: mov      esi, eax                                    
  00014136c7ef: shl      rcx, 5                                      
  00014136c7f3: cmp      dword ptr [rcx + rdx + 8], r12d             
  00014136c7f8: jne      0x14136c805                                 
  00014136c7fa: lea      ecx, [r14 - 1]                              
  00014136c7fe: mov      r14d, ecx                                   
  00014136c801: test     ecx, ecx                                    
  00014136c803: jne      0x14136c7e0                                 
  00014136c805: lea      rbx, [rip + 0x1897004]                        ; 0x142c03810 "Desync.History.SessionChecksums.Turn<"
  00014136c80c: lea      rdi, [rip + 0x1897022]                        ; 0x142c03835 .rdata 0x142c03835 (u32=0x20000000, f32=1.0842e-19, f64=5.7195e+188)
  00014136c813: lea      r9, [rip + 0x1748b96]                         ; 0x142ab53b0 .rdata 0x142ab53b0 (u32=0xa, f32=1.4013e-44, f64=4.9407e-323)
  00014136c81a: lea      r10, [rip + 0x1748b90]                        ; 0x142ab53b1 .rdata 0x142ab53b1 (u32=0x0, f32=0, f64=0)
  00014136c821: test     r14d, r14d                                  
  00014136c824: jne      0x14136c685                                 
  00014136c82a: lea      r8, [rip + 0x18970bf]                         ; 0x142c038f0 "Replay Desync"
  00014136c831: mov      edx, 5                                      
  00014136c836: lea      r9, [rip + 0x1896deb]                         ; 0x142c03628 "A desync occurred:"
  00014136c83d: mov      qword ptr [rsp + 0x20], r8                  
  00014136c842: lea      rcx, [rbp + 0x70]                           
  00014136c846: call     0x14012fc50                                 
  00014136c84b: mov      eax, dword ptr [rbp + 0x24]                 
  00014136c84e: lea      rcx, [rbp + 0x70]                           
  00014136c852: shr      eax, 1                                      
  00014136c854: test     al, 1                                       
  00014136c856: mov      dword ptr [rbp + 0xdc], 0                   
  00014136c860: lea      rax, [rbp + 0x28]                           
  00014136c864: cmovne   rax, qword ptr [rbp + 0x28]                 
  00014136c869: mov      qword ptr [rbp + 0xa0], rax                 
  00014136c870: mov      eax, dword ptr [rbp - 0x2c]                 
  00014136c873: shr      eax, 1                                      
  00014136c875: test     al, 1                                       
  00014136c877: lea      rax, [rbp - 0x28]                           
  00014136c87b: cmovne   rax, qword ptr [rbp - 0x28]                 
  00014136c880: mov      qword ptr [rbp + 0xa8], rax                 
  00014136c887: mov      eax, dword ptr [rbp + 0xe4]                 
  00014136c88d: shr      eax, 1                                      
  00014136c88f: test     al, 1                                       
  00014136c891: lea      rax, [rbp + 0xe8]                           
  00014136c898: cmovne   rax, qword ptr [rbp + 0xe8]                 
  00014136c8a0: mov      qword ptr [rbp + 0xb8], rax                 
  00014136c8a7: call     0x140132180                                   ; FUN_140132180 (147B)
  00014136c8ac: mov      eax, dword ptr [rbp + 0xe4]                 
  00014136c8b2: mov      r14, qword ptr [rsp + 0x11f0]               
  00014136c8ba: mov      r12, qword ptr [rsp + 0x11f8]               
  00014136c8c2: mov      rsi, qword ptr [rsp + 0x1200]               
  00014136c8ca: mov      rbx, qword ptr [rsp + 0x1238]               
  00014136c8d2: test     al, 2                                       
  00014136c8d4: je       0x14136c8e8                                 

=== FUN_141371540 @ 0x141371540 [0x141371540..0x141372c5a, total=5914B, showing=5914B] ===
  000141371540: mov      qword ptr [rsp + 0x10], rbx                 
  000141371545: mov      qword ptr [rsp + 8], rcx                    
  00014137154a: push     rbp                                         
  00014137154b: push     rsi                                         
  00014137154c: push     rdi                                         
  00014137154d: push     r12                                         
  00014137154f: push     r13                                         
  000141371551: push     r14                                         
  000141371553: push     r15                                         
  000141371555: lea      rbp, [rsp - 0xa40]                          
  00014137155d: sub      rsp, 0xb40                                  
  000141371564: xor      r9d, r9d                                    
  000141371567: mov      qword ptr [rsp + 0x20], 0                   
  000141371570: mov      r12, r8                                     
  000141371573: mov      r13, rcx                                    
  000141371576: lea      rcx, [rbp + 0x380]                          
  00014137157d: lea      r8d, [r9 + 8]                               
  000141371581: call     0x140156a40                                   ; FUN_140156a40 (243B)
  000141371586: mov      r8b, 1                                      
  000141371589: lea      rcx, [rbp + 0x380]                          
  000141371590: movzx    edx, r8b                                    
  000141371594: call     0x140159440                                   ; FUN_140159440 (340B)
  000141371599: lea      r14, [rip + 0x173fd29]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  0001413715a0: mov      r8b, 1                                      
  0001413715a3: lea      rdx, [rsp + 0x40]                           
  0001413715a8: mov      qword ptr [rsp + 0x40], r14                 
  0001413715ad: lea      rcx, [rbp + 0x380]                          
  0001413715b4: mov      qword ptr [rsp + 0x48], r14                 
  0001413715b9: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001413715be: lea      rax, [rip + 0x189210b]                        ; 0x142c036d0 "Desync between peers in network session."
  0001413715c5: mov      r8b, 1                                      
  0001413715c8: mov      qword ptr [rsp + 0x40], rax                 
  0001413715cd: lea      rdx, [rsp + 0x40]                           
  0001413715d2: lea      rax, [rip + 0x189211f]                        ; 0x142c036f8 .rdata 0x142c036f8 (u32=0x0, f32=0, f64=0)
  0001413715d9: lea      rcx, [rbp + 0x380]                          
  0001413715e0: mov      qword ptr [rsp + 0x48], rax                 
  0001413715e5: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001413715ea: mov      r8b, 1                                      
  0001413715ed: mov      qword ptr [rsp + 0x40], r14                 
  0001413715f2: lea      rdx, [rsp + 0x40]                           
  0001413715f7: mov      qword ptr [rsp + 0x48], r14                 
  0001413715fc: lea      rcx, [rbp + 0x380]                          
  000141371603: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141371608: mov      r9b, 1                                      
  00014137160b: lea      rcx, [rbp + 0x380]                          
  000141371612: mov      r8d, 0x50                                   
  000141371618: mov      dl, 0x2d                                    
  00014137161a: call     0x140159cb0                                   ; FUN_140159cb0 (140B)
  00014137161f: mov      r8b, 1                                      
  000141371622: mov      qword ptr [rsp + 0x40], r14                 
  000141371627: lea      rdx, [rsp + 0x40]                           
  00014137162c: mov      qword ptr [rsp + 0x48], r14                 
  000141371631: lea      rcx, [rbp + 0x380]                          
  000141371638: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  00014137163d: cmp      dword ptr [rbp + 0x3b0], 0                  
  000141371644: ja       0x1413716df                                 
  00014137164a: mov      ebx, dword ptr [r13 + 0x82bd4]              
  000141371651: lea      rcx, [rbp + 0x60]                           
  000141371655: mov      edx, 0x80                                   
  00014137165a: lea      r8d, [rdx - 0x7f]                           
  00014137165e: call     0x140134750                                 
  000141371663: lea      rax, [rip + 0x1892096]                        ; 0x142c03700 "[Desync.GameLoop] "
  00014137166a: mov      qword ptr [rsp + 0x40], rax                 
  00014137166f: lea      rdx, [rsp + 0x40]                           
  000141371674: lea      rax, [rip + 0x1892097]                        ; 0x142c03712 .rdata 0x142c03712 (u32=0x3a3e0000, f32=0.00072479, f64=1.4291e+141)
  00014137167b: lea      rcx, [rbp + 0x60]                           
  00014137167f: mov      qword ptr [rsp + 0x48], rax                 
  000141371684: call     0x140135540                                   ; FUN_140135540 (50B)
  000141371689: mov      edx, ebx                                    
  00014137168b: lea      rcx, [rbp + 0x60]                           
  00014137168f: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000141371694: mov      edx, dword ptr [rax]                        
  000141371696: lea      rcx, [rax + 8]                              
  00014137169a: mov      eax, dword ptr [rax + 4]                    
  00014137169d: shr      eax, 1                                      
  00014137169f: shr      edx, 2                                      
  0001413716a2: test     al, 1                                       
  0001413716a4: je       0x1413716a9                                 
  0001413716a6: mov      rcx, qword ptr [rcx]                        
  0001413716a9: mov      eax, edx                                    
  0001413716ab: mov      r8b, 1                                      
  0001413716ae: add      rax, rcx                                    
  0001413716b1: mov      qword ptr [rbp - 0x78], rcx                 
  0001413716b5: lea      rcx, [rbp + 0x380]                          
  0001413716bc: mov      qword ptr [rbp - 0x70], rax                 
  0001413716c0: lea      rdx, [rbp - 0x78]                           
  0001413716c4: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001413716c9: mov      eax, dword ptr [rbp + 0x64]                 
  0001413716cc: test     al, 2                                       
  0001413716ce: je       0x1413716df                                 
  0001413716d0: test     al, 1                                       
  0001413716d2: je       0x1413716df                                 
  0001413716d4: mov      rcx, qword ptr [rbp + 0x68]                 
  0001413716d8: xor      edx, edx                                    
  0001413716da: call     0x140133800                                   ; FUN_140133800 (39B)
  0001413716df: test     r12, r12                                    
  0001413716e2: je       0x141371a76                                 
  0001413716e8: mov      r8b, 1                                      
  0001413716eb: mov      qword ptr [rbp - 0x78], r14                 
  0001413716ef: lea      rdx, [rbp - 0x78]                           
  0001413716f3: mov      qword ptr [rbp - 0x70], r14                 
  0001413716f7: lea      rcx, [rbp + 0x380]                          
  0001413716fe: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141371703: xor      r13d, r13d                                  
  000141371706: cmp      dword ptr [r12 + 8], r13d                   
  00014137170b: jbe      0x141371a6f                                 
  000141371711: mov      rbx, qword ptr [rbp + 0xa80]                
  000141371718: lea      rdi, [rip + 0x1891ec9]                        ; 0x142c035e8 "[Desync.Partition<"
  00014137171f: lea      rsi, [rip + 0x1891ed4]                        ; 0x142c035fa .rdata 0x142c035fa (u32=0x3a3e0000, f32=0.00072479, f64=5.6301e-311)
  000141371726: lea      r14, [rip + 0x1891fe7]                        ; 0x142c03714 ">:]"
  00014137172d: lea      r15, [rip + 0x1891fe3]                        ; 0x142c03717 .rdata 0x142c03717 (u32=0x5d3e00, f32=8.5629e-39, f64=3.0191e-317)
  000141371734: nop      dword ptr [rax]                             
  000141371738: nop      dword ptr [rax + rax]                       
  000141371740: cmp      dword ptr [rbp + 0x3b0], 0                  
  000141371747: ja       0x1413717ec                                 
  00014137174d: mov      edx, 0x80                                   
  000141371752: lea      rcx, [rbp + 0x60]                           
  000141371756: lea      r8d, [rdx - 0x7f]                           
  00014137175a: call     0x140134750                                 
  00014137175f: lea      rdx, [rbp - 0x78]                           
  000141371763: mov      qword ptr [rbp - 0x78], rdi                 
  000141371767: lea      rcx, [rbp + 0x60]                           
  00014137176b: mov      qword ptr [rbp - 0x70], rsi                 
  00014137176f: call     0x140135540                                   ; FUN_140135540 (50B)
  000141371774: mov      edx, r13d                                   
  000141371777: lea      rcx, [rbp + 0x60]                           
  00014137177b: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000141371780: lea      rdx, [rsp + 0x40]                           
  000141371785: mov      qword ptr [rsp + 0x40], r14                 
  00014137178a: mov      rcx, rax                                    
  00014137178d: mov      qword ptr [rsp + 0x48], r15                 
  000141371792: mov      rbx, rax                                    
  000141371795: call     0x140135540                                   ; FUN_140135540 (50B)
  00014137179a: mov      edx, dword ptr [rbx]                        
  00014137179c: lea      rcx, [rbx + 8]                              
  0001413717a0: mov      eax, dword ptr [rbx + 4]                    
  0001413717a3: shr      edx, 2                                      
  0001413717a6: shr      eax, 1                                      
  0001413717a8: test     al, 1                                       
  0001413717aa: je       0x1413717af                                 
  0001413717ac: mov      rcx, qword ptr [rcx]                        
  0001413717af: mov      eax, edx                                    
  0001413717b1: mov      r8b, 1                                      
  0001413717b4: add      rax, rcx                                    
  0001413717b7: mov      qword ptr [rbp + 0x50], rcx                 
  0001413717bb: lea      rcx, [rbp + 0x380]                          
  0001413717c2: mov      qword ptr [rbp + 0x58], rax                 
  0001413717c6: lea      rdx, [rbp + 0x50]                           
  0001413717ca: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001413717cf: mov      eax, dword ptr [rbp + 0x64]                 
  0001413717d2: test     al, 2                                       
  0001413717d4: je       0x1413717e5                                 
  0001413717d6: test     al, 1                                       
  0001413717d8: je       0x1413717e5                                 
  0001413717da: mov      rcx, qword ptr [rbp + 0x68]                 
  0001413717de: xor      edx, edx                                    
  0001413717e0: call     0x140133800                                   ; FUN_140133800 (39B)
  0001413717e5: mov      rbx, qword ptr [rbp + 0xa80]                
  0001413717ec: xor      edi, edi                                    
  0001413717ee: xor      r14d, r14d                                  
  0001413717f1: xor      esi, esi                                    
  0001413717f3: lea      r15d, [rdi + 0x10]                          
  0001413717f7: cmp      rdi, qword ptr [rbx + 0x40]                 
  0001413717fb: jb       0x141371828                                 
  0001413717fd: lea      rax, [rip + 0x173fe94]                        ; 0x142ab1698 "Asrt"
  000141371804: mov      edx, 0x28b                                  
  000141371809: lea      r9, [rip + 0x17727a0]                         ; 0x142ae3fb0 "ASSERT(i < count)"
  000141371810: mov      qword ptr [rsp + 0x20], rax                 
  000141371815: lea      r8, [rip + 0x17727ac]                         ; 0x142ae3fc8 "BSN::BitArray<16>::Get"
  00014137181c: lea      rcx, [rip + 0x173fe7d]                        ; 0x142ab16a0 "D:\work\branches\SC2.5.0.c\Code\Game\Packages\bsnc\2.2.13-forked\noarch\include\BSN\Types.h"
  000141371823: call     0x141c075e0                                 
  000141371828: mov      rax, rdi                                    
  00014137182b: movzx    ecx, dil                                    
  00014137182f: and      cl, 7                                       
  000141371832: shr      rax, 3                                      
  000141371836: mov      edx, 1                                      
  00014137183b: shl      edx, cl                                     
  00014137183d: test     byte ptr [rax + rbx + 0x48], dl             
  000141371841: je       0x141371952                                 
  000141371847: mov      rcx, qword ptr [r12]                        
  00014137184b: movzx    eax, word ptr [r12 + r13*2 + 0xc]           
  000141371851: cmp      word ptr [rsi + rcx], ax                    
  000141371855: jne      0x141371952                                 
  00014137185b: cmp      dword ptr [rbp + 0x3b0], 0                  
  000141371862: ja       0x141371952                                 
  000141371868: cmp      rdi, qword ptr [rbx + 0x398]                
  00014137186f: jb       0x14137189c                                 
  000141371871: lea      rax, [rip + 0x173fe20]                        ; 0x142ab1698 "Asrt"
  000141371878: mov      edx, 0x19f                                  
  00014137187d: lea      r9, [rip + 0x17407e4]                         ; 0x142ab2068 "ASSERT(i < elementCount)"
  000141371884: mov      qword ptr [rsp + 0x20], rax                 
  000141371889: lea      r8, [rip + 0x1754f48]                         ; 0x142ac67d8 "BSN::Array<struct NNet::SUserInitialData,16>::operator []"
  000141371890: lea      rcx, [rip + 0x173fe09]                        ; 0x142ab16a0 "D:\work\branches\SC2.5.0.c\Code\Game\Packages\bsnc\2.2.13-forked\noarch\include\BSN\Types.h"
  000141371897: call     0x141c075e0                                 
  00014137189c: mov      edx, 0x80                                   
  0001413718a1: lea      rcx, [rbp + 0x60]                           
  0001413718a5: add      rbx, 0x3b0                                  
  0001413718ac: add      rbx, r14                                    
  0001413718af: lea      r8d, [rdx - 0x7f]                           
  0001413718b3: call     0x140134750                                 
  0001413718b8: lea      rax, [rip + 0x17453fd]                        ; 0x142ab6cbc .rdata 0x142ab6cbc (u32=0x2020, f32=1.1524e-41, f64=5.0281e+223)
  0001413718bf: mov      qword ptr [rbp - 0x68], rax                 
  0001413718c3: lea      rdx, [rbp - 0x68]                           
  0001413718c7: lea      rax, [rip + 0x17453f0]                        ; 0x142ab6cbe .rdata 0x142ab6cbe (u32=0x633c0000, f32=3.468e+21, f64=3.3552e+251)
  0001413718ce: lea      rcx, [rbp + 0x60]                           
  0001413718d2: mov      qword ptr [rbp - 0x60], rax                 
  0001413718d6: call     0x140135540                                   ; FUN_140135540 (50B)
  0001413718db: mov      rax, 0xffffffffffffffff                     
  0001413718e2: mov      qword ptr [rbp - 0x58], rbx                 
  0001413718e6: inc      rax                                         
  0001413718e9: cmp      byte ptr [rbx + rax], 0                     
  0001413718ed: jne      0x1413718e6                                 
  0001413718ef: add      rax, rbx                                    
  0001413718f2: lea      rdx, [rbp - 0x58]                           
  0001413718f6: lea      rcx, [rbp + 0x60]                           
  0001413718fa: mov      qword ptr [rbp - 0x50], rax                 
  0001413718fe: call     0x140135540                                   ; FUN_140135540 (50B)
  000141371903: mov      edx, dword ptr [rbp + 0x60]                 
  000141371906: lea      rcx, [rbp + 0x68]                           
  00014137190a: mov      eax, dword ptr [rbp + 0x64]                 
  00014137190d: mov      r8b, 1                                      
  000141371910: shr      edx, 2                                      
  000141371913: shr      eax, 1                                      
  000141371915: test     al, 1                                       
  000141371917: mov      eax, edx                                    
  000141371919: lea      rdx, [rsp + 0x68]                           
  00014137191e: cmovne   rcx, qword ptr [rbp + 0x68]                 
  000141371923: add      rax, rcx                                    
  000141371926: mov      qword ptr [rsp + 0x68], rcx                 
  00014137192b: lea      rcx, [rbp + 0x380]                          
  000141371932: mov      qword ptr [rsp + 0x70], rax                 
  000141371937: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  00014137193c: mov      eax, dword ptr [rbp + 0x64]                 
  00014137193f: test     al, 2                                       
  000141371941: je       0x141371952                                 
  000141371943: test     al, 1                                       
  000141371945: je       0x141371952                                 
  000141371947: mov      rcx, qword ptr [rbp + 0x68]                 
  00014137194b: xor      edx, edx                                    
  00014137194d: call     0x140133800                                   ; FUN_140133800 (39B)
  000141371952: mov      rbx, qword ptr [rbp + 0xa80]                
  000141371959: inc      rdi                                         
  00014137195c: add      rsi, 0x10                                   
  000141371960: add      r14, 0x810                                  
  000141371967: sub      r15, 1                                      
  00014137196b: jne      0x1413717f7                                 
  000141371971: cmp      dword ptr [rbp + 0x3b0], 0                  
  000141371978: ja       0x141371a37                                 
  00014137197e: mov      edx, 0x80                                   
  000141371983: lea      rcx, [rbp + 0x60]                           
  000141371987: lea      r8d, [rdx - 0x7f]                           
  00014137198b: call     0x140134750                                 
  000141371990: lea      rax, [rip + 0x1891c71]                        ; 0x142c03608 "[:Desync.Partition<"
  000141371997: mov      qword ptr [rsp + 0x78], rax                 
  00014137199c: lea      rdx, [rsp + 0x78]                           
  0001413719a1: lea      rax, [rip + 0x1891c73]                        ; 0x142c0361b .rdata 0x142c0361b (u32=0xa5d3e00, f32=1.0652e-32, f64=7.4344e+247)
  0001413719a8: lea      rcx, [rbp + 0x60]                           
  0001413719ac: mov      qword ptr [rbp - 0x80], rax                 
  0001413719b0: call     0x140135540                                   ; FUN_140135540 (50B)
  0001413719b5: mov      edx, r13d                                   
  0001413719b8: lea      rcx, [rbp + 0x60]                           
  0001413719bc: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  0001413719c1: mov      rbx, rax                                    
  0001413719c4: lea      rdx, [rsp + 0x50]                           
  0001413719c9: lea      rax, [rip + 0x1891d48]                        ; 0x142c03718 .rdata 0x142c03718 (u32=0x5d3e, f32=3.3449e-41, f64=1.1793e-319)
  0001413719d0: mov      rcx, rbx                                    
  0001413719d3: mov      qword ptr [rsp + 0x50], rax                 
  0001413719d8: lea      rax, [rip + 0x1891d3b]                        ; 0x142c0371a .rdata 0x142c0371a (u32=0x0, f32=0, f64=6.4836e+179)
  0001413719df: mov      qword ptr [rsp + 0x58], rax                 
  0001413719e4: call     0x140135540                                   ; FUN_140135540 (50B)
  0001413719e9: mov      edx, dword ptr [rbx]                        
  0001413719eb: lea      rcx, [rbx + 8]                              
  0001413719ef: mov      eax, dword ptr [rbx + 4]                    
  0001413719f2: shr      edx, 2                                      
  0001413719f5: shr      eax, 1                                      
  0001413719f7: test     al, 1                                       
  0001413719f9: je       0x1413719fe                                 
  0001413719fb: mov      rcx, qword ptr [rcx]                        
  0001413719fe: mov      eax, edx                                    
  000141371a00: mov      r8b, 1                                      
  000141371a03: add      rax, rcx                                    
  000141371a06: mov      qword ptr [rsp + 0x30], rcx                 
  000141371a0b: lea      rcx, [rbp + 0x380]                          
  000141371a12: mov      qword ptr [rsp + 0x38], rax                 
  000141371a17: lea      rdx, [rsp + 0x30]                           
  000141371a1c: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141371a21: mov      eax, dword ptr [rbp + 0x64]                 
  000141371a24: test     al, 2                                       
  000141371a26: je       0x141371a37                                 
  000141371a28: test     al, 1                                       
  000141371a2a: je       0x141371a37                                 
  000141371a2c: mov      rcx, qword ptr [rbp + 0x68]                 
  000141371a30: xor      edx, edx                                    
  000141371a32: call     0x140133800                                   ; FUN_140133800 (39B)
  000141371a37: mov      rbx, qword ptr [rbp + 0xa80]                
  000141371a3e: lea      rdi, [rip + 0x1891ba3]                        ; 0x142c035e8 "[Desync.Partition<"
  000141371a45: inc      r13d                                        
  000141371a48: lea      rsi, [rip + 0x1891bab]                        ; 0x142c035fa .rdata 0x142c035fa (u32=0x3a3e0000, f32=0.00072479, f64=5.6301e-311)
  000141371a4f: lea      r14, [rip + 0x1891cbe]                        ; 0x142c03714 ">:]"
  000141371a56: lea      r15, [rip + 0x1891cba]                        ; 0x142c03717 .rdata 0x142c03717 (u32=0x5d3e00, f32=8.5629e-39, f64=3.0191e-317)
  000141371a5d: cmp      r13d, dword ptr [r12 + 8]                   
  000141371a62: jb       0x141371740                                 
  000141371a68: lea      r14, [rip + 0x173f85a]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  000141371a6f: mov      r13, qword ptr [rbp + 0xa80]                
  000141371a76: mov      r8b, 1                                      
  000141371a79: mov      qword ptr [rsp + 0x30], r14                 
  000141371a7e: lea      rdx, [rsp + 0x30]                           
  000141371a83: mov      qword ptr [rsp + 0x38], r14                 
  000141371a88: lea      rcx, [rbp + 0x380]                          
  000141371a8f: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141371a94: lea      rax, [rip + 0x1891c85]                        ; 0x142c03720 "Desync Events:"
  000141371a9b: mov      r8b, 1                                      
  000141371a9e: mov      qword ptr [rsp + 0x30], rax                 
  000141371aa3: lea      rdx, [rsp + 0x30]                           
  000141371aa8: lea      rax, [rip + 0x1891c7f]                        ; 0x142c0372e .rdata 0x142c0372e (u32=0x65520000, f32=6.1981e+22, f64=9.0949e+223)
  000141371aaf: lea      rcx, [rbp + 0x380]                          
  000141371ab6: mov      qword ptr [rsp + 0x38], rax                 
  000141371abb: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141371ac0: cmp      dword ptr [rbp + 0x3b0], 0                  
  000141371ac7: ja       0x141371c4b                                 
  000141371acd: lea      rax, [rip + 0x17548d4]                        ; 0x142ac63a8 "GameLoop"
  000141371ad4: mov      dword ptr [rbp + 0xa90], 0x10               
  000141371ade: mov      qword ptr [rsp + 0x40], rax                 
  000141371ae3: lea      rcx, [rbp - 0x40]                           
  000141371ae7: lea      rax, [rbp + 0xa90]                          
  000141371aee: mov      byte ptr [rbp + 0xa94], 0x20                
  000141371af5: mov      edx, 0x80                                   
  000141371afa: mov      qword ptr [rsp + 0x48], rax                 
  000141371aff: movups   xmm0, xmmword ptr [rsp + 0x40]              
  000141371b04: lea      rbx, [rip + 0x1891c2d]                        ; 0x142c03738 "SessionUserId"
  000141371b0b: mov      dword ptr [rbp + 0xa98], 0x20               
  000141371b15: mov      byte ptr [rbp + 0xa9c], 0x20                
  000141371b1c: lea      r8d, [rdx - 0x7f]                           
  000141371b20: movups   xmmword ptr [rsp + 0x50], xmm0              
  000141371b25: call     0x140134750                                 
  000141371b2a: mov      rcx, qword ptr [rsp + 0x40]                 
  000141371b2f: mov      rax, 0xffffffffffffffff                     
  000141371b36: mov      qword ptr [rsp + 0x30], rcx                 
  000141371b3b: nop      dword ptr [rax + rax]                       
  000141371b40: inc      rax                                         
  000141371b43: cmp      byte ptr [rcx + rax], 0                     
  000141371b47: jne      0x141371b40                                 
  000141371b49: add      rax, rcx                                    
  000141371b4c: lea      rdx, [rsp + 0x30]                           
  000141371b51: lea      rcx, [rbp - 0x40]                           
  000141371b55: mov      qword ptr [rsp + 0x38], rax                 
  000141371b5a: call     0x140135540                                   ; FUN_140135540 (50B)
  000141371b5f: lea      rcx, [rbp - 0x40]                           
  000141371b63: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000141371b68: mov      r8d, dword ptr [rbp + 0xa90]                
  000141371b6f: sub      r8d, eax                                    
  000141371b72: test     r8d, r8d                                    
  000141371b75: jle      0x141371b89                                 
  000141371b77: mov      rax, qword ptr [rsp + 0x58]                 
  000141371b7c: lea      rcx, [rbp - 0x40]                           
  000141371b80: movzx    edx, byte ptr [rax + 4]                     
  000141371b84: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000141371b89: mov      qword ptr [rsp + 0x50], rbx                 
  000141371b8e: mov      rax, 0xffffffffffffffff                     
  000141371b95: inc      rax                                         
  000141371b98: cmp      byte ptr [rbx + rax], 0                     
  000141371b9c: jne      0x141371b95                                 
  000141371b9e: add      rax, rbx                                    
  000141371ba1: lea      rdx, [rsp + 0x50]                           
  000141371ba6: lea      rcx, [rbp - 0x40]                           
  000141371baa: mov      qword ptr [rsp + 0x58], rax                 
  000141371baf: call     0x140135540                                   ; FUN_140135540 (50B)
  000141371bb4: lea      rcx, [rbp - 0x40]                           
  000141371bb8: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000141371bbd: mov      r8d, 0x20                                   
  000141371bc3: sub      r8d, eax                                    
  000141371bc6: test     r8d, r8d                                    
  000141371bc9: jle      0x141371bd6                                 
  000141371bcb: mov      dl, 0x20                                    
  000141371bcd: lea      rcx, [rbp - 0x40]                           
  000141371bd1: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000141371bd6: lea      rax, [rip + 0x1891b53]                        ; 0x142c03730 "Reason"
  000141371bdd: mov      qword ptr [rsp + 0x78], rax                 
  000141371be2: lea      rdx, [rsp + 0x78]                           
  000141371be7: lea      rax, [rip + 0x1891b48]                        ; 0x142c03736 .rdata 0x142c03736 (u32=0x65530000, f32=6.2276e+22, f64=4.8234e+228)
  000141371bee: lea      rcx, [rbp - 0x40]                           
  000141371bf2: mov      qword ptr [rbp - 0x80], rax                 
  000141371bf6: call     0x140135540                                   ; FUN_140135540 (50B)
  000141371bfb: mov      edx, dword ptr [rbp - 0x40]                 
  000141371bfe: lea      rcx, [rbp - 0x38]                           
  000141371c02: mov      eax, dword ptr [rbp - 0x3c]                 
  000141371c05: mov      r8b, 1                                      
  000141371c08: shr      edx, 2                                      
  000141371c0b: shr      eax, 1                                      
  000141371c0d: test     al, 1                                       
  000141371c0f: mov      eax, edx                                    
  000141371c11: lea      rdx, [rsp + 0x68]                           
  000141371c16: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000141371c1b: add      rax, rcx                                    
  000141371c1e: mov      qword ptr [rsp + 0x68], rcx                 
  000141371c23: lea      rcx, [rbp + 0x380]                          
  000141371c2a: mov      qword ptr [rsp + 0x70], rax                 
  000141371c2f: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141371c34: mov      rax, qword ptr [rbp - 0x3c]                 
  000141371c38: test     al, 2                                       
  000141371c3a: je       0x141371c4b                                 
  000141371c3c: test     al, 1                                       
  000141371c3e: je       0x141371c4b                                 
  000141371c40: mov      rcx, qword ptr [rbp - 0x38]                 
  000141371c44: xor      edx, edx                                    
  000141371c46: call     0x140133800                                   ; FUN_140133800 (39B)
  000141371c4b: mov      eax, dword ptr [r13 + 0x96330]              
  000141371c52: test     eax, eax                                    
  000141371c54: je       0x141371da6                                 
  000141371c5a: lea      rsi, [r13 + 0x96340]                        
  000141371c61: mov      r14d, eax                                   
  000141371c64: nop      dword ptr [rax]                             
  000141371c68: nop      dword ptr [rax + rax]                       
  000141371c70: cmp      dword ptr [rbp + 0x3b0], 0                  
  000141371c77: ja       0x141371d91                                 
  000141371c7d: mov      ebx, dword ptr [rsi + 8]                    
  000141371c80: lea      rcx, [rbp + 0x60]                           
  000141371c84: movzx    r15d, byte ptr [rsi - 8]                    
  000141371c89: mov      edx, 0x80                                   
  000141371c8e: mov      rdi, qword ptr [rsi]                        
  000141371c91: mov      dword ptr [rbp + 0xa90], 0x10               
  000141371c9b: mov      byte ptr [rbp + 0xa94], 0x20                
  000141371ca2: lea      r8d, [rdx - 0x7f]                           
  000141371ca6: mov      dword ptr [rbp + 0xa98], 0x20               
  000141371cb0: mov      byte ptr [rbp + 0xa9c], 0x20                
  000141371cb7: call     0x140134750                                 
  000141371cbc: mov      edx, ebx                                    
  000141371cbe: lea      rcx, [rbp + 0x60]                           
  000141371cc2: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000141371cc7: mov      rcx, rax                                    
  000141371cca: mov      rbx, rax                                    
  000141371ccd: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000141371cd2: mov      r8d, 0x10                                   
  000141371cd8: sub      r8d, eax                                    
  000141371cdb: test     r8d, r8d                                    
  000141371cde: jle      0x141371cea                                 
  000141371ce0: mov      dl, 0x20                                    
  000141371ce2: mov      rcx, rbx                                    
  000141371ce5: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000141371cea: movzx    edx, r15b                                   
  000141371cee: mov      rcx, rbx                                    
  000141371cf1: call     0x140134e90                                   ; FUN_140134e90 (126B)
  000141371cf6: mov      rcx, rax                                    
  000141371cf9: mov      rbx, rax                                    
  000141371cfc: call     0x1401359d0                                   ; FUN_1401359d0 (131B)
  000141371d01: mov      r8d, 0x20                                   
  000141371d07: sub      r8d, eax                                    
  000141371d0a: test     r8d, r8d                                    
  000141371d0d: jle      0x141371d19                                 
  000141371d0f: mov      dl, 0x20                                    
  000141371d11: mov      rcx, rbx                                    
  000141371d14: call     0x1401356b0                                   ; FUN_1401356b0 (54B)
  000141371d19: mov      qword ptr [rsp + 0x30], rdi                 
  000141371d1e: mov      rax, 0xffffffffffffffff                     
  000141371d25: inc      rax                                         
  000141371d28: cmp      byte ptr [rdi + rax], 0                     
  000141371d2c: jne      0x141371d25                                 
  000141371d2e: add      rax, rdi                                    
  000141371d31: lea      rdx, [rsp + 0x30]                           
  000141371d36: mov      rcx, rbx                                    
  000141371d39: mov      qword ptr [rsp + 0x38], rax                 
  000141371d3e: call     0x140135540                                   ; FUN_140135540 (50B)
  000141371d43: mov      edx, dword ptr [rbx]                        
  000141371d45: lea      rcx, [rbx + 8]                              
  000141371d49: mov      eax, dword ptr [rbx + 4]                    
  000141371d4c: shr      edx, 2                                      
  000141371d4f: shr      eax, 1                                      
  000141371d51: test     al, 1                                       
  000141371d53: je       0x141371d58                                 
  000141371d55: mov      rcx, qword ptr [rcx]                        
  000141371d58: mov      eax, edx                                    
  000141371d5a: mov      r8b, 1                                      
  000141371d5d: add      rax, rcx                                    
  000141371d60: mov      qword ptr [rsp + 0x50], rcx                 
  000141371d65: lea      rcx, [rbp + 0x380]                          
  000141371d6c: mov      qword ptr [rsp + 0x58], rax                 
  000141371d71: lea      rdx, [rsp + 0x50]                           
  000141371d76: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141371d7b: mov      eax, dword ptr [rbp + 0x64]                 
  000141371d7e: test     al, 2                                       
  000141371d80: je       0x141371d91                                 
  000141371d82: test     al, 1                                       
  000141371d84: je       0x141371d91                                 
  000141371d86: mov      rcx, qword ptr [rbp + 0x68]                 
  000141371d8a: xor      edx, edx                                    
  000141371d8c: call     0x140133800                                   ; FUN_140133800 (39B)
  000141371d91: add      rsi, 0x18                                   
  000141371d95: sub      r14, 1                                      
  000141371d99: jne      0x141371c70                                 
  000141371d9f: lea      r14, [rip + 0x173f523]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  000141371da6: mov      r8b, 1                                      
  000141371da9: mov      qword ptr [rsp + 0x30], r14                 
  000141371dae: lea      rdx, [rsp + 0x30]                           
  000141371db3: mov      qword ptr [rsp + 0x38], r14                 
  000141371db8: lea      rcx, [rbp + 0x380]                          
  000141371dbf: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141371dc4: xor      r12d, r12d                                  
  000141371dc7: lea      rcx, [rbp + 0x5d0]                          
  000141371dce: mov      dl, 1                                       
  000141371dd0: mov      qword ptr [rbp + 0x5d0], r12                
  000141371dd7: call     0x14055b340                                   ; FUN_14055b340 (199B)
  000141371ddc: lea      rax, [rip + 0x1891965]                        ; 0x142c03748 "Desync.Current.GameChecksums"
  000141371de3: mov      edx, 0x100                                  
  000141371de8: mov      qword ptr [rsp + 0x30], rax                 
  000141371ded: lea      r8d, [r12 + 1]                              
  000141371df2: lea      rax, [rip + 0x189196b]                        ; 0x142c03764 .rdata 0x142c03764 (u32=0x0, f32=0, f64=1.0744e+277)
  000141371df9: lea      rcx, [rbp + 0x60]                           
  000141371dfd: mov      qword ptr [rsp + 0x38], rax                 
  000141371e02: call     0x140134750                                 
  000141371e07: lea      r8, [rsp + 0x30]                            
  000141371e0c: lea      rdx, [rbp + 0x5d0]                          
  000141371e13: lea      rcx, [rbp + 0x60]                           
  000141371e17: call     0x14135ae00                                   ; FUN_14135ae00 (115B)
  000141371e1c: mov      edx, dword ptr [rbp + 0x60]                 
  000141371e1f: lea      rcx, [rbp + 0x68]                           
  000141371e23: mov      eax, dword ptr [rbp + 0x64]                 
  000141371e26: shr      edx, 2                                      
  000141371e29: shr      eax, 1                                      
  000141371e2b: test     al, 1                                       
  000141371e2d: mov      eax, edx                                    
  000141371e2f: lea      rdx, [rsp + 0x50]                           
  000141371e34: cmovne   rcx, qword ptr [rbp + 0x68]                 
  000141371e39: xor      r8d, r8d                                    
  000141371e3c: add      rax, rcx                                    
  000141371e3f: mov      qword ptr [rsp + 0x50], rcx                 
  000141371e44: lea      rcx, [rbp + 0x380]                          
  000141371e4b: mov      qword ptr [rsp + 0x58], rax                 
  000141371e50: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141371e55: mov      eax, dword ptr [rbp + 0x64]                 
  000141371e58: test     al, 2                                       
  000141371e5a: je       0x141371e6b                                 
  000141371e5c: test     al, 1                                       
  000141371e5e: je       0x141371e6b                                 
  000141371e60: mov      rcx, qword ptr [rbp + 0x68]                 
  000141371e64: xor      edx, edx                                    
  000141371e66: call     0x140133800                                   ; FUN_140133800 (39B)
  000141371e6b: mov      r8b, 1                                      
  000141371e6e: mov      qword ptr [rsp + 0x30], r14                 
  000141371e73: lea      rdx, [rsp + 0x30]                           
  000141371e78: mov      qword ptr [rsp + 0x38], r14                 
  000141371e7d: lea      rcx, [rbp + 0x380]                          
  000141371e84: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141371e89: mov      rbx, r12                                    
  000141371e8c: lea      r13, [rip + 0x173f805]                        ; 0x142ab1698 "Asrt"
  000141371e93: mov      qword ptr [rbp - 0x40], rbx                 
  000141371e97: cmp      rbx, 0x20                                   
  000141371e9b: jb       0x141371ec1                                 
  000141371e9d: lea      r9, [rip + 0x174003c]                         ; 0x142ab1ee0 "ASSERT(elementCount < TSIZE)"
  000141371ea4: mov      qword ptr [rsp + 0x20], r13                 
  000141371ea9: lea      r8, [rip + 0x1891e68]                         ; 0x142c03d18 "BSN::Array<unsigned int,32>::Grow"
  000141371eb0: mov      edx, 0x241                                  
  000141371eb5: lea      rcx, [rip + 0x173f7e4]                        ; 0x142ab16a0 "D:\work\branches\SC2.5.0.c\Code\Game\Packages\bsnc\2.2.13-forked\noarch\include\BSN\Types.h"
  000141371ebc: call     0x141c075e0                                 
  000141371ec1: xor      eax, eax                                    
  000141371ec3: mov      dword ptr [rbp + rbx*4 - 0x38], eax         
  000141371ec7: mov      rbx, qword ptr [rbp - 0x40]                 
  000141371ecb: inc      rbx                                         
  000141371ece: mov      qword ptr [rbp - 0x40], rbx                 
  000141371ed2: cmp      rbx, 0x16                                   
  000141371ed6: jb       0x141371e97                                 
  000141371ed8: mov      r13, qword ptr [rbp + 0xa80]                
  000141371edf: jbe      0x141371ef2                                 
  000141371ee1: lea      rax, [rbx - 1]                              
  000141371ee5: mov      rbx, rax                                    
  000141371ee8: cmp      rax, 0x16                                   
  000141371eec: ja       0x141371ee1                                 
  000141371eee: mov      qword ptr [rbp - 0x40], rax                 
  000141371ef2: mov      edi, dword ptr [r13 + 0x82bdc]              
  000141371ef9: xorps    xmm0, xmm0                                  
  000141371efc: not      edi                                         
  000141371efe: movups   xmmword ptr [rbp - 0x38], xmm0              
  000141371f02: movups   xmmword ptr [rbp - 0x28], xmm0              
  000141371f06: movups   xmmword ptr [rbp - 0x18], xmm0              
  000141371f0a: movups   xmmword ptr [rbp - 8], xmm0                 
  000141371f0e: movups   xmmword ptr [rbp + 8], xmm0                 
  000141371f12: movups   xmmword ptr [rbp + 0x18], xmm0              
  000141371f16: movups   xmmword ptr [rbp + 0x28], xmm0              
  000141371f1a: movups   xmmword ptr [rbp + 0x38], xmm0              
  000141371f1e: test     rbx, rbx                                    
  000141371f21: jne      0x141371f4e                                 
  000141371f23: lea      rax, [rip + 0x173f76e]                        ; 0x142ab1698 "Asrt"
  000141371f2a: mov      edx, 0x19e                                  
  000141371f2f: lea      r9, [rip + 0x1740132]                         ; 0x142ab2068 "ASSERT(i < elementCount)"
  000141371f36: mov      qword ptr [rsp + 0x20], rax                 
  000141371f3b: lea      r8, [rip + 0x17ce9b6]                         ; 0x142b408f8 "BSN::Array<unsigned int,32>::operator []"
  000141371f42: lea      rcx, [rip + 0x173f757]                        ; 0x142ab16a0 "D:\work\branches\SC2.5.0.c\Code\Game\Packages\bsnc\2.2.13-forked\noarch\include\BSN\Types.h"
  000141371f49: call     0x141c075e0                                 
  000141371f4e: lea      r8, [rbp - 0x40]                            
  000141371f52: mov      dword ptr [rbp - 0x38], edi                 
  000141371f55: lea      rdx, [rbp + 0xa90]                          
  000141371f5c: mov      dword ptr [rbp + 0xa90], 0xffffffff         
  000141371f66: mov      rcx, r13                                    
  000141371f69: mov      dword ptr [rbp + 0xa94], 1                  
  000141371f73: call     0x14135b210                                   ; FUN_14135b210 (41B)
  000141371f78: lea      rax, [rip + 0x18917e9]                        ; 0x142c03768 "Desync.Current.SessionChecksums"
  000141371f7f: mov      edx, 0x100                                  
  000141371f84: mov      qword ptr [rsp + 0x30], rax                 
  000141371f89: lea      rcx, [rbp + 0x60]                           
  000141371f8d: lea      rax, [rip + 0x18917f3]                        ; 0x142c03787 .rdata 0x142c03787 (u32=0x73654400, f32=1.8164e+31, f64=3.1258e-85)
  000141371f94: mov      r8d, 1                                      
  000141371f9a: mov      qword ptr [rsp + 0x38], rax                 
  000141371f9f: call     0x140134750                                 
  000141371fa4: lea      r8, [rsp + 0x30]                            
  000141371fa9: lea      rdx, [rbp - 0x40]                           
  000141371fad: lea      rcx, [rbp + 0x60]                           
  000141371fb1: call     0x14135b000                                   ; FUN_14135b000 (118B)
  000141371fb6: mov      edx, dword ptr [rbp + 0x60]                 
  000141371fb9: lea      rcx, [rbp + 0x68]                           
  000141371fbd: mov      eax, dword ptr [rbp + 0x64]                 
  000141371fc0: shr      edx, 2                                      
  000141371fc3: shr      eax, 1                                      
  000141371fc5: test     al, 1                                       
  000141371fc7: mov      eax, edx                                    
  000141371fc9: lea      rdx, [rsp + 0x50]                           
  000141371fce: cmovne   rcx, qword ptr [rbp + 0x68]                 
  000141371fd3: xor      r8d, r8d                                    
  000141371fd6: add      rax, rcx                                    
  000141371fd9: mov      qword ptr [rsp + 0x50], rcx                 
  000141371fde: lea      rcx, [rbp + 0x380]                          
  000141371fe5: mov      qword ptr [rsp + 0x58], rax                 
  000141371fea: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141371fef: mov      eax, dword ptr [rbp + 0x64]                 
  000141371ff2: test     al, 2                                       
  000141371ff4: je       0x141372005                                 
  000141371ff6: test     al, 1                                       
  000141371ff8: je       0x141372005                                 
  000141371ffa: mov      rcx, qword ptr [rbp + 0x68]                 
  000141371ffe: xor      edx, edx                                    
  000141372000: call     0x140133800                                   ; FUN_140133800 (39B)
  000141372005: mov      esi, dword ptr [rip + 0x2821d75]              ; 0x143b93d80 DAT_143b93d80 (.data, init=0x0)
  00014137200b: lea      rbx, [rip + 0x173f77a]                        ; 0x142ab178c .rdata 0x142ab178c (u32=0x3e, f32=8.6881e-44, f64=3.0632e-322)
  000141372012: lea      rdi, [rip + 0x173f774]                        ; 0x142ab178d .rdata 0x142ab178d (u32=0x0, f32=0, f64=7.2911e-304)
  000141372019: test     esi, esi                                    
  00014137201b: je       0x141372394                                 
  000141372021: lea      r15, [rip + 0x1891760]                        ; 0x142c03788 "Desync.GameStart.ModChecksums<"
  000141372028: lea      r14, [rip + 0x1891777]                        ; 0x142c037a6 .rdata 0x142c037a6 (u32=0x65440000, f32=5.7849e+22, f64=9.2007e+170)
  00014137202f: lea      r13, [rip + 0x173f293]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  000141372036: dec      esi                                         
  000141372038: call     0x140562d90                                 
  00014137203d: cmp      esi, eax                                    
  00014137203f: jae      0x14137237e                                 
  000141372045: mov      rax, qword ptr [rip + 0x2821d44]              ; 0x143b93d90 DAT_143b93d90 (.data, init=0x0)
  00014137204c: mov      rbx, qword ptr [rax + rsi*8]                
  000141372050: test     rbx, rbx                                    
  000141372053: je       0x141372377                                 
  000141372059: mov      r8b, 1                                      
  00014137205c: mov      qword ptr [rsp + 0x30], r13                 
  000141372061: lea      rdx, [rsp + 0x30]                           
  000141372066: mov      qword ptr [rsp + 0x38], r13                 
  00014137206b: lea      rcx, [rbp + 0x380]                          
  000141372072: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141372077: mov      edx, 0x40                                   
  00014137207c: lea      rcx, [rbp - 0x40]                           
  000141372080: lea      r8d, [rdx - 0x3f]                           
  000141372084: call     0x140134750                                 
  000141372089: mov      edx, dword ptr [rbx]                        
  00014137208b: mov      eax, dword ptr [rbx + 4]                    
  00014137208e: shr      edx, 2                                      
  000141372091: shr      eax, 1                                      
  000141372093: test     al, 1                                       
  000141372095: je       0x14137209d                                 
  000141372097: mov      rcx, qword ptr [rbx + 8]                    
  00014137209b: jmp      0x1413720a1                                 
  00014137209d: lea      rcx, [rbx + 8]                              
  0001413720a1: mov      eax, edx                                    
  0001413720a3: lea      r8, [rsp + 0x50]                            
  0001413720a8: add      rax, rcx                                    
  0001413720ab: mov      qword ptr [rsp + 0x50], rcx                 
  0001413720b0: lea      rcx, [rbp + 0x170]                          
  0001413720b7: mov      qword ptr [rsp + 0x58], rax                 
  0001413720bc: xor      r9d, r9d                                    
  0001413720bf: mov      edx, 0x104                                  
  0001413720c4: call     0x140134700                                   ; FUN_140134700 (70B)
  0001413720c9: mov      ecx, dword ptr [rbx]                        
  0001413720cb: lea      rdx, [rsp + 0x78]                           
  0001413720d0: mov      eax, dword ptr [rbx + 4]                    
  0001413720d3: shr      ecx, 2                                      
  0001413720d6: mov      dword ptr [rbp + 0x280], ecx                
  0001413720dc: lea      rcx, [rbp - 0x40]                           
  0001413720e0: shr      eax, 1                                      
  0001413720e2: mov      qword ptr [rbp + 0x284], 0xffffffffffffffff 
  0001413720ed: mov      dword ptr [rbp + 0x28c], 0xffffffff         
  0001413720f7: mov      qword ptr [rsp + 0x78], r15                 
  0001413720fc: mov      qword ptr [rbp - 0x80], r14                 
  000141372100: call     0x140135540                                   ; FUN_140135540 (50B)
  000141372105: mov      ecx, dword ptr [rbp + 0x174]                
  00014137210b: lea      rbx, [rbp + 0x178]                          
  000141372112: mov      rdx, qword ptr [rbp + 0x178]                
  000141372119: mov      eax, ecx                                    
  00014137211b: shr      eax, 1                                      
  00014137211d: test     al, 1                                       
  00014137211f: mov      eax, dword ptr [rbp + 0x284]                
  000141372125: cmovne   rbx, rdx                                    
  000141372129: cmp      eax, -1                                     
  00014137212c: jne      0x141372154                                 
  00014137212e: mov      edx, dword ptr [rbp + 0x280]                
  000141372134: mov      rcx, rbx                                    
  000141372137: add      rdx, rbx                                    
  00014137213a: call     0x140185c70                                 
  00014137213f: mov      rdx, qword ptr [rbp + 0x178]                
  000141372146: sub      eax, ebx                                    
  000141372148: mov      ecx, dword ptr [rbp + 0x174]                
  00014137214e: mov      dword ptr [rbp + 0x284], eax                
  000141372154: shr      ecx, 1                                      
  000141372156: test     eax, eax                                    
  000141372158: jne      0x141372188                                 
  00014137215a: mov      eax, dword ptr [rbp + 0x170]                
  000141372160: shr      eax, 2                                      
  000141372163: test     cl, 1                                       
  000141372166: lea      rcx, [rbp + 0x178]                          
  00014137216d: cmovne   rcx, rdx                                    
  000141372171: lea      rdx, [rsp + 0x68]                           
  000141372176: add      rax, rcx                                    
  000141372179: mov      qword ptr [rsp + 0x68], rcx                 
  00014137217e: mov      qword ptr [rsp + 0x70], rax                 
  000141372183: jmp      0x141372246                                 
  000141372188: test     cl, 1                                       
  00014137218b: lea      rbx, [rbp + 0x178]                          
  000141372192: mov      ecx, dword ptr [rbp + 0x288]                
  000141372198: cmovne   rbx, rdx                                    
  00014137219c: cmp      ecx, -1                                     
  00014137219f: jne      0x14137222c                                 
  0001413721a5: cmp      eax, ecx                                    
  0001413721a7: jne      0x1413721c2                                 
  0001413721a9: mov      edx, dword ptr [rbp + 0x280]                
  0001413721af: mov      rcx, rbx                                    
  0001413721b2: add      rdx, rbx                                    
  0001413721b5: call     0x140185c70                                 
  0001413721ba: sub      eax, ebx                                    
  0001413721bc: mov      dword ptr [rbp + 0x284], eax                
  0001413721c2: mov      edx, dword ptr [rbp + 0x280]                
  0001413721c8: mov      r14d, ebx                                   
  0001413721cb: mov      edi, eax                                    
  0001413721cd: add      rdx, rbx                                    
  0001413721d0: mov      eax, dword ptr [rbp + 0x28c]                
  0001413721d6: add      rdi, rbx                                    
  0001413721d9: mov      rcx, rdi                                    
  0001413721dc: cmp      eax, -1                                     
  0001413721df: jne      0x141372211                                 
  0001413721e1: lea      r8, [rbp + 0xa98]                           
  0001413721e8: call     0x140185ea0                                 
  0001413721ed: mov      rdx, qword ptr [rbp + 0xa98]                
  0001413721f4: sub      eax, ebx                                    
  0001413721f6: mov      rcx, rdi                                    
  0001413721f9: mov      dword ptr [rbp + 0x28c], eax                
  0001413721ff: call     0x140185f70                                 
  000141372204: mov      rcx, rax                                    
  000141372207: sub      ecx, ebx                                    
  000141372209: mov      dword ptr [rbp + 0x288], ecx                
  00014137220f: jmp      0x141372225                                 
  000141372211: lea      rdx, [rbx + rax]                            
  000141372215: call     0x140185f70                                 
  00014137221a: sub      eax, r14d                                   
  00014137221d: mov      ecx, eax                                    
  00014137221f: mov      dword ptr [rbp + 0x288], eax                
  000141372225: lea      r14, [rip + 0x189157a]                        ; 0x142c037a6 .rdata 0x142c037a6 (u32=0x65440000, f32=5.7849e+22, f64=9.2007e+170)
  00014137222c: mov      eax, ecx                                    
  00014137222e: lea      rdx, [rbp - 0x58]                           
  000141372232: add      rax, rbx                                    
  000141372235: mov      qword ptr [rbp - 0x58], rax                 
  000141372239: mov      eax, dword ptr [rbp + 0x280]                
  00014137223f: add      rax, rbx                                    
  000141372242: mov      qword ptr [rbp - 0x50], rax                 
  000141372246: lea      rcx, [rbp - 0x40]                           
  00014137224a: call     0x140135540                                   ; FUN_140135540 (50B)
  00014137224f: lea      rbx, [rip + 0x173f536]                        ; 0x142ab178c .rdata 0x142ab178c (u32=0x3e, f32=8.6881e-44, f64=3.0632e-322)
  000141372256: lea      rdi, [rip + 0x173f530]                        ; 0x142ab178d .rdata 0x142ab178d (u32=0x0, f32=0, f64=7.2911e-304)
  00014137225d: mov      qword ptr [rbp - 0x68], rbx                 
  000141372261: lea      rdx, [rbp - 0x68]                           
  000141372265: mov      qword ptr [rbp - 0x60], rdi                 
  000141372269: lea      rcx, [rbp - 0x40]                           
  00014137226d: call     0x140135540                                   ; FUN_140135540 (50B)
  000141372272: lea      rdx, [rbp + 0x5d0]                          
  000141372279: mov      qword ptr [rbp + 0x5d0], r12                
  000141372280: mov      ecx, esi                                    
  000141372282: call     0x140562d70                                 
  000141372287: mov      eax, dword ptr [rbp - 0x3c]                 
  00014137228a: lea      rcx, [rbp - 0x38]                           
  00014137228e: mov      edx, dword ptr [rbp - 0x40]                 
  000141372291: mov      r8d, 1                                      
  000141372297: shr      edx, 2                                      
  00014137229a: shr      eax, 1                                      
  00014137229c: test     al, 1                                       
  00014137229e: mov      eax, edx                                    
  0001413722a0: mov      edx, 0x100                                  
  0001413722a5: cmovne   rcx, qword ptr [rbp - 0x38]                 
  0001413722aa: add      rax, rcx                                    
  0001413722ad: mov      qword ptr [rbp + 0x50], rcx                 
  0001413722b1: lea      rcx, [rbp + 0x60]                           
  0001413722b5: mov      qword ptr [rbp + 0x58], rax                 
  0001413722b9: call     0x140134750                                 
  0001413722be: lea      r8, [rbp + 0x50]                            
  0001413722c2: lea      rdx, [rbp + 0x5d0]                          
  0001413722c9: lea      rcx, [rbp + 0x60]                           
  0001413722cd: call     0x14135ae00                                   ; FUN_14135ae00 (115B)
  0001413722d2: mov      edx, dword ptr [rbp + 0x60]                 
  0001413722d5: lea      rcx, [rbp + 0x68]                           
  0001413722d9: mov      eax, dword ptr [rbp + 0x64]                 
  0001413722dc: shr      edx, 2                                      
  0001413722df: shr      eax, 1                                      
  0001413722e1: test     al, 1                                       
  0001413722e3: mov      eax, edx                                    
  0001413722e5: lea      rdx, [rbp - 0x78]                           
  0001413722e9: cmovne   rcx, qword ptr [rbp + 0x68]                 
  0001413722ee: xor      r8d, r8d                                    
  0001413722f1: add      rax, rcx                                    
  0001413722f4: mov      qword ptr [rbp - 0x78], rcx                 
  0001413722f8: lea      rcx, [rbp + 0x380]                          
  0001413722ff: mov      qword ptr [rbp - 0x70], rax                 
  000141372303: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141372308: mov      eax, dword ptr [rbp + 0x64]                 
  00014137230b: test     al, 2                                       
  00014137230d: je       0x14137231e                                 
  00014137230f: test     al, 1                                       
  000141372311: je       0x14137231e                                 
  000141372313: mov      rcx, qword ptr [rbp + 0x68]                 
  000141372317: xor      edx, edx                                    
  000141372319: call     0x140133800                                   ; FUN_140133800 (39B)
  00014137231e: mov      eax, dword ptr [rbp + 0x174]                
  000141372324: and      eax, 3                                      
  000141372327: mov      qword ptr [rbp + 0x5d0], r12                
  00014137232e: cmp      al, 3                                       
  000141372330: jne      0x141372340                                 
  000141372332: mov      rcx, qword ptr [rbp + 0x178]                
  000141372339: xor      edx, edx                                    
  00014137233b: call     0x140133800                                   ; FUN_140133800 (39B)
  000141372340: mov      eax, dword ptr [rbp - 0x3c]                 
  000141372343: mov      dword ptr [rbp + 0x174], 0xa                
  00014137234d: mov      dword ptr [rbp + 0x170], 4                  
  000141372357: mov      qword ptr [rbp + 0x178], 0xbad              
  000141372362: test     al, 2                                       
  000141372364: je       0x14137237e                                 
  000141372366: test     al, 1                                       
  000141372368: je       0x14137237e                                 
  00014137236a: mov      rcx, qword ptr [rbp - 0x38]                 
  00014137236e: xor      edx, edx                                    
  000141372370: call     0x140133800                                   ; FUN_140133800 (39B)
  000141372375: jmp      0x14137237e                                 
  000141372377: lea      rbx, [rip + 0x173f40e]                        ; 0x142ab178c .rdata 0x142ab178c (u32=0x3e, f32=8.6881e-44, f64=3.0632e-322)
  00014137237e: test     esi, esi                                    
  000141372380: jne      0x141372036                                 
  000141372386: mov      r13, qword ptr [rbp + 0xa80]                
  00014137238d: lea      r14, [rip + 0x173ef35]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  000141372394: mov      r8b, 1                                      
  000141372397: mov      qword ptr [rsp + 0x30], r14                 
  00014137239c: lea      rdx, [rsp + 0x30]                           
  0001413723a1: mov      qword ptr [rsp + 0x38], r14                 
  0001413723a6: lea      rcx, [rbp + 0x380]                          
  0001413723ad: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001413723b2: mov      edx, 0x40                                   
  0001413723b7: lea      rcx, [rbp - 0x40]                           
  0001413723bb: lea      r8d, [rdx - 0x3f]                           
  0001413723bf: call     0x140134750                                 
  0001413723c4: lea      rax, [rip + 0x18913dd]                        ; 0x142c037a8 "Desync.GameStart.SessionLobby.Turn<"
  0001413723cb: mov      qword ptr [rsp + 0x30], rax                 
  0001413723d0: lea      rdx, [rsp + 0x30]                           
  0001413723d5: lea      rax, [rip + 0x18913ef]                        ; 0x142c037cb .rdata 0x142c037cb (u32=0x5d3a00, f32=8.5615e-39, f64=1.4661e-307)
  0001413723dc: lea      rcx, [rbp - 0x40]                           
  0001413723e0: mov      qword ptr [rsp + 0x38], rax                 
  0001413723e5: call     0x140135540                                   ; FUN_140135540 (50B)
  0001413723ea: mov      edx, dword ptr [r13 + 0x74]                 
  0001413723ee: lea      rcx, [rbp - 0x40]                           
  0001413723f2: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  0001413723f7: lea      rdx, [rsp + 0x30]                           
  0001413723fc: mov      qword ptr [rsp + 0x30], rbx                 
  000141372401: mov      rcx, rax                                    
  000141372404: mov      qword ptr [rsp + 0x38], rdi                 
  000141372409: call     0x140135540                                   ; FUN_140135540 (50B)
  00014137240e: cmp      dword ptr [rbp + 0x3b0], r12d               
  000141372415: ja       0x1413724fb                                 
  00014137241b: mov      edx, 0x80                                   
  000141372420: lea      rcx, [rbp + 0x60]                           
  000141372424: lea      r8d, [rdx - 0x7f]                           
  000141372428: call     0x140134750                                 
  00014137242d: lea      rax, [rip + 0x17425c4]                        ; 0x142ab49f8 .rdata 0x142ab49f8 (u32=0x5b, f32=1.2752e-43, f64=1.9735e-312)
  000141372434: mov      qword ptr [rsp + 0x30], rax                 
  000141372439: lea      rdx, [rsp + 0x30]                           
  00014137243e: lea      rax, [rip + 0x17425b4]                        ; 0x142ab49f9 .rdata 0x142ab49f9 (u32=0x5d000000, f32=5.7646e+17, f64=7.1054e-15)
  000141372445: lea      rcx, [rbp + 0x60]                           
  000141372449: mov      qword ptr [rsp + 0x38], rax                 
  00014137244e: call     0x140135540                                   ; FUN_140135540 (50B)
  000141372453: mov      edx, dword ptr [rbp - 0x40]                 
  000141372456: lea      rcx, [rbp - 0x38]                           
  00014137245a: mov      eax, dword ptr [rbp - 0x3c]                 
  00014137245d: shr      edx, 2                                      
  000141372460: shr      eax, 1                                      
  000141372462: test     al, 1                                       
  000141372464: mov      eax, edx                                    
  000141372466: lea      rdx, [rsp + 0x50]                           
  00014137246b: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000141372470: add      rax, rcx                                    
  000141372473: mov      qword ptr [rsp + 0x50], rcx                 
  000141372478: lea      rcx, [rbp + 0x60]                           
  00014137247c: mov      qword ptr [rsp + 0x58], rax                 
  000141372481: call     0x140135540                                   ; FUN_140135540 (50B)
  000141372486: lea      rax, [rip + 0x189133f]                        ; 0x142c037cc .rdata 0x142c037cc (u32=0x5d3a, f32=3.3443e-41, f64=3.17e-310)
  00014137248d: mov      qword ptr [rsp + 0x78], rax                 
  000141372492: lea      rdx, [rsp + 0x78]                           
  000141372497: lea      rax, [rip + 0x1891330]                        ; 0x142c037ce .rdata 0x142c037ce (u32=0x3a5b0000, f32=0.00083542, f64=4.8371e-315)
  00014137249e: lea      rcx, [rbp + 0x60]                           
  0001413724a2: mov      qword ptr [rbp - 0x80], rax                 
  0001413724a6: call     0x140135540                                   ; FUN_140135540 (50B)
  0001413724ab: mov      edx, dword ptr [rbp + 0x60]                 
  0001413724ae: lea      rcx, [rbp + 0x68]                           
  0001413724b2: mov      eax, dword ptr [rbp + 0x64]                 
  0001413724b5: mov      r8b, 1                                      
  0001413724b8: shr      edx, 2                                      
  0001413724bb: shr      eax, 1                                      
  0001413724bd: test     al, 1                                       
  0001413724bf: mov      eax, edx                                    
  0001413724c1: lea      rdx, [rsp + 0x68]                           
  0001413724c6: cmovne   rcx, qword ptr [rbp + 0x68]                 
  0001413724cb: add      rax, rcx                                    
  0001413724ce: mov      qword ptr [rsp + 0x68], rcx                 
  0001413724d3: lea      rcx, [rbp + 0x380]                          
  0001413724da: mov      qword ptr [rsp + 0x70], rax                 
  0001413724df: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001413724e4: mov      rax, qword ptr [rbp + 0x64]                 
  0001413724e8: test     al, 2                                       
  0001413724ea: je       0x1413724fb                                 
  0001413724ec: test     al, 1                                       
  0001413724ee: je       0x1413724fb                                 
  0001413724f0: mov      rcx, qword ptr [rbp + 0x68]                 
  0001413724f4: xor      edx, edx                                    
  0001413724f6: call     0x140133800                                   ; FUN_140133800 (39B)
  0001413724fb: mov      edx, 0x200                                  
  000141372500: lea      rcx, [rbp + 0x170]                          
  000141372507: mov      r8d, 1                                      
  00014137250d: call     0x140134750                                 
  000141372512: xor      edx, edx                                    
  000141372514: lea      rcx, [rbp + 0x5d0]                          
  00014137251b: call     0x141c0d8a0                                   ; FUN_141c0d8a0 (60B)
  000141372520: lea      rax, [rip + 0x1890a79]                        ; 0x142c02fa0 .rdata 0x142c02fa0 (u32=0x41363e30, f32=11.39, f64=2.6625e-314)
  000141372527: mov      byte ptr [r13 + 0x95ec4], r12b              
  00014137252e: mov      r8d, dword ptr [rip + 0x18b14d7]              ; 0x142c23a0c .rdata 0x142c23a0c (u32=0x34b, f32=1.1813e-42, f64=1.7995e-311)
  000141372535: lea      r9, [r13 + 0x82c10]                         
  00014137253c: mov      qword ptr [rbp + 0x5d0], rax                
  000141372543: lea      rdx, [rip + 0x47c4276]                        ; 0x145b367c0 DAT_145b367c0 (.bss)
  00014137254a: lea      rax, [rbp + 0x170]                          
  000141372551: mov      qword ptr [rbp + 0xa30], r14                
  000141372558: mov      qword ptr [rbp + 0xa20], rax                
  00014137255f: lea      rcx, [rbp + 0x5d0]                          
  000141372566: lea      rax, [rip + 0x1742e43]                        ; 0x142ab53b0 .rdata 0x142ab53b0 (u32=0xa, f32=1.4013e-44, f64=4.9407e-323)
  00014137256d: mov      dword ptr [rbp + 0xa38], r12d               
  000141372574: mov      qword ptr [rbp + 0xa28], rax                
  00014137257b: call     0x141c0dfd0                                   ; FUN_141c0dfd0 (34B)
  000141372580: mov      eax, dword ptr [rbp + 0x174]                
  000141372586: lea      rcx, [rbp + 0x178]                          
  00014137258d: mov      r8d, dword ptr [rbp + 0x170]                
  000141372594: lea      rdx, [rsp + 0x30]                           
  000141372599: shr      r8d, 2                                      
  00014137259d: shr      eax, 1                                      
  00014137259f: test     al, 1                                       
  0001413725a1: mov      eax, r8d                                    
  0001413725a4: cmovne   rcx, qword ptr [rbp + 0x178]                
  0001413725ac: xor      r8d, r8d                                    
  0001413725af: add      rax, rcx                                    
  0001413725b2: mov      qword ptr [rsp + 0x30], rcx                 
  0001413725b7: lea      rcx, [rbp + 0x380]                          
  0001413725be: mov      qword ptr [rsp + 0x38], rax                 
  0001413725c3: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001413725c8: cmp      dword ptr [rbp + 0x3b0], r12d               
  0001413725cf: ja       0x1413726b5                                 
  0001413725d5: mov      edx, 0x80                                   
  0001413725da: lea      rcx, [rbp + 0x60]                           
  0001413725de: lea      r8d, [rdx - 0x7f]                           
  0001413725e2: call     0x140134750                                 
  0001413725e7: lea      rax, [rip + 0x18911e2]                        ; 0x142c037d0 .rdata 0x142c037d0 (u32=0x3a5b, f32=2.0934e-41, f64=7.3808e-320)
  0001413725ee: mov      qword ptr [rsp + 0x30], rax                 
  0001413725f3: lea      rdx, [rsp + 0x30]                           
  0001413725f8: lea      rax, [rip + 0x18911d3]                        ; 0x142c037d2 .rdata 0x142c037d2 (u32=0x0, f32=0, f64=6.4836e+179)
  0001413725ff: lea      rcx, [rbp + 0x60]                           
  000141372603: mov      qword ptr [rsp + 0x38], rax                 
  000141372608: call     0x140135540                                   ; FUN_140135540 (50B)
  00014137260d: mov      edx, dword ptr [rbp - 0x40]                 
  000141372610: lea      rcx, [rbp - 0x38]                           
  000141372614: mov      eax, dword ptr [rbp - 0x3c]                 
  000141372617: shr      edx, 2                                      
  00014137261a: shr      eax, 1                                      
  00014137261c: test     al, 1                                       
  00014137261e: mov      eax, edx                                    
  000141372620: lea      rdx, [rsp + 0x50]                           
  000141372625: cmovne   rcx, qword ptr [rbp - 0x38]                 
  00014137262a: add      rax, rcx                                    
  00014137262d: mov      qword ptr [rsp + 0x50], rcx                 
  000141372632: lea      rcx, [rbp + 0x60]                           
  000141372636: mov      qword ptr [rsp + 0x58], rax                 
  00014137263b: call     0x140135540                                   ; FUN_140135540 (50B)
  000141372640: lea      rax, [rip + 0x17423b5]                        ; 0x142ab49fc .rdata 0x142ab49fc (u32=0x5d, f32=1.3032e-43, f64=1.2944e-312)
  000141372647: mov      qword ptr [rsp + 0x78], rax                 
  00014137264c: lea      rdx, [rsp + 0x78]                           
  000141372651: lea      rax, [rip + 0x17423a5]                        ; 0x142ab49fd .rdata 0x142ab49fd (u32=0x3d000000, f32=0.03125, f64=7.2911e-304)
  000141372658: lea      rcx, [rbp + 0x60]                           
  00014137265c: mov      qword ptr [rbp - 0x80], rax                 
  000141372660: call     0x140135540                                   ; FUN_140135540 (50B)
  000141372665: mov      edx, dword ptr [rbp + 0x60]                 
  000141372668: lea      rcx, [rbp + 0x68]                           
  00014137266c: mov      eax, dword ptr [rbp + 0x64]                 
  00014137266f: mov      r8b, 1                                      
  000141372672: shr      edx, 2                                      
  000141372675: shr      eax, 1                                      
  000141372677: test     al, 1                                       
  000141372679: mov      eax, edx                                    
  00014137267b: lea      rdx, [rsp + 0x68]                           
  000141372680: cmovne   rcx, qword ptr [rbp + 0x68]                 
  000141372685: add      rax, rcx                                    
  000141372688: mov      qword ptr [rsp + 0x68], rcx                 
  00014137268d: lea      rcx, [rbp + 0x380]                          
  000141372694: mov      qword ptr [rsp + 0x70], rax                 
  000141372699: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  00014137269e: mov      rax, qword ptr [rbp + 0x64]                 
  0001413726a2: test     al, 2                                       
  0001413726a4: je       0x1413726b5                                 
  0001413726a6: test     al, 1                                       
  0001413726a8: je       0x1413726b5                                 
  0001413726aa: mov      rcx, qword ptr [rbp + 0x68]                 
  0001413726ae: xor      edx, edx                                    
  0001413726b0: call     0x140133800                                   ; FUN_140133800 (39B)
  0001413726b5: lea      rax, [rip + 0x19732cc]                        ; 0x142ce5988 .rdata 0x142ce5988 (u32=0x41363eb0, f32=11.39, f64=2.6625e-314)
  0001413726bc: lea      rcx, [rbp + 0x5d0]                          
  0001413726c3: mov      qword ptr [rbp + 0x5d0], rax                
  0001413726ca: call     0x141c085d0                                   ; FUN_141c085d0 (50B)
  0001413726cf: mov      eax, dword ptr [rbp + 0x174]                
  0001413726d5: test     al, 2                                       
  0001413726d7: je       0x1413726eb                                 
  0001413726d9: test     al, 1                                       
  0001413726db: je       0x1413726eb                                 
  0001413726dd: mov      rcx, qword ptr [rbp + 0x178]                
  0001413726e4: xor      edx, edx                                    
  0001413726e6: call     0x140133800                                   ; FUN_140133800 (39B)
  0001413726eb: mov      rax, qword ptr [rbp - 0x3c]                 
  0001413726ef: mov      dword ptr [rbp + 0x174], 0xa                
  0001413726f9: mov      dword ptr [rbp + 0x170], 4                  
  000141372703: mov      qword ptr [rbp + 0x178], 0xbad              
  00014137270e: test     al, 2                                       
  000141372710: je       0x141372721                                 
  000141372712: test     al, 1                                       
  000141372714: je       0x141372721                                 
  000141372716: mov      rcx, qword ptr [rbp - 0x38]                 
  00014137271a: xor      edx, edx                                    
  00014137271c: call     0x140133800                                   ; FUN_140133800 (39B)
  000141372721: mov      edx, dword ptr [r13 + 0x95ee8]              
  000141372728: mov      r15d, r12d                                  
  00014137272b: mov      esi, dword ptr [r13 + 0x95f04]              
  000141372732: mov      r14d, edx                                   
  000141372735: test     edx, edx                                    
  000141372737: je       0x141372994                                 
  00014137273d: mov      r8, qword ptr [r13 + 0x95ef8]               
  000141372744: nop      dword ptr [rax]                             
  000141372748: nop      dword ptr [rax + rax]                       
  000141372750: lea      ecx, [rsi + 1]                              
  000141372753: mov      eax, r12d                                   
  000141372756: cmp      ecx, edx                                    
  000141372758: cmovne   eax, ecx                                    
  00014137275b: mov      esi, eax                                    
  00014137275d: shl      rax, 5                                      
  000141372761: cmp      dword ptr [rax + r8 + 8], r12d              
  000141372766: jne      0x141372778                                 
  000141372768: lea      eax, [r14 - 1]                              
  00014137276c: mov      r14d, eax                                   
  00014137276f: test     eax, eax                                    
  000141372771: jne      0x141372750                                 
  000141372773: jmp      0x141372994                                 
  000141372778: lea      rbx, [rip + 0x1891059]                        ; 0x142c037d8 "Desync.History.GameChecksums.Turn<"
  00014137277f: lea      rdi, [rip + 0x1891074]                        ; 0x142c037fa .rdata 0x142c037fa (u32=0x0, f32=0, f64=6.0323e-86)
  000141372786: nop      word ptr [rax + rax]                        
  000141372790: lea      rax, [rip + 0x173eb32]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  000141372797: mov      r8b, 1                                      
  00014137279a: lea      rdx, [rsp + 0x30]                           
  00014137279f: mov      qword ptr [rsp + 0x30], rax                 
  0001413727a4: lea      rcx, [rbp + 0x380]                          
  0001413727ab: mov      qword ptr [rsp + 0x38], rax                 
  0001413727b0: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001413727b5: mov      edx, 0x40                                   
  0001413727ba: lea      rcx, [rbp - 0x40]                           
  0001413727be: lea      r8d, [rdx - 0x3f]                           
  0001413727c2: call     0x140134750                                 
  0001413727c7: lea      rdx, [rsp + 0x50]                           
  0001413727cc: mov      qword ptr [rsp + 0x50], rbx                 
  0001413727d1: lea      rcx, [rbp - 0x40]                           
  0001413727d5: mov      qword ptr [rsp + 0x58], rdi                 
  0001413727da: call     0x140135540                                   ; FUN_140135540 (50B)
  0001413727df: mov      rax, qword ptr [r13 + 0x95ef8]              
  0001413727e6: lea      rcx, [rbp - 0x40]                           
  0001413727ea: mov      r12d, esi                                   
  0001413727ed: shl      r12, 5                                      
  0001413727f1: mov      edx, dword ptr [r12 + rax]                  
  0001413727f5: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  0001413727fa: mov      rbx, rax                                    
  0001413727fd: lea      rdx, [rsp + 0x78]                           
  000141372802: lea      rax, [rip + 0x1890ff7]                        ; 0x142c03800 ">.GameLoop<"
  000141372809: mov      rcx, rbx                                    
  00014137280c: mov      qword ptr [rsp + 0x78], rax                 
  000141372811: lea      rax, [rip + 0x1890ff3]                        ; 0x142c0380b .rdata 0x142c0380b (u32=0x0, f32=0, f64=7.4344e+247)
  000141372818: mov      qword ptr [rbp - 0x80], rax                 
  00014137281c: call     0x140135540                                   ; FUN_140135540 (50B)
  000141372821: mov      ecx, r15d                                   
  000141372824: imul     rdi, rcx, 0x410                             
  00014137282b: mov      rcx, qword ptr [r13 + 0x95ef8]              
  000141372832: mov      rdx, qword ptr [r12 + rcx + 0x18]           
  000141372837: mov      rcx, rbx                                    
  00014137283a: mov      edx, dword ptr [rdi + rdx]                  
  00014137283d: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000141372842: lea      rcx, [rip + 0x173ef43]                        ; 0x142ab178c .rdata 0x142ab178c (u32=0x3e, f32=8.6881e-44, f64=3.0632e-322)
  000141372849: mov      qword ptr [rsp + 0x68], rcx                 
  00014137284e: lea      rdx, [rsp + 0x68]                           
  000141372853: lea      rcx, [rip + 0x173ef33]                        ; 0x142ab178d .rdata 0x142ab178d (u32=0x0, f32=0, f64=7.2911e-304)
  00014137285a: mov      qword ptr [rsp + 0x70], rcx                 
  00014137285f: mov      rcx, rax                                    
  000141372862: call     0x140135540                                   ; FUN_140135540 (50B)
  000141372867: mov      eax, dword ptr [rbp - 0x3c]                 
  00014137286a: lea      rcx, [rbp - 0x38]                           
  00014137286e: mov      edx, dword ptr [rbp - 0x40]                 
  000141372871: mov      r8d, 1                                      
  000141372877: shr      eax, 1                                      
  000141372879: shr      edx, 2                                      
  00014137287c: test     al, 1                                       
  00014137287e: mov      eax, edx                                    
  000141372880: mov      edx, 0x100                                  
  000141372885: cmovne   rcx, qword ptr [rbp - 0x38]                 
  00014137288a: add      rax, rcx                                    
  00014137288d: mov      qword ptr [rbp - 0x58], rcx                 
  000141372891: mov      qword ptr [rbp - 0x50], rax                 
  000141372895: lea      rcx, [rbp + 0x60]                           
  000141372899: mov      rax, qword ptr [r13 + 0x95ef8]              
  0001413728a0: mov      rbx, qword ptr [r12 + rax + 0x18]           
  0001413728a5: call     0x140134750                                 
  0001413728aa: lea      rdx, [rbx + 8]                              
  0001413728ae: add      rdx, rdi                                    
  0001413728b1: lea      r8, [rbp - 0x58]                            
  0001413728b5: lea      rcx, [rbp + 0x60]                           
  0001413728b9: call     0x14135ae00                                   ; FUN_14135ae00 (115B)
  0001413728be: mov      edx, dword ptr [rbp + 0x60]                 
  0001413728c1: lea      rcx, [rbp + 0x68]                           
  0001413728c5: mov      eax, dword ptr [rbp + 0x64]                 
  0001413728c8: shr      edx, 2                                      
  0001413728cb: shr      eax, 1                                      
  0001413728cd: test     al, 1                                       
  0001413728cf: mov      eax, edx                                    
  0001413728d1: lea      rdx, [rbp - 0x68]                           
  0001413728d5: cmovne   rcx, qword ptr [rbp + 0x68]                 
  0001413728da: xor      r8d, r8d                                    
  0001413728dd: add      rax, rcx                                    
  0001413728e0: mov      qword ptr [rbp - 0x68], rcx                 
  0001413728e4: lea      rcx, [rbp + 0x380]                          
  0001413728eb: mov      qword ptr [rbp - 0x60], rax                 
  0001413728ef: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  0001413728f4: mov      eax, dword ptr [rbp + 0x64]                 
  0001413728f7: test     al, 2                                       
  0001413728f9: je       0x14137290a                                 
  0001413728fb: test     al, 1                                       
  0001413728fd: je       0x14137290a                                 
  0001413728ff: mov      rcx, qword ptr [rbp + 0x68]                 
  000141372903: xor      edx, edx                                    
  000141372905: call     0x140133800                                   ; FUN_140133800 (39B)
  00014137290a: mov      eax, dword ptr [rbp - 0x3c]                 
  00014137290d: test     al, 2                                       
  00014137290f: je       0x141372920                                 
  000141372911: test     al, 1                                       
  000141372913: je       0x141372920                                 
  000141372915: mov      rcx, qword ptr [rbp - 0x38]                 
  000141372919: xor      edx, edx                                    
  00014137291b: call     0x140133800                                   ; FUN_140133800 (39B)
  000141372920: mov      rdx, qword ptr [r13 + 0x95ef8]              
  000141372927: inc      r15d                                        
  00014137292a: cmp      r15d, dword ptr [r12 + rdx + 8]             
  00014137292f: jb       0x14137297a                                 
  000141372931: xor      r12d, r12d                                  
  000141372934: lea      eax, [r14 - 1]                              
  000141372938: mov      r15d, r12d                                  
  00014137293b: mov      r14d, eax                                   
  00014137293e: test     eax, eax                                    
  000141372940: je       0x14137297d                                 
  000141372942: mov      r8d, dword ptr [r13 + 0x95ee8]              
  000141372949: nop      dword ptr [rax]                             
  000141372950: lea      ecx, [rsi + 1]                              
  000141372953: mov      eax, r12d                                   
  000141372956: cmp      ecx, r8d                                    
  000141372959: cmovne   eax, ecx                                    
  00014137295c: mov      ecx, eax                                    
  00014137295e: mov      esi, eax                                    
  000141372960: shl      rax, 5                                      
  000141372964: cmp      dword ptr [rax + rdx + 8], r12d             
  000141372969: jne      0x14137297d                                 
  00014137296b: lea      eax, [r14 - 1]                              
  00014137296f: mov      esi, ecx                                    
  000141372971: mov      r14d, eax                                   
  000141372974: test     eax, eax                                    
  000141372976: jne      0x141372950                                 
  000141372978: jmp      0x14137297d                                 
  00014137297a: xor      r12d, r12d                                  
  00014137297d: lea      rbx, [rip + 0x1890e54]                        ; 0x142c037d8 "Desync.History.GameChecksums.Turn<"
  000141372984: lea      rdi, [rip + 0x1890e6f]                        ; 0x142c037fa .rdata 0x142c037fa (u32=0x0, f32=0, f64=6.0323e-86)
  00014137298b: test     r14d, r14d                                  
  00014137298e: jne      0x141372790                                 
  000141372994: mov      edx, dword ptr [r13 + 0x95ec8]              
  00014137299b: mov      r15d, r12d                                  
  00014137299e: mov      esi, dword ptr [r13 + 0x95ee4]              
  0001413729a5: mov      r14d, edx                                   
  0001413729a8: test     edx, edx                                    
  0001413729aa: je       0x141372bfe                                 
  0001413729b0: mov      r8, qword ptr [r13 + 0x95ed8]               
  0001413729b7: nop      word ptr [rax + rax]                        
  0001413729c0: lea      ecx, [rsi + 1]                              
  0001413729c3: mov      eax, r12d                                   
  0001413729c6: cmp      ecx, edx                                    
  0001413729c8: cmovne   eax, ecx                                    
  0001413729cb: mov      esi, eax                                    
  0001413729cd: shl      rax, 5                                      
  0001413729d1: cmp      dword ptr [rax + r8 + 8], 0                 
  0001413729d7: jne      0x1413729e9                                 
  0001413729d9: lea      eax, [r14 - 1]                              
  0001413729dd: mov      r14d, eax                                   
  0001413729e0: test     eax, eax                                    
  0001413729e2: jne      0x1413729c0                                 
  0001413729e4: jmp      0x141372bfe                                 
  0001413729e9: lea      rbx, [rip + 0x1890e20]                        ; 0x142c03810 "Desync.History.SessionChecksums.Turn<"
  0001413729f0: lea      rdi, [rip + 0x1890e3e]                        ; 0x142c03835 .rdata 0x142c03835 (u32=0x20000000, f32=1.0842e-19, f64=5.7195e+188)
  0001413729f7: nop      word ptr [rax + rax]                        
  000141372a00: lea      rax, [rip + 0x173e8c2]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  000141372a07: mov      r8b, 1                                      
  000141372a0a: lea      rdx, [rsp + 0x30]                           
  000141372a0f: mov      qword ptr [rsp + 0x30], rax                 
  000141372a14: lea      rcx, [rbp + 0x380]                          
  000141372a1b: mov      qword ptr [rsp + 0x38], rax                 
  000141372a20: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141372a25: mov      edx, 0x40                                   
  000141372a2a: lea      rcx, [rbp - 0x40]                           
  000141372a2e: lea      r8d, [rdx - 0x3f]                           
  000141372a32: call     0x140134750                                 
  000141372a37: lea      rdx, [rsp + 0x50]                           
  000141372a3c: mov      qword ptr [rsp + 0x50], rbx                 
  000141372a41: lea      rcx, [rbp - 0x40]                           
  000141372a45: mov      qword ptr [rsp + 0x58], rdi                 
  000141372a4a: call     0x140135540                                   ; FUN_140135540 (50B)
  000141372a4f: mov      rax, qword ptr [r13 + 0x95ed8]              
  000141372a56: lea      rcx, [rbp - 0x40]                           
  000141372a5a: mov      r12d, esi                                   
  000141372a5d: shl      r12, 5                                      
  000141372a61: mov      edx, dword ptr [r12 + rax]                  
  000141372a65: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000141372a6a: mov      rbx, rax                                    
  000141372a6d: lea      rdx, [rsp + 0x78]                           
  000141372a72: lea      rax, [rip + 0x1890d87]                        ; 0x142c03800 ">.GameLoop<"
  000141372a79: mov      rcx, rbx                                    
  000141372a7c: mov      qword ptr [rsp + 0x78], rax                 
  000141372a81: lea      rax, [rip + 0x1890d83]                        ; 0x142c0380b .rdata 0x142c0380b (u32=0x0, f32=0, f64=7.4344e+247)
  000141372a88: mov      qword ptr [rbp - 0x80], rax                 
  000141372a8c: call     0x140135540                                   ; FUN_140135540 (50B)
  000141372a91: mov      ecx, r15d                                   
  000141372a94: lea      rdi, [rcx + rcx*8]                          
  000141372a98: mov      rcx, qword ptr [r13 + 0x95ed8]              
  000141372a9f: shl      rdi, 4                                      
  000141372aa3: mov      rdx, qword ptr [r12 + rcx + 0x18]           
  000141372aa8: mov      rcx, rbx                                    
  000141372aab: mov      edx, dword ptr [rdi + rdx]                  
  000141372aae: call     0x1401350d0                                   ; FUN_1401350d0 (126B)
  000141372ab3: lea      rcx, [rip + 0x173ecd2]                        ; 0x142ab178c .rdata 0x142ab178c (u32=0x3e, f32=8.6881e-44, f64=3.0632e-322)
  000141372aba: mov      qword ptr [rsp + 0x68], rcx                 
  000141372abf: lea      rdx, [rsp + 0x68]                           
  000141372ac4: lea      rcx, [rip + 0x173ecc2]                        ; 0x142ab178d .rdata 0x142ab178d (u32=0x0, f32=0, f64=7.2911e-304)
  000141372acb: mov      qword ptr [rsp + 0x70], rcx                 
  000141372ad0: mov      rcx, rax                                    
  000141372ad3: call     0x140135540                                   ; FUN_140135540 (50B)
  000141372ad8: mov      eax, dword ptr [rbp - 0x3c]                 
  000141372adb: lea      rcx, [rbp - 0x38]                           
  000141372adf: mov      edx, dword ptr [rbp - 0x40]                 
  000141372ae2: mov      r8d, 1                                      
  000141372ae8: shr      eax, 1                                      
  000141372aea: shr      edx, 2                                      
  000141372aed: test     al, 1                                       
  000141372aef: mov      eax, edx                                    
  000141372af1: mov      edx, 0x100                                  
  000141372af6: cmovne   rcx, qword ptr [rbp - 0x38]                 
  000141372afb: add      rax, rcx                                    
  000141372afe: mov      qword ptr [rbp - 0x58], rcx                 
  000141372b02: mov      qword ptr [rbp - 0x50], rax                 
  000141372b06: lea      rcx, [rbp + 0x60]                           
  000141372b0a: mov      rax, qword ptr [r13 + 0x95ed8]              
  000141372b11: mov      rbx, qword ptr [r12 + rax + 0x18]           
  000141372b16: call     0x140134750                                 
  000141372b1b: lea      rdx, [rbx + 8]                              
  000141372b1f: add      rdx, rdi                                    
  000141372b22: lea      r8, [rbp - 0x58]                            
  000141372b26: lea      rcx, [rbp + 0x60]                           
  000141372b2a: call     0x14135b000                                   ; FUN_14135b000 (118B)
  000141372b2f: mov      edx, dword ptr [rbp + 0x60]                 
  000141372b32: lea      rcx, [rbp + 0x68]                           
  000141372b36: mov      eax, dword ptr [rbp + 0x64]                 
  000141372b39: shr      edx, 2                                      
  000141372b3c: shr      eax, 1                                      
  000141372b3e: test     al, 1                                       
  000141372b40: mov      eax, edx                                    
  000141372b42: lea      rdx, [rbp - 0x68]                           
  000141372b46: cmovne   rcx, qword ptr [rbp + 0x68]                 
  000141372b4b: add      rax, rcx                                    
  000141372b4e: mov      qword ptr [rbp - 0x68], rcx                 
  000141372b52: mov      qword ptr [rbp - 0x60], rax                 
  000141372b56: lea      rcx, [rbp + 0x380]                          
  000141372b5d: xor      r8d, r8d                                    
  000141372b60: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141372b65: mov      eax, dword ptr [rbp + 0x64]                 
  000141372b68: test     al, 2                                       
  000141372b6a: je       0x141372b7b                                 
  000141372b6c: test     al, 1                                       
  000141372b6e: je       0x141372b7b                                 
  000141372b70: mov      rcx, qword ptr [rbp + 0x68]                 
  000141372b74: xor      edx, edx                                    
  000141372b76: call     0x140133800                                   ; FUN_140133800 (39B)
  000141372b7b: mov      eax, dword ptr [rbp - 0x3c]                 
  000141372b7e: test     al, 2                                       
  000141372b80: je       0x141372b91                                 
  000141372b82: test     al, 1                                       
  000141372b84: je       0x141372b91                                 
  000141372b86: mov      rcx, qword ptr [rbp - 0x38]                 
  000141372b8a: xor      edx, edx                                    
  000141372b8c: call     0x140133800                                   ; FUN_140133800 (39B)
  000141372b91: mov      rdx, qword ptr [r13 + 0x95ed8]              
  000141372b98: inc      r15d                                        
  000141372b9b: cmp      r15d, dword ptr [r12 + rdx + 8]             
  000141372ba0: jb       0x141372be7                                 
  000141372ba2: lea      eax, [r14 - 1]                              
  000141372ba6: xor      r15d, r15d                                  
  000141372ba9: mov      r14d, eax                                   
  000141372bac: test     eax, eax                                    
  000141372bae: je       0x141372be7                                 
  000141372bb0: mov      r8d, dword ptr [r13 + 0x95ec8]              
  000141372bb7: nop      word ptr [rax + rax]                        
  000141372bc0: lea      ecx, [rsi + 1]                              
  000141372bc3: xor      eax, eax                                    
  000141372bc5: cmp      ecx, r8d                                    
  000141372bc8: cmovne   eax, ecx                                    
  000141372bcb: mov      ecx, eax                                    
  000141372bcd: mov      esi, eax                                    
  000141372bcf: shl      rax, 5                                      
  000141372bd3: cmp      dword ptr [rax + rdx + 8], r15d             
  000141372bd8: jne      0x141372be7                                 
  000141372bda: lea      eax, [r14 - 1]                              
  000141372bde: mov      esi, ecx                                    
  000141372be0: mov      r14d, eax                                   
  000141372be3: test     eax, eax                                    
  000141372be5: jne      0x141372bc0                                 
  000141372be7: lea      rbx, [rip + 0x1890c22]                        ; 0x142c03810 "Desync.History.SessionChecksums.Turn<"
  000141372bee: lea      rdi, [rip + 0x1890c40]                        ; 0x142c03835 .rdata 0x142c03835 (u32=0x20000000, f32=1.0842e-19, f64=5.7195e+188)
  000141372bf5: test     r14d, r14d                                  
  000141372bf8: jne      0x141372a00                                 
  000141372bfe: lea      rax, [rip + 0x173e6c4]                        ; 0x142ab12c9 .rdata 0x142ab12c9 (u32=0x0, f32=0, f64=1.0385e+34)
  000141372c05: mov      r8b, 1                                      
  000141372c08: lea      rdx, [rsp + 0x30]                           
  000141372c0d: mov      qword ptr [rsp + 0x30], rax                 
  000141372c12: lea      rcx, [rbp + 0x380]                          
  000141372c19: mov      qword ptr [rsp + 0x38], rax                 
  000141372c1e: call     0x140158ac0                                   ; FUN_140158ac0 (49B)
  000141372c23: mov      dl, 1                                       
  000141372c25: lea      rcx, [rbp + 0x380]                          
  000141372c2c: call     0x140159270                                   ; FUN_140159270 (59B)
  000141372c31: lea      rcx, [rbp + 0x380]                          
  000141372c38: call     0x140156c80                                   ; FUN_140156c80 (398B)
  000141372c3d: mov      rbx, qword ptr [rsp + 0xb88]                
  000141372c45: mov      al, 1                                       
  000141372c47: add      rsp, 0xb40                                  
  000141372c4e: pop      r15                                         
  000141372c50: pop      r14                                         
  000141372c52: pop      r13                                         
  000141372c54: pop      r12                                         
  000141372c56: pop      rdi                                         
  000141372c57: pop      rsi                                         
  000141372c58: pop      rbp                                         
  000141372c59: ret                                                  
