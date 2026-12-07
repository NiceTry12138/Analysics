
=== FUN_1408ed11e @ 0x1408edc00 [0x1408ed11e..0x1408ee320, total=4610B, showing=1824B] ===
  0001408edc00: jge      0x1408edc2a                                 
  0001408edc02: cmp      dword ptr [rbp - 0x7c], r15d                
  0001408edc06: cmovae   r15d, dword ptr [rbp - 0x7c]                
  0001408edc0b: mov      dword ptr [rbp - 0x7c], r15d                
  0001408edc0f: mov      eax, dword ptr [rsp + 0x70]                 
  0001408edc13: test     eax, eax                                    
  0001408edc15: je       0x1408edd97                                 
  0001408edc1b: test     r12b, r12b                                  
  0001408edc1e: je       0x1408edd97                                 
  0001408edc24: cmp      eax, 2                                      
  0001408edc27: jne      0x1408edc55                                 
  0001408edc29: mov      r15, qword ptr [rbp + 0x750]                
  0001408edc30: lea      rdx, [rbp - 0x70]                           
  0001408edc34: lea      rcx, [r15 + 0x20]                           
  0001408edc38: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  0001408edc3d: mov      r8, rax                                     
  0001408edc40: lea      rdx, [rbp + 0x48]                           
  0001408edc44: mov      rcx, rdi                                    
  0001408edc47: call     0x140577380                                   ; FUN_140577380 (388B)
  0001408edc4c: lea      r12, [r15 + 0x10]                           
  0001408edc50: jmp      0x1408eddb5                                 
  0001408edc55: mov      eax, dword ptr [rip + 0x36a1845]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001408edc5b: lea      rdx, [rdi + 0x110]                          
  0001408edc62: mov      qword ptr [rsp + 0x40], r13                 
  0001408edc67: cmp      eax, 0xf                                    
  0001408edc6a: ja       0x1408edd51                                 
  0001408edc70: lea      r8, [rip - 0x8edc77]                          ; 0x140000000 
  0001408edc77: mov      ecx, dword ptr [r8 + rax*4 + 0x8ee2e0]      
  0001408edc7f: add      rcx, r8                                     
  0001408edc82: jmp      rcx                                         
  0001408edc84: lea      rcx, [rsp + 0x40]                           
  0001408edc89: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001408edd51: mov      r15, qword ptr [rbp + 0x750]                
  0001408edd58: mov      r12, qword ptr [rsp + 0x78]                 
  0001408edd5d: mov      rax, qword ptr [r15 + 0x18]                 
  0001408edd61: mov      rcx, qword ptr [r12]                        
  0001408edd65: test     rax, rax                                    
  0001408edd68: jne      0x1408edd6f                                 
  0001408edd6a: mov      eax, r13d                                   
  0001408edd6d: jmp      0x1408edd72                                 
  0001408edd6f: mov      eax, dword ptr [rax + 0x38]                 
  0001408edd72: mov      r9d, dword ptr [rcx + 0x84]                 
  0001408edd79: lea      r8, [rsp + 0x40]                            
  0001408edd7e: add      r9d, eax                                    
  0001408edd81: lea      rdx, [rbp - 0x5c]                           
  0001408edd85: call     0x140575120                                   ; FUN_140575120 (464B)
  0001408edd8a: mov      eax, dword ptr [rbp - 0x5c]                 
  0001408edd8d: cdq                                                  
  0001408edd8e: xor      eax, edx                                    
  0001408edd90: sub      eax, edx                                    
  0001408edd92: mov      dword ptr [rbp + 0x2c], eax                 
  0001408edd95: jmp      0x1408eddba                                 
  0001408edd97: lea      r8, [rsp + 0x58]                            
  0001408edd9c: mov      rcx, rdi                                    
  0001408edd9f: lea      rdx, [rsp + 0x50]                           
  0001408edda4: call     0x140577380                                   ; FUN_140577380 (388B)
  0001408edda9: mov      r15, qword ptr [rbp + 0x750]                
  0001408eddb0: mov      r12, qword ptr [rsp + 0x78]                 
  0001408eddb5: mov      ecx, dword ptr [rax]                        
  0001408eddb7: mov      dword ptr [rbp + 0x2c], ecx                 
  0001408eddba: mov      ecx, dword ptr [rbp - 0x50]                 
  0001408eddbd: mov      edx, dword ptr [rbp - 0x48]                 
  0001408eddc0: cmp      ecx, edx                                    
  0001408eddc2: jb       0x1408ede28                                 
  0001408eddc4: lea      eax, [rcx + 1]                              
  0001408eddc7: cmp      eax, edx                                    
  0001408eddc9: jbe      0x1408ede28                                 
  0001408eddcb: sub      ecx, edx                                    
  0001408eddcd: lea      ebx, [rcx + 1]                              
  0001408eddd0: mov      ecx, dword ptr [rbp - 0x44]                 
  0001408eddd3: mov      eax, ecx                                    
  0001408eddd5: btr      eax, 0x1f                                   
  0001408eddd9: cmp      eax, ebx                                    
  0001408edddb: cmovae   ebx, eax                                    
  0001408eddde: lea      eax, [rbx + rdx]                            
  0001408edde1: test     ecx, ecx                                    
  0001408edde3: js       0x1408ede07                                 
  0001408edde5: lea      r8d, [rdx + rdx*2]                          
  0001408edde9: mov      rdx, qword ptr [rbp - 0x40]                 
  0001408edded: lea      r9d, [rax + rax*2]                          
  0001408eddf1: shl      r8d, 3                                      
  0001408eddf5: shl      r9d, 3                                      
  0001408eddf9: lea      rcx, [rip + 0x32a5f10]                        ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001408ede00: call     0x14010d4c0                                   ; FUN_14010d4c0 (104B)
  0001408ede05: jmp      0x1408ede1e                                 
  0001408ede07: mov      rcx, qword ptr [rbp - 0x40]                 
  0001408ede0b: lea      rdx, [rax + rax*2]                          
  0001408ede0f: shl      rdx, 3                                      
  0001408ede13: mov      r8d, 1                                      
  0001408ede19: call     0x140133c20                                   ; FUN_140133c20 (44B)
  0001408ede1e: add      dword ptr [rbp - 0x48], ebx                 
  0001408ede21: mov      ecx, dword ptr [rbp - 0x50]                 
  0001408ede24: mov      qword ptr [rbp - 0x40], rax                 
  0001408ede28: mov      rax, qword ptr [rbp - 0x40]                 
  0001408ede2c: inc      ecx                                         
  0001408ede2e: movups   xmm0, xmmword ptr [rbp + 0x20]              
  0001408ede32: mov      dword ptr [rbp - 0x50], ecx                 
  0001408ede35: movsd    xmm1, qword ptr [rbp + 0x30]                
  0001408ede3a: lea      rcx, [rcx + rcx*2]                          
  0001408ede3e: movups   xmmword ptr [rax + rcx*8 - 0x18], xmm0      
  0001408ede43: movsd    qword ptr [rax + rcx*8 - 8], xmm1           
  0001408ede49: jmp      0x1408ed2f2                                 
  0001408ede4e: mov      r14d, dword ptr [rbp - 0x50]                
  0001408ede52: test     r14d, r14d                                  
  0001408ede55: je       0x1408ee139                                 
  0001408ede5b: mov      rdi, qword ptr [r15 + 8]                    
  0001408ede5f: lea      rsi, [r15 + 8]                              
  0001408ede63: shl      rdi, 5                                      
  0001408ede67: mov      ebx, r14d                                   
  0001408ede6a: cmp      dword ptr [rdi + 0x120], r13d               
  0001408ede71: jbe      0x1408edfcd                                 
  0001408ede77: mov      r9b, 1                                      
  0001408ede7a: mov      byte ptr [rsp + 0x20], 1                    
  0001408ede7f: movzx    r8d, r9b                                    
  0001408ede83: lea      rcx, [rbp + 0x758]                          
  0001408ede8a: mov      edx, 1                                      
  0001408ede8f: call     0x140714790                                   ; FUN_140714790 (32B)
  0001408ede94: mov      rbx, qword ptr [rbp + 0x758]                
  0001408ede9b: xor      r8d, r8d                                    
  0001408ede9e: and      rbx, 0xfffffffffffffffe                     
  0001408edea2: mov      rdx, r12                                    
  0001408edea5: mov      rcx, rbx                                    
  0001408edea8: call     0x140612bc0                                   ; FUN_140612bc0 (127B)
  0001408edead: inc      dword ptr [rbx + 0x1f0]                     
  0001408edeb3: lea      rcx, [rbx + 0x68]                           
  0001408edeb7: mov      rdx, qword ptr [r12]                        
  0001408edebb: call     0x14054da80                                 
  0001408edec0: mov      rcx, rbx                                    
  0001408edec3: mov      byte ptr [rbx + 0x1e9], r13b                
  0001408edeca: call     0x1405f7c90                                   ; FUN_1405f7c90 (310B)
  0001408edecf: mov      rcx, qword ptr [rbp + 0x758]                
  0001408eded6: mov      rdx, rsi                                    
  0001408eded9: and      rcx, 0xfffffffffffffffe                     
  0001408ededd: call     0x1405f75c0                                   ; FUN_1405f75c0 (45B)
  0001408edee2: mov      rax, qword ptr [rsi]                        
  0001408edee5: mov      rdx, rax                                    
  0001408edee8: shl      rax, 5                                      
  0001408edeec: shr      rdx, 0x3b                                   
  0001408edef0: mov      rax, qword ptr [rax + 0x18]                 
  0001408edef4: mov      rdx, qword ptr [rax + rdx*8]                
  0001408edef8: mov      rax, qword ptr [rbp + 0x758]                
  0001408edeff: and      rax, 0xfffffffffffffffe                     
  0001408edf03: mov      rcx, qword ptr [rax + 0x10]                 
  0001408edf07: movzx    eax, byte ptr [rdx + 0xf4]                  
  0001408edf0e: lea      rdx, [r15 + 0x54]                           
  0001408edf12: mov      byte ptr [rcx + 0x38c], al                  
  0001408edf18: mov      rcx, qword ptr [rbp + 0x758]                
  0001408edf1f: and      rcx, 0xfffffffffffffffe                     
  0001408edf23: call     0x1405f6de0                                 
  0001408edf28: mov      r8d, dword ptr [r15 + 0x50]                 
  0001408edf2c: lea      rdx, [rip + 0x39b581d]                        ; 0x1442a3750 DAT_1442a3750 (.bss)
  0001408edf33: mov      rcx, qword ptr [rbp + 0x758]                
  0001408edf3a: and      rcx, 0xfffffffffffffffe                     
  0001408edf3e: lea      eax, [r8 + 1]                               
  0001408edf42: mov      dword ptr [r15 + 0x50], eax                 
  0001408edf46: call     0x1408ef850                                   ; FUN_1408ef850 (47B)
  0001408edf4b: mov      rax, qword ptr [rsi]                        
  0001408edf4e: mov      rbx, qword ptr [rbp + 0x758]                
  0001408edf55: mov      rdx, rax                                    
  0001408edf58: mov      rcx, qword ptr [r12]                        
  0001408edf5c: and      rbx, 0xfffffffffffffffe                     
  0001408edf60: shr      rdx, 0x3b                                   
  0001408edf64: shl      rax, 5                                      
  0001408edf68: mov      rax, qword ptr [rax + 0x18]                 
  0001408edf6c: mov      rdx, qword ptr [rax + rdx*8]                
  0001408edf70: add      rdx, 0x58                                   
  0001408edf74: call     0x140784010                                 
  0001408edf79: mov      rdx, rax                                    
  0001408edf7c: mov      qword ptr [rbp - 0x70], r13                 
  0001408edf80: lea      rcx, [rbp - 0x70]                           
  0001408edf84: mov      dword ptr [rbp - 0x68], r13d                
  0001408edf88: call     0x140781420                                   ; FUN_140781420 (84B)
  0001408edf8d: lea      rdx, [rbp - 0x70]                           
  0001408edf91: mov      rcx, rbx                                    
  0001408edf94: call     0x1405f7490                                 
  0001408edf99: xor      edx, edx                                    
  0001408edf9b: lea      rcx, [rbp - 0x70]                           
  0001408edf9f: call     0x140781420                                   ; FUN_140781420 (84B)
  0001408edfa4: lea      r8, [rbp - 0x50]                            
  0001408edfa8: lea      rdx, [rbp + 0x758]                          
  0001408edfaf: lea      rcx, [rdi + 0x120]                          
  0001408edfb6: call     0x1408ead10                                   ; FUN_1408ead10 (63B)
  0001408edfbb: lea      rcx, [rbp + 0x758]                          
  0001408edfc2: mov      ebx, eax                                    
  0001408edfc4: call     0x1407148b0                                 
  0001408edfc9: mov      r14d, dword ptr [rbp - 0x50]                
  0001408edfcd: cmp      ebx, 1                                      
  0001408edfd0: jbe      0x1408edff5                                 
  0001408edfd2: mov      rcx, qword ptr [rbp - 0x40]                 
  0001408edfd6: lea      r9, [rip + 0xf43]                             ; 0x1408eef20 .text+0x8eef20
  0001408edfdd: cmp      ebx, -1                                     
  0001408edfe0: mov      r8d, 0x18                                   
  0001408edfe6: cmove    ebx, r14d                                   
  0001408edfea: mov      edx, ebx                                    
  0001408edfec: call     0x140191ef0                                 
  0001408edff1: mov      r14d, dword ptr [rbp - 0x50]                
  0001408edff5: cmp      byte ptr [rbp - 0x60], r13b                 
  0001408edff9: je       0x1408ee049                                 
  0001408edffb: mov      ebx, r13d                                   
  0001408edffe: test     r14d, r14d                                  
  0001408ee001: je       0x1408ee049                                 
  0001408ee003: mov      rdi, r13                                    
  0001408ee006: nop      word ptr [rax + rax]                        
  0001408ee010: mov      rsi, qword ptr [rbp - 0x40]                 
  0001408ee014: test     byte ptr [rsi + rdi + 8], 4                 
  0001408ee019: je       0x1408ee02e                                 
  0001408ee01b: mov      rdx, qword ptr [rsi + rdi]                  
  0001408ee01f: xor      r8d, r8d                                    
  0001408ee022: mov      rcx, r15                                    
  0001408ee025: call     0x1408f0080                                   ; FUN_1408f0080 (364B)
  0001408ee02a: test     al, al                                      
  0001408ee02c: jne      0x1408ee03b                                 
  0001408ee02e: inc      ebx                                         
  0001408ee030: add      rdi, 0x18                                   
  0001408ee034: cmp      ebx, r14d                                   
  0001408ee037: jb       0x1408ee010                                 
  0001408ee039: jmp      0x1408ee045                                 
  0001408ee03b: mov      rax, qword ptr [rsi + rdi]                  
  0001408ee03f: mov      ecx, dword ptr [rax]                        
  0001408ee041: mov      dword ptr [r15 + 0x5c], ecx                 
  0001408ee045: mov      rsi, qword ptr [rbp - 0x58]                 
  0001408ee049: cmp      byte ptr [rsp + 0x31], r13b                 
  0001408ee04e: je       0x1408ee139                                 
  0001408ee054: mov      rcx, qword ptr [r12]                        
  0001408ee058: lea      rdx, [rbp - 0x10]                           
  0001408ee05c: call     0x1407234c0                                   ; FUN_1407234c0 (174B)
  0001408ee061: mov      r15, qword ptr [rbp - 0x40]                 
  0001408ee065: mov      eax, dword ptr [r15 + 8]                    
  0001408ee069: test     al, 4                                       
  0001408ee06b: jne      0x1408ee120                                 
  0001408ee071: mov      ebx, dword ptr [rbp - 0x10]                 
  0001408ee074: test     ebx, ebx                                    
  0001408ee076: je       0x1408ee120                                 
  0001408ee07c: mov      rax, qword ptr [rsi]                        
  0001408ee07f: lea      rdx, [rbp + 0x758]                          
  0001408ee086: mov      rcx, rax                                    
  0001408ee089: xor      r8d, r8d                                    
  0001408ee08c: shr      rcx, 0x3b                                   
  0001408ee090: shl      rax, 5                                      
  0001408ee094: mov      rax, qword ptr [rax + 0x18]                 
  0001408ee098: mov      rcx, qword ptr [rax + rcx*8]                
  0001408ee09c: mov      r12d, dword ptr [rcx + 0x10]                
  0001408ee0a0: mov      rcx, qword ptr [rbp + 0x750]                
  0001408ee0a7: shr      r12d, 2                                     
  0001408ee0ab: and      r12b, 1                                     
  0001408ee0af: call     0x1408f07f0                                   ; FUN_1408f07f0 (375B)
  0001408ee0b4: mov      r14d, r13d                                  
  0001408ee0b7: mov      r13d, dword ptr [rbp - 0x50]                
  0001408ee0bb: test     r13d, r13d                                  
  0001408ee0be: je       0x1408ee176                                 
  0001408ee0c4: mov      edi, dword ptr [rbp + 0x758]                
  0001408ee0ca: xor      esi, esi                                    
  0001408ee0cc: nop      dword ptr [rax]                             
  0001408ee0d0: add      r15, rsi                                    
  0001408ee0d3: test     r12b, r12b                                  
  0001408ee0d6: je       0x1408ee0df                                 
  0001408ee0d8: xor      r8d, r8d                                    
  0001408ee0db: add      ebx, edi                                    
  0001408ee0dd: jmp      0x1408ee0e2                                 
  0001408ee0df: mov      r8d, edi                                    
  0001408ee0e2: mov      rax, qword ptr [rsp + 0x78]                 
  0001408ee0e7: xor      r9d, r9d                                    
  0001408ee0ea: mov      rdx, qword ptr [r15]                        
  0001408ee0ed: sar      ebx, 0xc                                    
  0001408ee0f0: mov      dword ptr [rsp + 0x20], ebx                 
  0001408ee0f4: mov      rcx, qword ptr [rax]                        
  0001408ee0f7: call     0x140733cf0                                   ; FUN_140733cf0 (104B)
  0001408ee0fc: mov      ebx, dword ptr [rbp - 0x10]                 
  0001408ee0ff: shl      eax, 0xc                                    
  0001408ee102: test     eax, eax                                    
  0001408ee104: js       0x1408ee10a                                 
  0001408ee106: cmp      eax, ebx                                    
  0001408ee108: jle      0x1408ee11c                                 
  0001408ee10a: inc      r14d                                        
  0001408ee10d: add      rsi, 0x18                                   
  0001408ee111: cmp      r14d, r13d                                  
  0001408ee114: jae      0x1408ee176                                 
  0001408ee116: mov      r15, qword ptr [rbp - 0x40]                 
  0001408ee11a: jmp      0x1408ee0d0                                 
  0001408ee11c: mov      eax, dword ptr [r15 + 8]                    
  0001408ee120: mov      rcx, qword ptr [rbp + 0x760]                
  0001408ee127: mov      dword ptr [rcx], eax                        
  0001408ee129: mov      rcx, qword ptr [rbp + 0x768]                
  0001408ee130: mov      eax, dword ptr [r15 + 0x10]                 
  0001408ee134: mov      dword ptr [rcx], eax                        
  0001408ee136: mov      r13, qword ptr [r15]                        
  0001408ee139: lea      rcx, [rbp + 0xc0]                           
  0001408ee140: call     0x1405937f0                                   ; FUN_1405937f0 (80B)
  0001408ee145: mov      rcx, qword ptr [rbp - 0x40]                 
  0001408ee149: test     rcx, rcx                                    
  0001408ee14c: je       0x1408ee182                                 
  0001408ee14e: test     dword ptr [rbp - 0x44], 0x80000000          
  0001408ee155: jne      0x1408ee17b                                 
  0001408ee157: mov      eax, dword ptr [rbp - 0x48]                 
  0001408ee15a: mov      rdx, rcx                                    
  0001408ee15d: lea      rcx, [rip + 0x32a5bac]                        ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001408ee164: lea      r8d, [rax + rax*2]                          
  0001408ee168: shl      r8d, 3                                      
  0001408ee16c: call     0x14010d460                                 
  0001408ee171: mov      rax, r13                                    
  0001408ee174: jmp      0x1408ee189                                 
  0001408ee176: xor      r13d, r13d                                  
  0001408ee179: jmp      0x1408ee139                                 
  0001408ee17b: xor      edx, edx                                    
  0001408ee17d: call     0x140133800                                   ; FUN_140133800 (39B)
  0001408ee182: mov      rax, r13                                    
  0001408ee185: jmp      0x1408ee189                                 
  0001408ee187: xor      eax, eax                                    
  0001408ee189: add      rsp, 0x808                                  
  0001408ee190: pop      r15                                         
  0001408ee192: pop      r14                                         
  0001408ee194: pop      r13                                         
  0001408ee196: pop      r12                                         
  0001408ee198: pop      rdi                                         
  0001408ee199: pop      rsi                                         
  0001408ee19a: pop      rbx                                         
  0001408ee19b: pop      rbp                                         
  0001408ee19c: ret                                                  
  0001408ee19d: nop      dword ptr [rax]                             
  0001408ee1a0: fcmove   st(0), st(2)                                
  0001408ee1a2: mov      es, word ptr [rax]                          
  0001408ee1a4: jmp      0x1388f7073                                 
  0001408ee1a9: retf     0x8e                                        
