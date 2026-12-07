
=== FUN_1406ba0b3 @ 0x1406ba0b3 [0x1406ba0b3..0x1406bb1dc, total=4393B, showing=4393B] ===
  0001406ba0b3: mov      dword ptr [rbp - 0x60], 1                   
  0001406ba0ba: movzx    r13d, byte ptr [rbp + 0x428]                
  0001406ba0c2: mov      eax, r15d                                   
  0001406ba0c5: mov      dword ptr [rbp - 0x70], eax                 
  0001406ba0c8: nop      dword ptr [rax + rax]                       
  0001406ba0d0: lea      ebx, [rax*2 + 1]                            
  0001406ba0d7: mov      eax, r15d                                   
  0001406ba0da: imul     ebx, r12d                                   
  0001406ba0de: mov      dword ptr [rsp + 0x6c], eax                 
  0001406ba0e2: mov      dword ptr [rsp + 0x30], eax                 
  0001406ba0e6: test     r10d, r10d                                  
  0001406ba0e9: js       0x1406ba1a8                                 
  0001406ba0ef: test     r9, r9                                      
  0001406ba0f2: je       0x1406ba1a8                                 
  0001406ba0f8: mov      eax, edi                                    
  0001406ba0fa: shl      rax, 4                                      
  0001406ba0fe: cmp      rax, 0x100                                  
  0001406ba104: ja       0x1406ba1a8                                 
  0001406ba10a: shl      edi, 4                                      
  0001406ba10d: cmp      edi, 0x100                                  
  0001406ba113: ja       0x1406ba177                                 
  0001406ba115: mov      eax, 1                                      
  0001406ba11a: xchg     dword ptr [rip + 0x34d9bf0], eax              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba120: cmp      eax, 1                                      
  0001406ba123: jne      0x1406ba140                                 
  0001406ba125: mov      eax, dword ptr [rip + 0x34d9be5]              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba12b: nop                                                  
  0001406ba12c: test     eax, eax                                    
  0001406ba12e: jne      0x1406ba125                                 
  0001406ba130: mov      eax, 1                                      
  0001406ba135: xchg     dword ptr [rip + 0x34d9bd5], eax              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba13b: cmp      eax, 1                                      
  0001406ba13e: je       0x1406ba125                                 
  0001406ba140: mov      eax, dword ptr [rip + 0x34d9bde]              ; 0x143b93d24 DAT_143b93d24 (.data, init=0x42ab49f400000064)
  0001406ba146: cmp      dword ptr [rip + 0x34d9bd4], eax              ; 0x143b93d20 DAT_143b93d20 (.data, init=0x6400000000)
  0001406ba14c: jae      0x1406ba16f                                 
  0001406ba14e: mov      rax, qword ptr [rip + 0x34d9bc3]              ; 0x143b93d18 DAT_143b93d18 (.data, init=0x0)
  0001406ba155: mov      qword ptr [r9], rax                         
  0001406ba158: inc      dword ptr [rip + 0x34d9bc2]                   ; 0x143b93d20 DAT_143b93d20 (.data, init=0x6400000000)
  0001406ba15e: mov      qword ptr [rip + 0x34d9bb3], r9               ; 0x143b93d18 DAT_143b93d18 (.data, init=0x0)
  0001406ba165: nop                                                  
  0001406ba166: mov      dword ptr [rip + 0x34d9ba3], r15d             ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba16d: jmp      0x1406ba181                                 
  0001406ba16f: nop                                                  
  0001406ba170: mov      dword ptr [rip + 0x34d9b99], r15d             ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba177: xor      edx, edx                                    
  0001406ba179: mov      rcx, r9                                     
  0001406ba17c: call     0x140133800                                   ; FUN_140133800 (39B)
  0001406ba181: mov      rax, r15                                    
  0001406ba184: mov      qword ptr [rsp + 0x58], rax                 
  0001406ba189: mov      qword ptr [rsp + 0x40], rax                 
  0001406ba18e: mov      dword ptr [rsp + 0x68], eax                 
  0001406ba192: mov      dword ptr [rsp + 0x38], eax                 
  0001406ba196: mov      eax, dword ptr [rsp + 0x3c]                 
  0001406ba19a: mov      dword ptr [rbp + 0x438], eax                
  0001406ba1a0: mov      eax, dword ptr [rsp + 0x30]                 
  0001406ba1a4: mov      dword ptr [rsp + 0x6c], eax                 
  0001406ba1a8: cmp      dword ptr [rsi + 0x30c], 0                  
  0001406ba1af: jbe      0x1406ba80d                                 
  0001406ba1b5: lea      rax, [rbp + 0xd0]                           
  0001406ba1bc: mov      ecx, 0x60                                   
  0001406ba1c1: mov      qword ptr [rax], 0                          
  0001406ba1c8: lea      rax, [rax + 8]                              
  0001406ba1cc: sub      rcx, 1                                      
  0001406ba1d0: jne      0x1406ba1c1                                 
  0001406ba1d2: mov      edx, dword ptr [rsi + 8]                    
  0001406ba1d5: test     edx, edx                                    
  0001406ba1d7: je       0x1406ba21e                                 
  0001406ba1d9: lea      r8, [rbp + 0xd0]                            
  0001406ba1e0: sub      r8, rsi                                     
  0001406ba1e3: lea      rcx, [rsi + 0xc]                            
  0001406ba1e7: nop      word ptr [rax + rax]                        
  0001406ba1f0: mov      eax, dword ptr [rcx]                        
  0001406ba1f2: lea      rcx, [rcx + 8]                              
  0001406ba1f6: sub      eax, dword ptr [rsp + 0x60]                 
  0001406ba1fa: add      eax, dword ptr [rsp + 0x48]                 
  0001406ba1fe: mov      dword ptr [rbp - 0x38], eax                 
  0001406ba201: mov      eax, dword ptr [rcx - 4]                    
  0001406ba204: sub      eax, dword ptr [rsp + 0x64]                 
  0001406ba208: add      eax, dword ptr [rsp + 0x4c]                 
  0001406ba20c: mov      dword ptr [rbp - 0x34], eax                 
  0001406ba20f: mov      rax, qword ptr [rbp - 0x38]                 
  0001406ba213: mov      qword ptr [r8 + rcx - 0x14], rax            
  0001406ba218: sub      rdx, 1                                      
  0001406ba21c: jne      0x1406ba1f0                                 
  0001406ba21e: movsxd   r12, ebx                                    
  0001406ba221: mov      r13d, r15d                                  
  0001406ba224: mov      eax, r13d                                   
  0001406ba227: lea      rbx, [rbp + 0xd0]                           
  0001406ba22e: lea      rdi, [rbp + 0xd0]                           
  0001406ba235: lea      rcx, [rax + rax*2]                          
  0001406ba239: movsxd   rax, dword ptr [rsi + rcx*4 + 0x314]        
  0001406ba241: lea      rbx, [rbx + rax*8]                          
  0001406ba245: movsxd   rax, dword ptr [rsi + rcx*4 + 0x310]        
  0001406ba24d: lea      rcx, [rbp - 0x78]                           
  0001406ba251: lea      rdi, [rdi + rax*8]                          
  0001406ba255: mov      eax, dword ptr [rdi]                        
  0001406ba257: sub      eax, dword ptr [rbx]                        
  0001406ba259: mov      dword ptr [rbp - 0x78], eax                 
  0001406ba25c: mov      eax, dword ptr [rdi + 4]                    
  0001406ba25f: sub      eax, dword ptr [rbx + 4]                    
  0001406ba262: mov      dword ptr [rbp - 0x74], eax                 
  0001406ba265: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  0001406ba26a: mov      ecx, dword ptr [rbx + 4]                    
  0001406ba26d: movsxd   r9, dword ptr [rbp - 0x78]                  
  0001406ba271: movsxd   r8, dword ptr [rbp - 0x74]                  
  0001406ba275: mov      r10d, dword ptr [rsp + 0x30]                
  0001406ba27a: imul     r9, r12                                     
  0001406ba27e: imul     r8, r12                                     
  0001406ba282: sar      r9, 0xc                                     
  0001406ba286: inc      r10d                                        
  0001406ba289: movsxd   rax, r9d                                    
  0001406ba28c: imul     rdx, rax, 0x6a0                             
  0001406ba293: sar      r8, 0xc                                     
  0001406ba297: sar      rdx, 0xc                                    
  0001406ba29b: movsxd   rax, r8d                                    
  0001406ba29e: imul     r11, rax, 0x6a0                             
  0001406ba2a5: mov      eax, dword ptr [rbx]                        
  0001406ba2a7: mov      ebx, dword ptr [rdi]                        
  0001406ba2a9: sub      eax, edx                                    
  0001406ba2ab: sar      r11, 0xc                                    
  0001406ba2af: add      eax, r8d                                    
  0001406ba2b2: sub      ecx, r11d                                   
  0001406ba2b5: mov      dword ptr [rbp - 0x74], r11d                
  0001406ba2b9: sub      r11d, r9d                                   
  0001406ba2bc: mov      dword ptr [rbp - 0x78], edx                 
  0001406ba2bf: add      r11d, dword ptr [rdi + 4]                   
  0001406ba2c3: sub      ecx, r9d                                    
  0001406ba2c6: mov      r9d, dword ptr [rsp + 0x3c]                 
  0001406ba2cb: add      ebx, edx                                    
  0001406ba2cd: add      ebx, r8d                                    
  0001406ba2d0: mov      dword ptr [rbp - 0x30], eax                 
  0001406ba2d3: mov      r8d, dword ptr [rsp + 0x38]                 
  0001406ba2d8: mov      dword ptr [rbp - 0x2c], ecx                 
  0001406ba2db: mov      dword ptr [rbp - 0x28], ebx                 
  0001406ba2de: mov      qword ptr [rsp + 0x58], r11                 
  0001406ba2e3: mov      dword ptr [rbp - 0x24], r11d                
  0001406ba2e7: cmp      r10d, r8d                                   
  0001406ba2ea: jbe      0x1406ba2f9                                 
  0001406ba2ec: test     r9d, 0x7fffffff                             
  0001406ba2f3: jbe      0x1406ba7e4                                 
  0001406ba2f9: mov      rdi, qword ptr [rbp - 0x30]                 
  0001406ba2fd: mov      rcx, rdi                                    
  0001406ba300: mov      dword ptr [rbp + 0x40], eax                 
  0001406ba303: shr      rcx, 0x20                                   
  0001406ba307: movsxd   rdx, ecx                                    
  0001406ba30a: mov      dword ptr [rbp + 0x44], ecx                 
  0001406ba30d: imul     rdx, rdx                                    
  0001406ba311: movsxd   rcx, eax                                    
  0001406ba314: imul     rcx, rcx                                    
  0001406ba318: add      rdx, rcx                                    
  0001406ba31b: mov      qword ptr [rbp + 0x48], rdx                 
  0001406ba31f: cmp      dword ptr [rsp + 0x30], r8d                 
  0001406ba324: jae      0x1406ba330                                 
  0001406ba326: mov      dword ptr [rsp + 0x30], r10d                
  0001406ba32b: jmp      0x1406ba54d                                 
  0001406ba330: cmp      r10d, r8d                                   
  0001406ba333: jbe      0x1406ba549                                 
  0001406ba339: mov      r15d, dword ptr [rsp + 0x30]                
  0001406ba33e: mov      eax, r9d                                    
  0001406ba341: mov      rsi, qword ptr [rsp + 0x40]                 
  0001406ba346: sub      r15d, r8d                                   
  0001406ba349: btr      eax, 0x1f                                   
  0001406ba34d: inc      r15d                                        
  0001406ba350: cmp      eax, r15d                                   
  0001406ba353: cmovae   r15d, eax                                   
  0001406ba357: mov      dword ptr [rbp + 0x438], r15d               
  0001406ba35e: lea      eax, [r15 + r8]                             
  0001406ba362: test     r9d, r9d                                    
  0001406ba365: js       0x1406ba51a                                 
  0001406ba36b: mov      r14d, r8d                                   
  0001406ba36e: shl      eax, 4                                      
  0001406ba371: shl      r14d, 4                                     
  0001406ba375: test     rsi, rsi                                    
  0001406ba378: jne      0x1406ba413                                 
  0001406ba37e: cmp      eax, 0x100                                  
  0001406ba383: jbe      0x1406ba394                                 
  0001406ba385: mov      ecx, eax                                    
  0001406ba387: lea      edx, [rsi + 1]                              
  0001406ba38a: call     0x1401337b0                                 
  0001406ba38f: jmp      0x1406ba506                                 
  0001406ba394: mov      eax, 1                                      
  0001406ba399: xchg     dword ptr [rip + 0x34d9971], eax              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba39f: cmp      eax, 1                                      
  0001406ba3a2: jne      0x1406ba3bf                                 
  0001406ba3a4: mov      eax, dword ptr [rip + 0x34d9966]              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba3aa: nop                                                  
  0001406ba3ab: test     eax, eax                                    
  0001406ba3ad: jne      0x1406ba3a4                                 
  0001406ba3af: mov      eax, 1                                      
  0001406ba3b4: xchg     dword ptr [rip + 0x34d9956], eax              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba3ba: cmp      eax, 1                                      
  0001406ba3bd: je       0x1406ba3a4                                 
  0001406ba3bf: mov      rsi, qword ptr [rip + 0x34d9952]              ; 0x143b93d18 DAT_143b93d18 (.data, init=0x0)
  0001406ba3c6: test     rsi, rsi                                    
  0001406ba3c9: jne      0x1406ba3e4                                 
  0001406ba3cb: nop                                                  
  0001406ba3cc: lea      edx, [rsi + 1]                              
  0001406ba3cf: mov      ecx, 0x100                                  
  0001406ba3d4: mov      dword ptr [rip + 0x34d9936], esi              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba3da: call     0x1401337b0                                 
  0001406ba3df: jmp      0x1406ba506                                 
  0001406ba3e4: mov      rax, qword ptr [rsi]                        
  0001406ba3e7: dec      dword ptr [rip + 0x34d9933]                   ; 0x143b93d20 DAT_143b93d20 (.data, init=0x6400000000)
  0001406ba3ed: mov      r14d, dword ptr [rsp + 0x54]                
  0001406ba3f2: mov      qword ptr [rip + 0x34d991f], rax              ; 0x143b93d18 DAT_143b93d18 (.data, init=0x0)
  0001406ba3f9: nop                                                  
  0001406ba3fa: mov      r8d, dword ptr [rsp + 0x38]                 
  0001406ba3ff: mov      dword ptr [rip + 0x34d9907], 0                ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba409: mov      qword ptr [rsp + 0x40], rsi                 
  0001406ba40e: jmp      0x1406ba538                                 
  0001406ba413: cmp      r14d, 0x100                                 
  0001406ba41a: ja       0x1406ba4f6                                 
  0001406ba420: cmp      eax, 0x100                                  
  0001406ba425: jbe      0x1406ba50e                                 
  0001406ba42b: mov      ecx, eax                                    
  0001406ba42d: mov      edx, 1                                      
  0001406ba432: call     0x1401337b0                                 
  0001406ba437: mov      r8d, r14d                                   
  0001406ba43a: mov      rdx, rsi                                    
  0001406ba43d: mov      rcx, rax                                    
  0001406ba440: mov      r15, rax                                    
  0001406ba443: call     0x14012fb50                                 
  0001406ba448: mov      ecx, 1                                      
  0001406ba44d: xchg     dword ptr [rip + 0x34d98bd], ecx              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba453: cmp      ecx, 1                                      
  0001406ba456: jne      0x1406ba47b                                 
  0001406ba458: nop      dword ptr [rax + rax]                       
  0001406ba460: mov      eax, dword ptr [rip + 0x34d98aa]              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba466: nop                                                  
  0001406ba467: test     eax, eax                                    
  0001406ba469: jne      0x1406ba460                                 
  0001406ba46b: mov      eax, 1                                      
  0001406ba470: xchg     dword ptr [rip + 0x34d989a], eax              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba476: cmp      eax, 1                                      
  0001406ba479: je       0x1406ba460                                 
  0001406ba47b: mov      eax, dword ptr [rip + 0x34d98a3]              ; 0x143b93d24 DAT_143b93d24 (.data, init=0x42ab49f400000064)
  0001406ba481: cmp      dword ptr [rip + 0x34d9899], eax              ; 0x143b93d20 DAT_143b93d20 (.data, init=0x6400000000)
  0001406ba487: jae      0x1406ba4c6                                 
  0001406ba489: mov      rax, qword ptr [rip + 0x34d9888]              ; 0x143b93d18 DAT_143b93d18 (.data, init=0x0)
  0001406ba490: mov      r14d, dword ptr [rsp + 0x54]                
  0001406ba495: mov      qword ptr [rsi], rax                        
  0001406ba498: inc      dword ptr [rip + 0x34d9882]                   ; 0x143b93d20 DAT_143b93d20 (.data, init=0x6400000000)
  0001406ba49e: mov      qword ptr [rip + 0x34d9873], rsi              ; 0x143b93d18 DAT_143b93d18 (.data, init=0x0)
  0001406ba4a5: nop                                                  
  0001406ba4a6: mov      r8d, dword ptr [rsp + 0x38]                 
  0001406ba4ab: mov      rsi, r15                                    
  0001406ba4ae: mov      r15d, dword ptr [rbp + 0x438]               
  0001406ba4b5: mov      qword ptr [rsp + 0x40], rsi                 
  0001406ba4ba: mov      dword ptr [rip + 0x34d984c], 0                ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba4c4: jmp      0x1406ba538                                 
  0001406ba4c6: nop                                                  
  0001406ba4c7: xor      edx, edx                                    
  0001406ba4c9: mov      rcx, rsi                                    
  0001406ba4cc: mov      dword ptr [rip + 0x34d983a], 0                ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba4d6: call     0x140133800                                   ; FUN_140133800 (39B)
  0001406ba4db: mov      r8d, dword ptr [rsp + 0x38]                 
  0001406ba4e0: mov      rsi, r15                                    
  0001406ba4e3: mov      r15d, dword ptr [rbp + 0x438]               
  0001406ba4ea: mov      r14d, dword ptr [rsp + 0x54]                
  0001406ba4ef: mov      qword ptr [rsp + 0x40], rsi                 
  0001406ba4f4: jmp      0x1406ba538                                 
  0001406ba4f6: mov      edx, eax                                    
  0001406ba4f8: mov      r8d, 1                                      
  0001406ba4fe: mov      rcx, rsi                                    
  0001406ba501: call     0x140133c20                                   ; FUN_140133c20 (44B)
  0001406ba506: mov      r8d, dword ptr [rsp + 0x38]                 
  0001406ba50b: mov      rsi, rax                                    
  0001406ba50e: mov      r14d, dword ptr [rsp + 0x54]                
  0001406ba513: mov      qword ptr [rsp + 0x40], rsi                 
  0001406ba518: jmp      0x1406ba538                                 
  0001406ba51a: mov      edx, eax                                    
  0001406ba51c: mov      r8d, 1                                      
  0001406ba522: shl      rdx, 4                                      
  0001406ba526: mov      rcx, rsi                                    
  0001406ba529: call     0x140133c20                                   ; FUN_140133c20 (44B)
  0001406ba52e: mov      r8d, dword ptr [rsp + 0x38]                 
  0001406ba533: mov      qword ptr [rsp + 0x40], rax                 
  0001406ba538: mov      r11, qword ptr [rsp + 0x58]                 
  0001406ba53d: add      r8d, r15d                                   
  0001406ba540: mov      rsi, qword ptr [rbp - 0x48]                 
  0001406ba544: mov      dword ptr [rsp + 0x38], r8d                 
  0001406ba549: inc      dword ptr [rsp + 0x30]                      
  0001406ba54d: mov      ecx, dword ptr [rsp + 0x30]                 
  0001406ba551: mov      rax, qword ptr [rsp + 0x40]                 
  0001406ba556: add      rcx, rcx                                    
  0001406ba559: movups   xmm0, xmmword ptr [rbp + 0x40]              
  0001406ba55d: movups   xmmword ptr [rax + rcx*8 - 0x10], xmm0      
  0001406ba562: mov      r8d, dword ptr [rsp + 0x30]                 
  0001406ba567: mov      edx, dword ptr [rsp + 0x38]                 
  0001406ba56b: inc      r8d                                         
  0001406ba56e: mov      r9d, dword ptr [rsp + 0x3c]                 
  0001406ba573: cmp      r8d, edx                                    
  0001406ba576: jbe      0x1406ba585                                 
  0001406ba578: test     r9d, 0x7fffffff                             
  0001406ba57f: jbe      0x1406ba7e4                                 
  0001406ba585: movsxd   rax, ebx                                    
  0001406ba588: imul     rax, rax                                    
  0001406ba58c: movsxd   rcx, r11d                                   
  0001406ba58f: imul     rcx, rcx                                    
  0001406ba593: mov      dword ptr [rbp + 0x50], ebx                 
  0001406ba596: add      rcx, rax                                    
  0001406ba599: mov      dword ptr [rbp + 0x54], r11d                
  0001406ba59d: mov      qword ptr [rbp + 0x58], rcx                 
  0001406ba5a1: cmp      dword ptr [rsp + 0x30], edx                 
  0001406ba5a5: jae      0x1406ba5b1                                 
  0001406ba5a7: mov      dword ptr [rsp + 0x30], r8d                 
  0001406ba5ac: jmp      0x1406ba7b7                                 
  0001406ba5b1: cmp      r8d, edx                                    
  0001406ba5b4: jbe      0x1406ba7ae                                 
  0001406ba5ba: mov      r15d, dword ptr [rsp + 0x30]                
  0001406ba5bf: mov      eax, r9d                                    
  0001406ba5c2: mov      rbx, qword ptr [rsp + 0x40]                 
  0001406ba5c7: sub      r15d, edx                                   
  0001406ba5ca: btr      eax, 0x1f                                   
  0001406ba5ce: inc      r15d                                        
  0001406ba5d1: cmp      eax, r15d                                   
  0001406ba5d4: cmovae   r15d, eax                                   
  0001406ba5d8: lea      eax, [r15 + rdx]                            
  0001406ba5dc: test     r9d, r9d                                    
  0001406ba5df: js       0x1406ba78a                                 
  0001406ba5e5: mov      esi, edx                                    
  0001406ba5e7: shl      eax, 4                                      
  0001406ba5ea: shl      esi, 4                                      
  0001406ba5ed: test     rbx, rbx                                    
  0001406ba5f0: jne      0x1406ba6a5                                 
  0001406ba5f6: cmp      eax, 0x100                                  
  0001406ba5fb: jbe      0x1406ba618                                 
  0001406ba5fd: mov      ecx, eax                                    
  0001406ba5ff: lea      edx, [rbx + 1]                              
  0001406ba602: call     0x1401337b0                                 
  0001406ba607: mov      edx, dword ptr [rsp + 0x38]                 
  0001406ba60b: mov      rbx, rax                                    
  0001406ba60e: mov      qword ptr [rsp + 0x40], rax                 
  0001406ba613: jmp      0x1406ba7a7                                 
  0001406ba618: mov      eax, 1                                      
  0001406ba61d: xchg     dword ptr [rip + 0x34d96ed], eax              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba623: cmp      eax, 1                                      
  0001406ba626: jne      0x1406ba64b                                 
  0001406ba628: nop      dword ptr [rax + rax]                       
  0001406ba630: mov      eax, dword ptr [rip + 0x34d96da]              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba636: nop                                                  
  0001406ba637: test     eax, eax                                    
  0001406ba639: jne      0x1406ba630                                 
  0001406ba63b: mov      eax, 1                                      
  0001406ba640: xchg     dword ptr [rip + 0x34d96ca], eax              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba646: cmp      eax, 1                                      
  0001406ba649: je       0x1406ba630                                 
  0001406ba64b: mov      rbx, qword ptr [rip + 0x34d96c6]              ; 0x143b93d18 DAT_143b93d18 (.data, init=0x0)
  0001406ba652: test     rbx, rbx                                    
  0001406ba655: jne      0x1406ba67c                                 
  0001406ba657: nop                                                  
  0001406ba658: lea      edx, [rbx + 1]                              
  0001406ba65b: mov      ecx, 0x100                                  
  0001406ba660: mov      dword ptr [rip + 0x34d96aa], ebx              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba666: call     0x1401337b0                                 
  0001406ba66b: mov      edx, dword ptr [rsp + 0x38]                 
  0001406ba66f: mov      rbx, rax                                    
  0001406ba672: mov      qword ptr [rsp + 0x40], rax                 
  0001406ba677: jmp      0x1406ba7a7                                 
  0001406ba67c: mov      rax, qword ptr [rbx]                        
  0001406ba67f: dec      dword ptr [rip + 0x34d969b]                   ; 0x143b93d20 DAT_143b93d20 (.data, init=0x6400000000)
  0001406ba685: mov      qword ptr [rip + 0x34d968c], rax              ; 0x143b93d18 DAT_143b93d18 (.data, init=0x0)
  0001406ba68c: nop                                                  
  0001406ba68d: mov      edx, dword ptr [rsp + 0x38]                 
  0001406ba691: mov      dword ptr [rip + 0x34d9675], 0                ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba69b: mov      qword ptr [rsp + 0x40], rbx                 
  0001406ba6a0: jmp      0x1406ba7a7                                 
  0001406ba6a5: cmp      esi, 0x100                                  
  0001406ba6ab: ja       0x1406ba76c                                 
  0001406ba6b1: cmp      eax, 0x100                                  
  0001406ba6b6: jbe      0x1406ba783                                 
  0001406ba6bc: mov      ecx, eax                                    
  0001406ba6be: mov      edx, 1                                      
  0001406ba6c3: call     0x1401337b0                                 
  0001406ba6c8: mov      r8d, esi                                    
  0001406ba6cb: mov      rdx, rbx                                    
  0001406ba6ce: mov      rcx, rax                                    
  0001406ba6d1: mov      r14, rax                                    
  0001406ba6d4: call     0x14012fb50                                 
  0001406ba6d9: mov      ecx, 1                                      
  0001406ba6de: xchg     dword ptr [rip + 0x34d962c], ecx              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba6e4: cmp      ecx, 1                                      
  0001406ba6e7: jne      0x1406ba70b                                 
  0001406ba6e9: nop      dword ptr [rax]                             
  0001406ba6f0: mov      eax, dword ptr [rip + 0x34d961a]              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba6f6: nop                                                  
  0001406ba6f7: test     eax, eax                                    
  0001406ba6f9: jne      0x1406ba6f0                                 
  0001406ba6fb: mov      eax, 1                                      
  0001406ba700: xchg     dword ptr [rip + 0x34d960a], eax              ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba706: cmp      eax, 1                                      
  0001406ba709: je       0x1406ba6f0                                 
  0001406ba70b: mov      eax, dword ptr [rip + 0x34d9613]              ; 0x143b93d24 DAT_143b93d24 (.data, init=0x42ab49f400000064)
  0001406ba711: cmp      dword ptr [rip + 0x34d9609], eax              ; 0x143b93d20 DAT_143b93d20 (.data, init=0x6400000000)
  0001406ba717: jae      0x1406ba749                                 
  0001406ba719: mov      rax, qword ptr [rip + 0x34d95f8]              ; 0x143b93d18 DAT_143b93d18 (.data, init=0x0)
  0001406ba720: mov      qword ptr [rbx], rax                        
  0001406ba723: inc      dword ptr [rip + 0x34d95f7]                   ; 0x143b93d20 DAT_143b93d20 (.data, init=0x6400000000)
  0001406ba729: mov      qword ptr [rip + 0x34d95e8], rbx              ; 0x143b93d18 DAT_143b93d18 (.data, init=0x0)
  0001406ba730: nop                                                  
  0001406ba731: mov      edx, dword ptr [rsp + 0x38]                 
  0001406ba735: mov      rbx, r14                                    
  0001406ba738: mov      qword ptr [rsp + 0x40], rbx                 
  0001406ba73d: mov      dword ptr [rip + 0x34d95c9], 0                ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba747: jmp      0x1406ba7a7                                 
  0001406ba749: nop                                                  
  0001406ba74a: xor      edx, edx                                    
  0001406ba74c: mov      rcx, rbx                                    
  0001406ba74f: mov      dword ptr [rip + 0x34d95b7], 0                ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba759: call     0x140133800                                   ; FUN_140133800 (39B)
  0001406ba75e: mov      edx, dword ptr [rsp + 0x38]                 
  0001406ba762: mov      rbx, r14                                    
  0001406ba765: mov      qword ptr [rsp + 0x40], rbx                 
  0001406ba76a: jmp      0x1406ba7a7                                 
  0001406ba76c: mov      edx, eax                                    
  0001406ba76e: mov      r8d, 1                                      
  0001406ba774: mov      rcx, rbx                                    
  0001406ba777: call     0x140133c20                                   ; FUN_140133c20 (44B)
  0001406ba77c: mov      edx, dword ptr [rsp + 0x38]                 
  0001406ba780: mov      rbx, rax                                    
  0001406ba783: mov      qword ptr [rsp + 0x40], rbx                 
  0001406ba788: jmp      0x1406ba7a7                                 
  0001406ba78a: mov      edx, eax                                    
  0001406ba78c: mov      r8d, 1                                      
  0001406ba792: shl      rdx, 4                                      
  0001406ba796: mov      rcx, rbx                                    
  0001406ba799: call     0x140133c20                                   ; FUN_140133c20 (44B)
  0001406ba79e: mov      edx, dword ptr [rsp + 0x38]                 
  0001406ba7a2: mov      qword ptr [rsp + 0x40], rax                 
  0001406ba7a7: add      edx, r15d                                   
  0001406ba7aa: mov      dword ptr [rsp + 0x38], edx                 
  0001406ba7ae: inc      dword ptr [rsp + 0x30]                      
  0001406ba7b2: mov      r14d, dword ptr [rsp + 0x54]                
  0001406ba7b7: mov      ecx, dword ptr [rsp + 0x30]                 
  0001406ba7bb: mov      r9d, r14d                                   
  0001406ba7be: mov      rax, qword ptr [rsp + 0x40]                 
  0001406ba7c3: add      rcx, rcx                                    
  0001406ba7c6: movups   xmm0, xmmword ptr [rbp + 0x50]              
  0001406ba7ca: mov      r8, qword ptr [rbp - 0x28]                  
  0001406ba7ce: mov      rdx, rdi                                    
  0001406ba7d1: movups   xmmword ptr [rax + rcx*8 - 0x10], xmm0      
  0001406ba7d6: lea      rcx, [rsp + 0x30]                           
  0001406ba7db: call     0x1406b2e80                                   ; FUN_1406b2e80 (234B)
  0001406ba7e0: mov      rsi, qword ptr [rbp - 0x48]                 
  0001406ba7e4: inc      r13d                                        
  0001406ba7e7: cmp      r13d, dword ptr [rsi + 0x30c]               
  0001406ba7ee: jb       0x1406ba224                                 
  0001406ba7f4: mov      rax, qword ptr [rbp - 0x60]                 
  0001406ba7f8: mov      r12d, dword ptr [rbp - 0x58]                
  0001406ba7fc: movzx    r13d, byte ptr [rbp + 0x428]                
  0001406ba804: mov      qword ptr [rbp - 0x60], rax                 
  0001406ba808: jmp      0x1406bac4a                                 
  0001406ba80d: mov      ecx, dword ptr [rsi + 8]                    
  0001406ba810: mov      edx, r15d                                   
  0001406ba813: mov      dword ptr [rsp + 0x70], edx                 
  0001406ba817: mov      eax, r15d                                   
  0001406ba81a: mov      dword ptr [rsp + 0x74], r15d                
  0001406ba81f: mov      edi, r15d                                   
  0001406ba822: mov      dword ptr [rsp + 0x78], r15d                
  0001406ba827: mov      r8d, r15d                                   
  0001406ba82a: mov      dword ptr [rsp + 0x7c], eax                 
  0001406ba82e: test     ecx, ecx                                    
  0001406ba830: je       0x1406ba8cd                                 
  0001406ba836: mov      rax, qword ptr [rsp + 0x70]                 
  0001406ba83b: lea      rdi, [rsi + 0xc]                            
  0001406ba83f: mov      esi, ecx                                    
  0001406ba841: mov      rcx, qword ptr [rsp + 0x78]                 
  0001406ba846: nop      word ptr [rax + rax]                        
  0001406ba850: cmp      edx, dword ptr [rdi]                        
  0001406ba852: lea      r11, [rdi + 4]                              
  0001406ba856: lea      r9, [rsp + 0x70]                            
  0001406ba85b: cmovge   r9, rdi                                     
  0001406ba85f: shr      rax, 0x20                                   
  0001406ba863: cmp      eax, dword ptr [r11]                        
  0001406ba866: mov      edx, dword ptr [r9]                         
  0001406ba869: mov      dword ptr [rbp - 0x20], edx                 
  0001406ba86c: lea      rdx, [rsp + 0x74]                           
  0001406ba871: cmovge   rdx, r11                                    
  0001406ba875: cmp      r8d, dword ptr [rdi]                        
  0001406ba878: mov      eax, dword ptr [rdx]                        
  0001406ba87a: lea      rdx, [rsp + 0x78]                           
  0001406ba87f: cmovl    rdx, rdi                                    
  0001406ba883: mov      dword ptr [rbp - 0x1c], eax                 
  0001406ba886: mov      rax, qword ptr [rbp - 0x20]                 
  0001406ba88a: shr      rcx, 0x20                                   
  0001406ba88e: cmp      ecx, dword ptr [r11]                        
  0001406ba891: mov      edx, dword ptr [rdx]                        
  0001406ba893: mov      dword ptr [rbp - 0x18], edx                 
  0001406ba896: lea      rdx, [rsp + 0x7c]                           
  0001406ba89b: cmovl    rdx, r11                                    
  0001406ba89f: mov      qword ptr [rsp + 0x70], rax                 
  0001406ba8a4: add      rdi, 8                                      
  0001406ba8a8: mov      ecx, dword ptr [rdx]                        
  0001406ba8aa: mov      edx, dword ptr [rsp + 0x70]                 
  0001406ba8ae: mov      dword ptr [rbp - 0x14], ecx                 
  0001406ba8b1: mov      rcx, qword ptr [rbp - 0x18]                 
  0001406ba8b5: mov      qword ptr [rsp + 0x78], rcx                 
  0001406ba8ba: mov      r8d, dword ptr [rsp + 0x78]                 
  0001406ba8bf: sub      rsi, 1                                      
  0001406ba8c3: jne      0x1406ba850                                 
  0001406ba8c5: mov      edi, dword ptr [rsp + 0x74]                 
  0001406ba8c9: mov      eax, dword ptr [rsp + 0x7c]                 
  0001406ba8cd: mov      r9d, dword ptr [rsp + 0x48]                 
  0001406ba8d2: sub      r9d, dword ptr [rsp + 0x60]                 
  0001406ba8d7: mov      r10d, dword ptr [rsp + 0x4c]                
  0001406ba8dc: mov      r15d, r9d                                   
  0001406ba8df: sub      r10d, dword ptr [rsp + 0x64]                
  0001406ba8e4: sub      r15d, ebx                                   
  0001406ba8e7: add      r15d, edx                                   
  0001406ba8ea: mov      ecx, r10d                                   
  0001406ba8ed: mov      edx, dword ptr [rsp + 0x6c]                 
  0001406ba8f1: lea      esi, [r9 + r8]                              
  0001406ba8f5: sub      ecx, ebx                                    
  0001406ba8f7: mov      dword ptr [rsp + 0x70], r15d                
  0001406ba8fc: add      edi, ecx                                    
  0001406ba8fe: mov      dword ptr [rbp + 0x60], r15d                
  0001406ba902: lea      r14d, [r10 + rax]                           
  0001406ba906: movsxd   rcx, r15d                                   
  0001406ba909: imul     rcx, rcx                                    
  0001406ba90d: add      esi, ebx                                    
  0001406ba90f: movsxd   rax, edi                                    
  0001406ba912: imul     rax, rax                                    
  0001406ba916: add      r14d, ebx                                   
  0001406ba919: mov      qword ptr [rbp - 0x50], rcx                 
  0001406ba91d: add      rax, rcx                                    
  0001406ba920: mov      dword ptr [rsp + 0x74], edi                 
  0001406ba924: mov      ecx, dword ptr [rsp + 0x68]                 
  0001406ba928: mov      dword ptr [rsp + 0x78], esi                 
  0001406ba92c: mov      dword ptr [rsp + 0x7c], r14d                
  0001406ba931: mov      dword ptr [rbp + 0x64], edi                 
  0001406ba934: mov      qword ptr [rbp + 0x68], rax                 
  0001406ba938: cmp      edx, ecx                                    
  0001406ba93a: jb       0x1406ba9a7                                 
  0001406ba93c: lea      eax, [rdx + 1]                              
  0001406ba93f: cmp      eax, ecx                                    
  0001406ba941: jbe      0x1406ba9a7                                 
  0001406ba943: sub      edx, ecx                                    
  0001406ba945: lea      ebx, [rdx + 1]                              
  0001406ba948: mov      edx, dword ptr [rbp + 0x438]                
  0001406ba94e: mov      eax, edx                                    
  0001406ba950: btr      eax, 0x1f                                   
  0001406ba954: cmp      eax, ebx                                    
  0001406ba956: cmovae   ebx, eax                                    
  0001406ba959: lea      eax, [rbx + rcx]                            
  0001406ba95c: test     edx, edx                                    
  0001406ba95e: js       0x1406ba97f                                 
  0001406ba960: mov      rdx, qword ptr [rsp + 0x58]                 
  0001406ba965: shl      ecx, 4                                      
  0001406ba968: shl      eax, 4                                      
  0001406ba96b: mov      r8d, ecx                                    
  0001406ba96e: lea      rcx, [rip + 0x34d939b]                        ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406ba975: mov      r9d, eax                                    
  0001406ba978: call     0x14010d4c0                                   ; FUN_14010d4c0 (104B)
  0001406ba97d: jmp      0x1406ba995                                 
  0001406ba97f: mov      rcx, qword ptr [rsp + 0x58]                 
  0001406ba984: mov      r8d, 1                                      
  0001406ba98a: mov      edx, eax                                    
  0001406ba98c: shl      rdx, 4                                      
  0001406ba990: call     0x140133c20                                   ; FUN_140133c20 (44B)
  0001406ba995: add      dword ptr [rsp + 0x38], ebx                 
  0001406ba999: mov      edx, dword ptr [rsp + 0x30]                 
  0001406ba99d: mov      qword ptr [rsp + 0x40], rax                 
  0001406ba9a2: mov      qword ptr [rsp + 0x58], rax                 
  0001406ba9a7: mov      rcx, qword ptr [rsp + 0x58]                 
  0001406ba9ac: inc      edx                                         
  0001406ba9ae: movups   xmm0, xmmword ptr [rbp + 0x60]              
  0001406ba9b2: mov      dword ptr [rsp + 0x30], edx                 
  0001406ba9b6: mov      eax, edx                                    
  0001406ba9b8: add      rax, rax                                    
  0001406ba9bb: movsxd   rdx, r14d                                   
  0001406ba9be: imul     rdx, rdx                                    
  0001406ba9c2: movups   xmmword ptr [rcx + rax*8 - 0x10], xmm0      
  0001406ba9c7: mov      ecx, dword ptr [rsp + 0x30]                 
  0001406ba9cb: mov      r8d, dword ptr [rsp + 0x38]                 
  0001406ba9d0: movsxd   rax, esi                                    
  0001406ba9d3: imul     rax, rax                                    
  0001406ba9d7: mov      dword ptr [rbp + 0x70], esi                 
  0001406ba9da: mov      qword ptr [rsp + 0x58], rax                 
  0001406ba9df: add      rax, rdx                                    
  0001406ba9e2: mov      dword ptr [rbp + 0x74], r14d                
  0001406ba9e6: mov      qword ptr [rbp + 0x438], rdx                
  0001406ba9ed: mov      qword ptr [rbp + 0x78], rax                 
  0001406ba9f1: cmp      ecx, r8d                                    
  0001406ba9f4: jb       0x1406baa62                                 
  0001406ba9f6: lea      eax, [rcx + 1]                              
  0001406ba9f9: cmp      eax, r8d                                    
  0001406ba9fc: jbe      0x1406baa62                                 
  0001406ba9fe: sub      ecx, r8d                                    
  0001406baa01: lea      ebx, [rcx + 1]                              
  0001406baa04: mov      ecx, dword ptr [rsp + 0x3c]                 
  0001406baa08: mov      eax, ecx                                    
  0001406baa0a: btr      eax, 0x1f                                   
  0001406baa0e: cmp      eax, ebx                                    
  0001406baa10: cmovae   ebx, eax                                    
  0001406baa13: lea      eax, [rbx + r8]                             
  0001406baa17: test     ecx, ecx                                    
  0001406baa19: js       0x1406baa38                                 
  0001406baa1b: mov      rdx, qword ptr [rsp + 0x40]                 
  0001406baa20: lea      rcx, [rip + 0x34d92e9]                        ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406baa27: shl      eax, 4                                      
  0001406baa2a: mov      r9d, eax                                    
  0001406baa2d: shl      r8d, 4                                      
  0001406baa31: call     0x14010d4c0                                   ; FUN_14010d4c0 (104B)
  0001406baa36: jmp      0x1406baa4e                                 
  0001406baa38: mov      rcx, qword ptr [rsp + 0x40]                 
  0001406baa3d: mov      r8d, 1                                      
  0001406baa43: mov      edx, eax                                    
  0001406baa45: shl      rdx, 4                                      
  0001406baa49: call     0x140133c20                                   ; FUN_140133c20 (44B)
  0001406baa4e: add      dword ptr [rsp + 0x38], ebx                 
  0001406baa52: mov      ecx, dword ptr [rsp + 0x30]                 
  0001406baa56: mov      rdx, qword ptr [rbp + 0x438]                
  0001406baa5d: mov      qword ptr [rsp + 0x40], rax                 
  0001406baa62: mov      rax, qword ptr [rsp + 0x40]                 
  0001406baa67: inc      ecx                                         
  0001406baa69: movups   xmm0, xmmword ptr [rbp + 0x70]              
  0001406baa6d: mov      dword ptr [rsp + 0x30], ecx                 
  0001406baa71: add      rcx, rcx                                    
  0001406baa74: mov      dword ptr [rbp + 0x80], r15d                
  0001406baa7b: mov      dword ptr [rbp + 0x84], r14d                
  0001406baa82: movups   xmmword ptr [rax + rcx*8 - 0x10], xmm0      
  0001406baa87: mov      rax, qword ptr [rbp - 0x50]                 
  0001406baa8b: mov      ecx, dword ptr [rsp + 0x30]                 
  0001406baa8f: add      rax, rdx                                    
  0001406baa92: mov      r8d, dword ptr [rsp + 0x38]                 
  0001406baa97: mov      qword ptr [rbp + 0x88], rax                 
  0001406baa9e: cmp      ecx, r8d                                    
  0001406baaa1: jb       0x1406bab08                                 
  0001406baaa3: lea      eax, [rcx + 1]                              
  0001406baaa6: cmp      eax, r8d                                    
  0001406baaa9: jbe      0x1406bab08                                 
  0001406baaab: sub      ecx, r8d                                    
  0001406baaae: lea      ebx, [rcx + 1]                              
  0001406baab1: mov      ecx, dword ptr [rsp + 0x3c]                 
  0001406baab5: mov      eax, ecx                                    
  0001406baab7: btr      eax, 0x1f                                   
  0001406baabb: cmp      eax, ebx                                    
  0001406baabd: cmovae   ebx, eax                                    
  0001406baac0: lea      eax, [rbx + r8]                             
  0001406baac4: test     ecx, ecx                                    
  0001406baac6: js       0x1406baae5                                 
  0001406baac8: mov      rdx, qword ptr [rsp + 0x40]                 
  0001406baacd: lea      rcx, [rip + 0x34d923c]                        ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406baad4: shl      eax, 4                                      
  0001406baad7: mov      r9d, eax                                    
  0001406baada: shl      r8d, 4                                      
  0001406baade: call     0x14010d4c0                                   ; FUN_14010d4c0 (104B)
  0001406baae3: jmp      0x1406baafb                                 
  0001406baae5: mov      rcx, qword ptr [rsp + 0x40]                 
  0001406baaea: mov      r8d, 1                                      
  0001406baaf0: mov      edx, eax                                    
  0001406baaf2: shl      rdx, 4                                      
  0001406baaf6: call     0x140133c20                                   ; FUN_140133c20 (44B)
  0001406baafb: add      dword ptr [rsp + 0x38], ebx                 
  0001406baaff: mov      ecx, dword ptr [rsp + 0x30]                 
  0001406bab03: mov      qword ptr [rsp + 0x40], rax                 
  0001406bab08: mov      rax, qword ptr [rsp + 0x40]                 
  0001406bab0d: inc      ecx                                         
  0001406bab0f: movups   xmm0, xmmword ptr [rbp + 0x80]              
  0001406bab16: mov      dword ptr [rsp + 0x30], ecx                 
  0001406bab1a: add      rcx, rcx                                    
  0001406bab1d: mov      dword ptr [rbp + 0x90], esi                 
  0001406bab23: mov      dword ptr [rbp + 0x94], edi                 
  0001406bab29: movups   xmmword ptr [rax + rcx*8 - 0x10], xmm0      
  0001406bab2e: mov      ecx, dword ptr [rsp + 0x30]                 
  0001406bab32: mov      r8d, dword ptr [rsp + 0x38]                 
  0001406bab37: movsxd   rax, edi                                    
  0001406bab3a: imul     rax, rax                                    
  0001406bab3e: add      rax, qword ptr [rsp + 0x58]                 
  0001406bab43: mov      qword ptr [rbp + 0x98], rax                 
  0001406bab4a: cmp      ecx, r8d                                    
  0001406bab4d: jb       0x1406babb4                                 
  0001406bab4f: lea      eax, [rcx + 1]                              
  0001406bab52: cmp      eax, r8d                                    
  0001406bab55: jbe      0x1406babb4                                 
  0001406bab57: sub      ecx, r8d                                    
  0001406bab5a: lea      ebx, [rcx + 1]                              
  0001406bab5d: mov      ecx, dword ptr [rsp + 0x3c]                 
  0001406bab61: mov      eax, ecx                                    
  0001406bab63: btr      eax, 0x1f                                   
  0001406bab67: cmp      eax, ebx                                    
  0001406bab69: cmovae   ebx, eax                                    
  0001406bab6c: lea      eax, [rbx + r8]                             
  0001406bab70: test     ecx, ecx                                    
  0001406bab72: js       0x1406bab91                                 
  0001406bab74: mov      rdx, qword ptr [rsp + 0x40]                 
  0001406bab79: lea      rcx, [rip + 0x34d9190]                        ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  0001406bab80: shl      eax, 4                                      
  0001406bab83: mov      r9d, eax                                    
  0001406bab86: shl      r8d, 4                                      
  0001406bab8a: call     0x14010d4c0                                   ; FUN_14010d4c0 (104B)
  0001406bab8f: jmp      0x1406baba7                                 
  0001406bab91: mov      rcx, qword ptr [rsp + 0x40]                 
  0001406bab96: mov      r8d, 1                                      
  0001406bab9c: mov      edx, eax                                    
  0001406bab9e: shl      rdx, 4                                      
  0001406baba2: call     0x140133c20                                   ; FUN_140133c20 (44B)
  0001406baba7: add      dword ptr [rsp + 0x38], ebx                 
  0001406babab: mov      ecx, dword ptr [rsp + 0x30]                 
  0001406babaf: mov      qword ptr [rsp + 0x40], rax                 
  0001406babb4: mov      rax, qword ptr [rsp + 0x40]                 
  0001406babb9: inc      ecx                                         
  0001406babbb: movups   xmm0, xmmword ptr [rbp + 0x90]              
  0001406babc2: mov      r9d, dword ptr [rsp + 0x54]                 
  0001406babc7: mov      rdx, qword ptr [rsp + 0x70]                 
  0001406babcc: mov      dword ptr [rsp + 0x30], ecx                 
  0001406babd0: add      rcx, rcx                                    
  0001406babd3: mov      dword ptr [rbp - 0x10], r15d                
  0001406babd7: mov      dword ptr [rbp - 0xc], r14d                 
  0001406babdb: mov      r8, qword ptr [rbp - 0x10]                  
  0001406babdf: movups   xmmword ptr [rax + rcx*8 - 0x10], xmm0      
  0001406babe4: lea      rcx, [rsp + 0x30]                           
  0001406babe9: call     0x1406b2e80                                   ; FUN_1406b2e80 (234B)
  0001406babee: mov      r9d, dword ptr [rsp + 0x54]                 
  0001406babf3: lea      rcx, [rsp + 0x30]                           
  0001406babf8: mov      rdx, qword ptr [rsp + 0x70]                 
  0001406babfd: mov      dword ptr [rbp - 8], esi                    
  0001406bac00: mov      dword ptr [rbp - 4], edi                    
  0001406bac03: mov      r8, qword ptr [rbp - 8]                     
  0001406bac07: call     0x1406b2e80                                   ; FUN_1406b2e80 (234B)
  0001406bac0c: mov      r9d, dword ptr [rsp + 0x54]                 
  0001406bac11: lea      rcx, [rsp + 0x30]                           
  0001406bac16: mov      r8, qword ptr [rsp + 0x78]                  
  0001406bac1b: mov      dword ptr [rbp], r15d                       
  0001406bac1f: mov      dword ptr [rbp + 4], r14d                   
  0001406bac23: mov      rdx, qword ptr [rbp]                        
  0001406bac27: call     0x1406b2e80                                   ; FUN_1406b2e80 (234B)
  0001406bac2c: mov      r9d, dword ptr [rsp + 0x54]                 
  0001406bac31: lea      rcx, [rsp + 0x30]                           
  0001406bac36: mov      r8, qword ptr [rsp + 0x78]                  
  0001406bac3b: mov      dword ptr [rbp + 8], esi                    
  0001406bac3e: mov      dword ptr [rbp + 0xc], edi                  
  0001406bac41: mov      rdx, qword ptr [rbp + 8]                    
  0001406bac45: call     0x1406b2e80                                   ; FUN_1406b2e80 (234B)
  0001406bac4a: mov      rbx, qword ptr [rsp + 0x40]                 
  0001406bac4f: movzx    r8d, r13b                                   
  0001406bac53: mov      edi, dword ptr [rsp + 0x30]                 
  0001406bac57: mov      rcx, rbx                                    
  0001406bac5a: shl      rdi, 4                                      
  0001406bac5e: add      rdi, rbx                                    
  0001406bac61: mov      rdx, rdi                                    
  0001406bac64: call     0x1406b3400                                   ; FUN_1406b3400 (46B)
  0001406bac69: lea      r8, [rbx + 0x10]                            
  0001406bac6d: cmp      r8, rdi                                     
  0001406bac70: jae      0x1406bad05                                 
  0001406bac76: nop      word ptr [rax + rax]                        
  0001406bac80: mov      rcx, qword ptr [r8 - 8]                     
  0001406bac84: lea      rax, [r8 - 0x10]                            
  0001406bac88: mov      r11, r8                                     
  0001406bac8b: cmp      rcx, qword ptr [r8 + 8]                     
  0001406bac8f: je       0x1406bac96                                 
  0001406bac91: setb     cl                                          
  0001406bac94: jmp      0x1406baca8                                 
  0001406bac96: mov      ecx, dword ptr [r8 - 0xc]                   
  0001406bac9a: cmp      ecx, dword ptr [r8 + 4]                     
  0001406bac9e: jne      0x1406baca5                                 
  0001406baca0: mov      ecx, dword ptr [r8]                         
  0001406baca3: cmp      dword ptr [rax], ecx                        
  0001406baca5: setl     cl                                          
  0001406baca8: test     cl, cl                                      
  0001406bacaa: jne      0x1406bacf8                                 
  0001406bacac: movups   xmm1, xmmword ptr [r8]                      
  0001406bacb0: movups   xmmword ptr [rbp + 0x20], xmm1              
  0001406bacb4: mov      r9, qword ptr [rbp + 0x28]                  
  0001406bacb8: mov      r10, qword ptr [rbp + 0x20]                 
  0001406bacbc: nop      dword ptr [rax]                             
  0001406bacc0: movups   xmm0, xmmword ptr [rax]                     
  0001406bacc3: movups   xmmword ptr [r11], xmm0                     
  0001406bacc7: mov      r11, rax                                    
  0001406bacca: cmp      rax, rbx                                    
  0001406baccd: jbe      0x1406bacf4                                 
  0001406baccf: sub      rax, 0x10                                   
  0001406bacd3: cmp      r9, qword ptr [rax + 8]                     
  0001406bacd7: je       0x1406bacde                                 
  0001406bacd9: setb     cl                                          
  0001406bacdc: jmp      0x1406bacf0                                 
  0001406bacde: mov      rcx, r10                                    
  0001406bace1: shr      rcx, 0x20                                   
  0001406bace5: cmp      ecx, dword ptr [rax + 4]                    
  0001406bace8: jne      0x1406baced                                 
  0001406bacea: cmp      r10d, dword ptr [rax]                       
  0001406baced: setl     cl                                          
  0001406bacf0: test     cl, cl                                      
  0001406bacf2: jne      0x1406bacc0                                 
  0001406bacf4: movups   xmmword ptr [r11], xmm1                     
  0001406bacf8: add      r8, 0x10                                    
  0001406bacfc: cmp      r8, rdi                                     
  0001406bacff: jb       0x1406bac80                                 
  0001406bad05: mov      rsi, qword ptr [rbp + 0x428]                
  0001406bad0c: mov      r14d, 0                                     
  0001406bad12: mov      byte ptr [rsp + 0x50], 0x10                 
  0001406bad17: mov      r8, qword ptr [rsi]                         
  0001406bad1a: mov      rax, r8                                     
  0001406bad1d: shl      r8, 5                                       
  0001406bad21: shr      rax, 0x3b                                   
  0001406bad25: lea      rdx, [rax*8]                                
  0001406bad2d: movzx    eax, byte ptr [rsi + 0x34]                  
  0001406bad31: shr      al, 3                                       
  0001406bad34: test     al, 1                                       
  0001406bad36: mov      rax, qword ptr [r8 + 0x18]                  
  0001406bad3a: mov      rcx, qword ptr [rax + rdx]                  
  0001406bad3e: mov      eax, r14d                                   
  0001406bad41: cmove    eax, dword ptr [rcx + 0x48]                 
  0001406bad45: xor      r9d, r9d                                    
  0001406bad48: mov      dword ptr [rsp + 0x58], eax                 
  0001406bad4c: lea      rcx, [rbp + 0x10]                           
  0001406bad50: movabs   rax, 0x8000000000000000                     
  0001406bad5a: mov      qword ptr [rbp + 0x10], rax                 
  0001406bad5e: mov      rax, qword ptr [r8 + 0x18]                  
  0001406bad62: lea      r8, [rsp + 0x50]                            
  0001406bad67: mov      rdx, qword ptr [rax + rdx]                  
  0001406bad6b: add      rdx, 0x1b8                                  
  0001406bad72: call     0x142382480                                   ; FUN_142382480 (135B)
  0001406bad77: mov      rax, qword ptr [rbp + 0x10]                 
  0001406bad7b: mov      cl, 1                                       
  0001406bad7d: shl      rax, 5                                      
  0001406bad81: mov      dword ptr [rsp + 0x6c], ecx                 
  0001406bad85: test     rax, rax                                    
  0001406bad88: je       0x1406bad9c                                 
  0001406bad8a: cmp      dword ptr [rax + 0x94], 4                   
  0001406bad91: movzx    ecx, cl                                     
  0001406bad94: cmove    ecx, r14d                                   
  0001406bad98: mov      dword ptr [rsp + 0x6c], ecx                 
  0001406bad9c: movzx    ecx, word ptr [rsi + 0x34]                  
  0001406bada0: mov      r15d, r14d                                  
  0001406bada3: mov      rdi, qword ptr [rip + 0x3b1e78e]              ; 0x1441d9538 DAT_1441d9538 (.bss)
  0001406badaa: movzx    eax, cl                                     
  0001406badad: shr      al, 5                                       
  0001406badb0: mov      qword ptr [rbp + 0x38], rdi                 
  0001406badb4: test     al, 1                                       
  0001406badb6: je       0x1406badcc                                 
  0001406badb8: lea      rdx, [rsp + 0x48]                           
  0001406badbd: mov      rcx, rdi                                    
  0001406badc0: call     0x140794280                                   ; FUN_140794280 (45B)
  0001406badc5: movzx    ecx, word ptr [rsi + 0x34]                  
  0001406badc9: mov      r15d, eax                                   
  0001406badcc: shr      cl, 6                                       
  0001406badcf: mov      ebx, 0x7fffffff                             
  0001406badd4: test     cl, 1                                       
  0001406badd7: je       0x1406badf4                                 
  0001406badd9: mov      r8d, dword ptr [rsp + 0x4c]                 
  0001406badde: lea      rcx, [rbp + 0x30]                           
  0001406bade2: mov      edx, dword ptr [rsp + 0x48]                 
  0001406bade6: sar      r8d, 0xc                                    
  0001406badea: sar      edx, 0xc                                    
  0001406baded: call     0x1406db450                                 
  0001406badf2: mov      ebx, dword ptr [rax]                        
  0001406badf4: mov      rcx, rsi                                    
  0001406badf7: call     0x1406bbf20                                   ; FUN_1406bbf20 (106B)
  0001406badfc: movzx    ecx, word ptr [rsi + 0x34]                  
  0001406bae00: test     al, al                                      
  0001406bae02: mov      r8, qword ptr [rbp + 0x18]                  
  0001406bae06: mov      dl, 0x10                                    
  0001406bae08: mov      rax, qword ptr [rsi]                        
  0001406bae0b: setne    byte ptr [rsp + 0x51]                       
  0001406bae10: shl      rax, 5                                      
  0001406bae14: movzx    edx, dl                                     
  0001406bae17: movzx    eax, byte ptr [rax + 0xeb]                  
  0001406bae1e: mov      byte ptr [rsp + 0x52], al                   
  0001406bae22: movzx    eax, cl                                     
  0001406bae25: shr      al, 2                                       
  0001406bae28: test     al, 1                                       
  0001406bae2a: movzx    eax, r8b                                    
  0001406bae2e: cmovne   edx, eax                                    
  0001406bae31: shr      cl, 4                                       
  0001406bae34: test     cl, 1                                       
  0001406bae37: mov      dword ptr [rsp + 0x68], edx                 
  0001406bae3b: mov      al, 0x10                                    
  0001406bae3d: movzx    ecx, al                                     
  0001406bae40: movzx    eax, r8b                                    
  0001406bae44: cmovne   ecx, eax                                    
  0001406bae47: cmp      qword ptr [rsi + 0x3c], r14                 
  0001406bae4b: mov      dword ptr [rbp - 0x50], ecx                 
  0001406bae4e: lea      rcx, [rsi + 0x3c]                           
  0001406bae52: jne      0x1406bae5e                                 
  0001406bae54: cmp      qword ptr [rcx + 8], r14                    
  0001406bae58: jne      0x1406bae5e                                 
  0001406bae5a: xor      al, al                                      
  0001406bae5c: jmp      0x1406bae60                                 
  0001406bae5e: mov      al, 1                                       
  0001406bae60: test     al, al                                      
  0001406bae62: mov      eax, dword ptr [rbp + 0x430]                
  0001406bae68: cmove    rcx, r14                                    
  0001406bae6c: mov      qword ptr [rbp + 0x20], rcx                 
  0001406bae70: test     eax, eax                                    
  0001406bae72: jne      0x1406bae7c                                 
  0001406bae74: mov      rcx, rdi                                    
  0001406bae77: call     0x140792790                                 
  0001406bae7c: xor      edi, edi                                    
  0001406bae7e: mov      r14d, eax                                   
  0001406bae81: test     byte ptr [rsi + 0x35], 1                    
  0001406bae85: mov      qword ptr [rbp - 0x80], rdi                 
  0001406bae89: mov      byte ptr [rbp + 0x438], dil                 
  0001406bae90: je       0x1406baf01                                 
  0001406bae92: mov      r8d, dword ptr [rsp + 0x64]                 
  0001406bae97: mov      edx, dword ptr [rsp + 0x60]                 
  0001406bae9b: xor      r8d, dword ptr [rsp + 0x4c]                 
  0001406baea0: xor      edx, dword ptr [rsp + 0x48]                 
  0001406baea4: or       r8d, edx                                    
  0001406baea7: mov      rcx, qword ptr [rsi + 0x18]                 
  0001406baeab: mov      qword ptr [rbp - 0x68], rcx                 
  0001406baeaf: je       0x1406baecf                                 
  0001406baeb1: mov      r8d, eax                                    
  0001406baeb4: lea      rcx, [rsp + 0x60]                           
  0001406baeb9: mov      edx, edi                                    
  0001406baebb: call     0x1406b5d50                                   ; FUN_1406b5d50 (241B)
  0001406baec0: test     al, al                                      
  0001406baec2: je       0x1406baecb                                 
  0001406baec4: mov      rax, qword ptr [rsp + 0x60]                 
  0001406baec9: jmp      0x1406baef6                                 
  0001406baecb: mov      rcx, qword ptr [rbp - 0x68]                 
  0001406baecf: cmp      ecx, 0x7fffffff                             
  0001406baed5: jge      0x1406baf01                                 
  0001406baed7: cmp      dword ptr [rbp - 0x64], 0x7fffffff          
  0001406baede: jge      0x1406baf01                                 
  0001406baee0: mov      r8d, r14d                                   
  0001406baee3: lea      rcx, [rbp - 0x68]                           
  0001406baee7: mov      edx, edi                                    
  0001406baee9: call     0x1406b5d50                                   ; FUN_1406b5d50 (241B)
  0001406baeee: test     al, al                                      
  0001406baef0: je       0x1406baf01                                 
  0001406baef2: mov      rax, qword ptr [rbp - 0x68]                 
  0001406baef6: mov      byte ptr [rbp + 0x438], 1                   
  0001406baefd: mov      qword ptr [rbp - 0x80], rax                 
  0001406baf01: mov      esi, edi                                    
  0001406baf03: cmp      dword ptr [rsp + 0x30], edi                 
  0001406baf07: jbe      0x1406bb17a                                 
  0001406baf0d: nop      dword ptr [rax]                             
  0001406baf10: mov      eax, dword ptr [rsp + 0x60]                 
  0001406baf14: mov      edi, esi                                    
  0001406baf16: shl      rdi, 4                                      
  0001406baf1a: add      rdi, qword ptr [rsp + 0x40]                 
  0001406baf1f: mov      rcx, rdi                                    
  0001406baf22: add      dword ptr [rdi], eax                        
  0001406baf24: mov      eax, dword ptr [rsp + 0x64]                 
  0001406baf28: add      dword ptr [rdi + 4], eax                    
  0001406baf2b: call     0x140563600                                 
  0001406baf30: test     al, al                                      
  0001406baf32: je       0x1406bb16e                                 
  0001406baf38: test     ebx, ebx                                    
  0001406baf3a: je       0x1406baf71                                 
  0001406baf3c: cmp      ebx, 0x7fffffff                             
  0001406baf42: jge      0x1406baf71                                 
  0001406baf44: mov      r8d, dword ptr [rdi + 4]                    
  0001406baf48: lea      rcx, [rbp + 0xa0]                           
  0001406baf4f: mov      edx, dword ptr [rdi]                        
  0001406baf51: sar      r8d, 0xc                                    
  0001406baf55: sar      edx, 0xc                                    
  0001406baf58: call     0x1406db450                                 
  0001406baf5d: mov      eax, dword ptr [rax]                        
  0001406baf5f: sub      eax, ebx                                    
  0001406baf61: cdq                                                  
  0001406baf62: xor      eax, edx                                    
  0001406baf64: sub      eax, edx                                    
  0001406baf66: cmp      eax, 0x1000                                 
  0001406baf6b: jge      0x1406bb16e                                 
  0001406baf71: mov      eax, dword ptr [rsp + 0x68]                 
  0001406baf75: cmp      al, 0x10                                    
  0001406baf77: je       0x1406baf95                                 
  0001406baf79: mov      edx, dword ptr [rdi + 4]                    
  0001406baf7c: movzx    r8d, al                                     
  0001406baf80: mov      ecx, dword ptr [rdi]                        
  0001406baf82: sar      edx, 0xc                                    
  0001406baf85: sar      ecx, 0xc                                    
  0001406baf88: call     0x140599da0                                 
  0001406baf8d: test     al, al                                      
  0001406baf8f: je       0x1406bb16e                                 
  0001406baf95: cmp      byte ptr [rsp + 0x51], 0                    
  0001406baf9a: je       0x1406bafe1                                 
  0001406baf9c: mov      ecx, dword ptr [rip + 0x3bc79ee]              ; 0x144282990 DAT_144282990 (.bss)
  0001406bafa2: add      ecx, dword ptr [rip + 0x37f2a3c]              ; 0x143ead9e4 DAT_143ead9e4 (.bss)
  0001406bafa8: mov      eax, dword ptr [rip + 0x3bc79e6]              ; 0x144282994 DAT_144282994 (.bss)
  0001406bafae: sub      eax, dword ptr [rip + 0x37f34e4]              ; 0x143eae498 DAT_143eae498 (.bss)
  0001406bafb4: movsxd   rdx, dword ptr [rdi]                        
  0001406bafb7: add      eax, 0x7a8cb603                             
  0001406bafbc: mov      dword ptr [rbp - 0x40], ecx                 
  0001406bafbf: movsxd   rcx, dword ptr [rdi + 4]                    
  0001406bafc3: sar      rcx, 0xc                                    
  0001406bafc7: shl      rcx, 8                                      
  0001406bafcb: mov      dword ptr [rbp - 0x3c], eax                 
  0001406bafce: add      rcx, qword ptr [rbp - 0x40]                 
  0001406bafd2: sar      rdx, 0xc                                    
  0001406bafd6: test     byte ptr [rdx + rcx + 0x1c], 0xf            
  0001406bafdb: jbe      0x1406bb16e                                 
  0001406bafe1: test     byte ptr [rsp + 0x52], 0x40                 
  0001406bafe6: je       0x1406bb018                                 
  0001406bafe8: movsxd   rcx, dword ptr [rdi + 4]                    
  0001406bafec: mov      edx, 0x3fff                                 
  0001406baff1: movsxd   rax, dword ptr [rdi]                        
  0001406baff4: sar      rcx, 0xc                                    
  0001406baff8: sar      rax, 0xc                                    
  0001406baffc: shl      rcx, 8                                      
  0001406bb000: add      rcx, rax                                    
  0001406bb003: lea      rax, [rip - 0x6bb00a]                         ; 0x140000000 
  0001406bb00a: test     word ptr [rax + rcx*2 + 0x42829c4], dx      
  0001406bb012: jne      0x1406bb16e                                 
  0001406bb018: test     r15d, r15d                                  
  0001406bb01b: je       0x1406bb032                                 
  0001406bb01d: mov      rcx, qword ptr [rbp + 0x38]                 
  0001406bb021: mov      rdx, rdi                                    
  0001406bb024: call     0x140794280                                   ; FUN_140794280 (45B)
  0001406bb029: cmp      eax, r15d                                   
  0001406bb02c: jne      0x1406bb16e                                 
  0001406bb032: cmp      byte ptr [rsp + 0x6c], 0                    
  0001406bb037: je       0x1406bb06f                                 
  0001406bb039: mov      rax, qword ptr [rbp + 0x428]                
  0001406bb040: mov      r8d, r14d                                   
  0001406bb043: mov      rax, qword ptr [rax]                        
  0001406bb046: mov      rcx, rax                                    
  0001406bb049: shl      rax, 5                                      
  0001406bb04d: shr      rcx, 0x3b                                   
  0001406bb051: mov      rax, qword ptr [rax + 0x18]                 
  0001406bb055: mov      rcx, qword ptr [rax + rcx*8]                
  0001406bb059: mov      edx, dword ptr [rcx + 0x258]                
  0001406bb05f: mov      rcx, rdi                                    
  0001406bb062: call     0x1406b5d50                                   ; FUN_1406b5d50 (241B)
  0001406bb067: test     al, al                                      
  0001406bb069: je       0x1406bb16e                                 
  0001406bb06f: cmp      byte ptr [rbp + 0x438], 0                   
  0001406bb076: je       0x1406bb123                                 
  0001406bb07c: mov      rcx, qword ptr [rip + 0x3b1e4b5]              ; 0x1441d9538 DAT_1441d9538 (.bss)
  0001406bb083: lea      rdx, [rbp - 0x80]                           
  0001406bb087: mov      r8, rdi                                     
  0001406bb08a: call     0x1407970a0                                   ; FUN_1407970a0 (122B)
  0001406bb08f: test     al, al                                      
  0001406bb091: je       0x1406bb16e                                 
  0001406bb097: mov      rdx, qword ptr [rdi]                        
  0001406bb09a: mov      rax, qword ptr [rbp - 0x80]                 
  0001406bb09e: mov      rcx, rdx                                    
  0001406bb0a1: mov      qword ptr [rbp + 0xa8], rax                 
  0001406bb0a8: xor      eax, eax                                    
  0001406bb0aa: shr      rcx, 0x20                                   
  0001406bb0ae: mov      qword ptr [rbp + 0xc8], rax                 
  0001406bb0b5: mov      qword ptr [rbp + 0xb8], rax                 
  0001406bb0bc: mov      eax, dword ptr [rbp - 0x7c]                 
  0001406bb0bf: sub      eax, ecx                                    
  0001406bb0c1: mov      qword ptr [rbp + 0xb0], rdx                 
  0001406bb0c8: movsxd   r8, eax                                     
  0001406bb0cb: mov      eax, dword ptr [rbp - 0x80]                 
  0001406bb0ce: sub      eax, edx                                    
  0001406bb0d0: mov      dword ptr [rbp + 0xc4], 0x1000              
  0001406bb0da: movsxd   rcx, eax                                    
  0001406bb0dd: imul     rcx, rcx                                    
  0001406bb0e1: imul     r8, r8                                      
  0001406bb0e5: sar      rcx, 0xc                                    
  0001406bb0e9: sar      r8, 0xc                                     
  0001406bb0ed: add      ecx, r8d                                    
  0001406bb0f0: call     0x1401d5a10                                 
  0001406bb0f5: add      eax, 0xfff                                  
  0001406bb0fa: lea      rdx, [rbp + 0xa8]                           
  0001406bb101: shr      eax, 0xc                                    
  0001406bb104: xor      r8d, r8d                                    
  0001406bb107: add      eax, eax                                    
  0001406bb109: mov      ecx, r14d                                   
  0001406bb10c: mov      dword ptr [rbp + 0xc0], eax                 
  0001406bb112: call     0x140798ba0                                   ; FUN_140798ba0 (201B)
  0001406bb117: test     eax, eax                                    
  0001406bb119: js       0x1406bb16e                                 
  0001406bb11b: cmp      eax, dword ptr [rbp + 0xc0]                 
  0001406bb121: jg       0x1406bb16e                                 
  0001406bb123: mov      rax, qword ptr [rbp + 0x428]                
  0001406bb12a: movzx    r9d, byte ptr [rbp - 0x50]                  
  0001406bb12f: mov      r8d, dword ptr [rsp + 0x58]                 
  0001406bb134: mov      rdx, qword ptr [rax + 0x28]                 
  0001406bb138: mov      rax, qword ptr [rax]                        
  0001406bb13b: mov      rcx, rax                                    
  0001406bb13e: shl      rax, 5                                      
  0001406bb142: shr      rcx, 0x3b                                   
  0001406bb146: mov      rax, qword ptr [rax + 0x18]                 
  0001406bb14a: mov      rcx, qword ptr [rax + rcx*8]                
  0001406bb14e: mov      rax, qword ptr [rbp + 0x20]                 
  0001406bb152: mov      qword ptr [rsp + 0x28], rax                 
  0001406bb157: mov      qword ptr [rsp + 0x20], rdx                 
  0001406bb15c: mov      edx, dword ptr [rcx + 0x250]                
  0001406bb162: mov      rcx, rdi                                    
  0001406bb165: call     0x1406b5e50                                   ; FUN_1406b5e50 (57B)
  0001406bb16a: test     al, al                                      
  0001406bb16c: jne      0x1406bb1ba                                 
  0001406bb16e: inc      esi                                         
  0001406bb170: cmp      esi, dword ptr [rsp + 0x30]                 
  0001406bb174: jb       0x1406baf10                                 
  0001406bb17a: mov      eax, dword ptr [rbp - 0x70]                 
  0001406bb17d: mov      r9, qword ptr [rsp + 0x40]                  
  0001406bb182: inc      eax                                         
  0001406bb184: mov      r10d, dword ptr [rsp + 0x3c]                
  0001406bb189: mov      edi, dword ptr [rsp + 0x38]                 
  0001406bb18d: mov      dword ptr [rbp - 0x70], eax                 
  0001406bb190: cmp      eax, dword ptr [rbp - 0x60]                 
  0001406bb193: jae      0x1406ba05b                                 
  0001406bb199: mov      rsi, qword ptr [rbp - 0x48]                 
  0001406bb19d: xor      r15d, r15d                                  
  0001406bb1a0: mov      r14d, dword ptr [rsp + 0x54]                
  0001406bb1a5: mov      qword ptr [rsp + 0x58], r9                  
  0001406bb1aa: mov      dword ptr [rbp + 0x438], r10d               
  0001406bb1b1: mov      dword ptr [rsp + 0x68], edi                 
  0001406bb1b5: jmp      0x1406ba0d0                                 
  0001406bb1ba: mov      rax, qword ptr [rdi]                        
  0001406bb1bd: mov      bl, 1                                       
  0001406bb1bf: mov      rcx, qword ptr [rbp + 0x420]                
  0001406bb1c6: mov      r9, qword ptr [rsp + 0x40]                  
  0001406bb1cb: mov      r10d, dword ptr [rsp + 0x3c]                
  0001406bb1d0: mov      edi, dword ptr [rsp + 0x38]                 
  0001406bb1d4: mov      qword ptr [rcx], rax                        
  0001406bb1d7: jmp      0x1406ba05d                                   ; FUN_1406b9faa (220B)

=== FUN_1406b6390 @ 0x1406b6390 [0x1406b6390..0x1406b6d88, total=2552B, showing=2552B] ===
  0001406b6390: mov      qword ptr [rsp + 0x10], rbx                 
  0001406b6395: mov      qword ptr [rsp + 0x20], r9                  
  0001406b639a: mov      qword ptr [rsp + 8], rcx                    
  0001406b639f: push     rbp                                         
  0001406b63a0: push     rsi                                         
  0001406b63a1: push     rdi                                         
  0001406b63a2: push     r12                                         
  0001406b63a4: push     r13                                         
  0001406b63a6: push     r14                                         
  0001406b63a8: push     r15                                         
  0001406b63aa: lea      rbp, [rsp - 0x60]                           
  0001406b63af: sub      rsp, 0x160                                  
  0001406b63b6: mov      rdi, rcx                                    
  0001406b63b9: xor      r12d, r12d                                  
  0001406b63bc: lea      rcx, [rsp + 0x78]                           
  0001406b63c1: mov      qword ptr [rsp + 0x78], r12                 
  0001406b63c6: mov      dword ptr [rbp - 0x80], r12d                
  0001406b63ca: mov      r15, r9                                     
  0001406b63cd: mov      esi, r8d                                    
  0001406b63d0: mov      r13, rdx                                    
  0001406b63d3: call     0x1405630f0                                   ; FUN_1405630f0 (64B)
  0001406b63d8: movabs   rax, 0x8000000000000000                     
  0001406b63e2: mov      dword ptr [rbp - 0x58], r12d                
  0001406b63e6: lea      rcx, [rbp - 0x48]                           
  0001406b63ea: mov      qword ptr [rbp - 0x50], rax                 
  0001406b63ee: call     0x14054bfe0                                   ; FUN_14054bfe0 (512B)
  0001406b63f3: movzx    ebx, byte ptr [rbp + 0xc0]                  
  0001406b63fa: lea      r9, [rsp + 0x78]                            
  0001406b63ff: movzx    r8d, bl                                     
  0001406b6403: mov      word ptr [rbp - 0x3c], r12w                 
  0001406b6408: movzx    edx, bl                                     
  0001406b640b: mov      dword ptr [rbp - 0x3a], 0xf0010             
  0001406b6412: lea      rcx, [rbp - 0x58]                           
  0001406b6416: mov      byte ptr [rbp - 0x35], r12b                 
  0001406b641a: call     0x14054daa0                                   ; FUN_14054daa0 (464B)
  0001406b641f: mov      edx, dword ptr [rdi]                        
  0001406b6421: mov      ecx, r12d                                   
  0001406b6424: mov      eax, r12d                                   
  0001406b6427: mov      dword ptr [rsp + 0x5c], ecx                 
  0001406b642b: mov      dword ptr [rsp + 0x68], eax                 
  0001406b642f: mov      dword ptr [rsp + 0x50], edx                 
  0001406b6433: test     edx, edx                                    
  0001406b6435: je       0x1406b6c94                                 
  0001406b643b: mov      dword ptr [rsp + 0x6c], ebx                 
  0001406b643f: mov      r14, qword ptr [rdi + 0x10]                 
  0001406b6443: mov      r9d, 8                                      
  0001406b6449: mov      r14, qword ptr [r14 + rax*8]                
  0001406b644d: test     r14, r14                                    
  0001406b6450: je       0x1406b6c7e                                 
  0001406b6456: test     r15, r15                                    
  0001406b6459: je       0x1406b64be                                 
  0001406b645b: movzx    ecx, byte ptr [r14 + 0x32]                  
  0001406b6460: and      cl, 4                                       
  0001406b6463: test     byte ptr [r14 + 0x31], 0x30                 
  0001406b6468: je       0x1406b6494                                 
  0001406b646a: test     cl, cl                                      
  0001406b646c: mov      eax, 0x10                                   
  0001406b6471: cmove    eax, r9d                                    
  0001406b6475: mov      rax, qword ptr [rax + r14]                  
  0001406b6479: mov      rcx, rax                                    
  0001406b647c: shl      rax, 5                                      
  0001406b6480: shr      rcx, 0x3b                                   
  0001406b6484: mov      rax, qword ptr [rax + 0x18]                 
  0001406b6488: mov      rax, qword ptr [rax + rcx*8]                
  0001406b648c: add      rax, 0x25c                                  
  0001406b6492: jmp      0x1406b64ce                                 
  0001406b6494: lea      rax, [r14 + 0x10]                           
  0001406b6498: test     cl, cl                                      
  0001406b649a: jne      0x1406b64a0                                 
  0001406b649c: lea      rax, [r14 + 8]                              
  0001406b64a0: mov      rax, qword ptr [rax]                        
  0001406b64a3: mov      rcx, rax                                    
  0001406b64a6: shl      rax, 5                                      
  0001406b64aa: shr      rcx, 0x3b                                   
  0001406b64ae: mov      rax, qword ptr [rax + 0x18]                 
  0001406b64b2: mov      rax, qword ptr [rax + rcx*8]                
  0001406b64b6: add      rax, 0x258                                  
  0001406b64bc: jmp      0x1406b64ce                                 
  0001406b64be: lea      rdx, [rbp - 0x68]                           
  0001406b64c2: mov      rcx, r14                                    
  0001406b64c5: call     0x14057c630                                   ; FUN_14057c630 (239B)
  0001406b64ca: mov      edx, dword ptr [rsp + 0x50]                 
  0001406b64ce: mov      edi, dword ptr [rax]                        
  0001406b64d0: sub      edi, 0x100                                  
  0001406b64d6: test     edi, edi                                    
  0001406b64d8: jle      0x1406b6c77                                 
  0001406b64de: mov      eax, dword ptr [rip + 0x38d8fbc]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001406b64e4: lea      rbx, [r14 + 0x110]                          
  0001406b64eb: mov      qword ptr [rsp + 0x40], 0                   
  0001406b64f4: lea      rdx, [rip - 0x6b64fb]                         ; 0x140000000 
  0001406b64fb: cmp      eax, 0xf                                    
  0001406b64fe: ja       0x1406b661a                                 
  0001406b6504: mov      ecx, dword ptr [rdx + rax*4 + 0x6b6cc8]     
  0001406b650b: add      rcx, rdx                                    
  0001406b650e: jmp      rcx                                         
  0001406b6510: mov      rdx, rbx                                    
  0001406b6513: lea      rcx, [rsp + 0x40]                           
  0001406b6518: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001406b6522: mov      rdx, rbx                                    
  0001406b6525: lea      rcx, [rsp + 0x40]                           
  0001406b652a: ... [16-way coord transform switch -> 0x1401adf20] ...
  0001406b6534: mov      rdx, rbx                                    
  0001406b6537: lea      rcx, [rsp + 0x40]                           
  0001406b653c: ... [16-way coord transform switch -> 0x1401adfd0] ...
  0001406b6546: mov      rdx, rbx                                    
  0001406b6549: lea      rcx, [rsp + 0x40]                           
  0001406b654e: ... [16-way coord transform switch -> 0x1401ae090] ...
  0001406b6558: mov      rdx, rbx                                    
  0001406b655b: lea      rcx, [rsp + 0x40]                           
  0001406b6560: ... [16-way coord transform switch -> 0x1401ae140] ...
  0001406b656a: mov      rdx, rbx                                    
  0001406b656d: lea      rcx, [rsp + 0x40]                           
  0001406b6572: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  0001406b657c: mov      rdx, rbx                                    
  0001406b657f: lea      rcx, [rsp + 0x40]                           
  0001406b6584: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  0001406b658e: mov      rdx, rbx                                    
  0001406b6591: lea      rcx, [rsp + 0x40]                           
  0001406b6596: ... [16-way coord transform switch -> 0x1401ae360] ...
  0001406b659d: mov      rdx, rbx                                    
  0001406b65a0: lea      rcx, [rsp + 0x40]                           
  0001406b65a5: ... [16-way coord transform switch -> 0x1401ae420] ...
  0001406b65ac: mov      rdx, rbx                                    
  0001406b65af: lea      rcx, [rsp + 0x40]                           
  0001406b65b4: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  0001406b65bb: mov      rdx, rbx                                    
  0001406b65be: lea      rcx, [rsp + 0x40]                           
  0001406b65c3: ... [16-way coord transform switch -> 0x1401ae590] ...
  0001406b65ca: mov      rdx, rbx                                    
  0001406b65cd: lea      rcx, [rsp + 0x40]                           
  0001406b65d2: ... [16-way coord transform switch -> 0x1401ae630] ...
  0001406b65d9: mov      rdx, rbx                                    
  0001406b65dc: lea      rcx, [rsp + 0x40]                           
  0001406b65e1: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  0001406b65e8: mov      rdx, rbx                                    
  0001406b65eb: lea      rcx, [rsp + 0x40]                           
  0001406b65f0: ... [16-way coord transform switch -> 0x1401ae780] ...
  0001406b65f7: mov      rdx, rbx                                    
  0001406b65fa: lea      rcx, [rsp + 0x40]                           
  0001406b65ff: ... [16-way coord transform switch -> 0x1401ae830] ...
  0001406b6606: mov      rdx, rbx                                    
  0001406b6609: lea      rcx, [rsp + 0x40]                           
  0001406b660e: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  0001406b6613: lea      rdx, [rip - 0x6b661a]                         ; 0x140000000 
  0001406b661a: mov      eax, dword ptr [rsp + 0x40]                 
  0001406b661e: sub      eax, dword ptr [r13]                        
  0001406b6622: mov      ecx, dword ptr [rsp + 0x44]                 
  0001406b6626: sub      ecx, dword ptr [r13 + 4]                    
  0001406b662a: mov      dword ptr [rsp + 0x60], eax                 
  0001406b662e: mov      dword ptr [rsp + 0x64], ecx                 
  0001406b6632: test     r15, r15                                    
  0001406b6635: je       0x1406b6785                                 
  0001406b663b: mov      eax, dword ptr [rip + 0x38d8e5f]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001406b6641: mov      qword ptr [rsp + 0x48], 0                   
  0001406b664a: cmp      eax, 0xf                                    
  0001406b664d: ja       0x1406b6762                                 
  0001406b6653: mov      ecx, dword ptr [rdx + rax*4 + 0x6b6d08]     
  0001406b665a: add      rcx, rdx                                    
  0001406b665d: jmp      rcx                                         
  0001406b665f: mov      rdx, rbx                                    
  0001406b6662: lea      rcx, [rsp + 0x48]                           
  0001406b6667: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001406b6671: mov      rdx, rbx                                    
  0001406b6674: lea      rcx, [rsp + 0x48]                           
  0001406b6679: ... [16-way coord transform switch -> 0x1401adf20] ...
  0001406b6683: mov      rdx, rbx                                    
  0001406b6686: lea      rcx, [rsp + 0x48]                           
  0001406b668b: ... [16-way coord transform switch -> 0x1401adfd0] ...
  0001406b6695: mov      rdx, rbx                                    
  0001406b6698: lea      rcx, [rsp + 0x48]                           
  0001406b669d: ... [16-way coord transform switch -> 0x1401ae090] ...
  0001406b66a7: mov      rdx, rbx                                    
  0001406b66aa: lea      rcx, [rsp + 0x48]                           
  0001406b66af: ... [16-way coord transform switch -> 0x1401ae140] ...
  0001406b66b9: mov      rdx, rbx                                    
  0001406b66bc: lea      rcx, [rsp + 0x48]                           
  0001406b66c1: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  0001406b66cb: mov      rdx, rbx                                    
  0001406b66ce: lea      rcx, [rsp + 0x48]                           
  0001406b66d3: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  0001406b66dd: mov      rdx, rbx                                    
  0001406b66e0: lea      rcx, [rsp + 0x48]                           
  0001406b66e5: ... [16-way coord transform switch -> 0x1401ae360] ...
  0001406b66ec: mov      rdx, rbx                                    
  0001406b66ef: lea      rcx, [rsp + 0x48]                           
  0001406b66f4: ... [16-way coord transform switch -> 0x1401ae420] ...
  0001406b66fb: mov      rdx, rbx                                    
  0001406b66fe: lea      rcx, [rsp + 0x48]                           
  0001406b6703: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  0001406b670a: mov      rdx, rbx                                    
  0001406b670d: lea      rcx, [rsp + 0x48]                           
  0001406b6712: ... [16-way coord transform switch -> 0x1401ae590] ...
  0001406b6719: mov      rdx, rbx                                    
  0001406b671c: lea      rcx, [rsp + 0x48]                           
  0001406b6721: ... [16-way coord transform switch -> 0x1401ae630] ...
  0001406b6728: mov      rdx, rbx                                    
  0001406b672b: lea      rcx, [rsp + 0x48]                           
  0001406b6730: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  0001406b6737: mov      rdx, rbx                                    
  0001406b673a: lea      rcx, [rsp + 0x48]                           
  0001406b673f: ... [16-way coord transform switch -> 0x1401ae780] ...
  0001406b6746: mov      rdx, rbx                                    
  0001406b6749: lea      rcx, [rsp + 0x48]                           
  0001406b674e: ... [16-way coord transform switch -> 0x1401ae830] ...
  0001406b6755: mov      rdx, rbx                                    
  0001406b6758: lea      rcx, [rsp + 0x48]                           
  0001406b675d: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  0001406b6762: lea      rcx, [r15 + 0x409c]                         
  0001406b6769: mov      r9d, edi                                    
  0001406b676c: lea      r8, [rsp + 0x48]                            
  0001406b6771: mov      rdx, r13                                    
  0001406b6774: call     0x1406bbd10                                   ; FUN_1406bbd10 (390B)
  0001406b6779: test     al, al                                      
  0001406b677b: je       0x1406b6c73                                 
  0001406b6781: add      edi, esi                                    
  0001406b6783: jmp      0x1406b67a7                                 
  0001406b6785: movsxd   rdx, ecx                                    
  0001406b6788: add      edi, esi                                    
  0001406b678a: imul     rdx, rdx                                    
  0001406b678e: cdqe                                                 
  0001406b6790: imul     rax, rax                                    
  0001406b6794: movsxd   rcx, edi                                    
  0001406b6797: imul     rcx, rcx                                    
  0001406b679b: add      rdx, rax                                    
  0001406b679e: cmp      rdx, rcx                                    
  0001406b67a1: jae      0x1406b6c73                                 
  0001406b67a7: mov      rdx, qword ptr [r14 + 0x68]                 
  0001406b67ab: and      rdx, 0xfffffffffffffffc                     
  0001406b67af: je       0x1406b6cc0                                 
  0001406b67b5: movzx    r8d, byte ptr [rdx + 0x32]                  
  0001406b67ba: cmp      r8b, byte ptr [rdx + 0x33]                  
  0001406b67be: jae      0x1406b6cc0                                 
  0001406b67c4: mov      eax, dword ptr [rdx + 0x20]                 
  0001406b67c7: bt       eax, r8d                                    
  0001406b67cb: jae      0x1406b6cc0                                 
  0001406b67d1: mov      eax, dword ptr [rdx + r8*8 + 0x38]          
  0001406b67d6: lea      rcx, [rdx + r8*8]                           
  0001406b67da: not      eax                                         
  0001406b67dc: add      eax, dword ptr [rip + 0x37f6b22]              ; 0x143ead304 DAT_143ead304 (.bss)
  0001406b67e2: mov      dword ptr [rbp - 0x78], eax                 
  0001406b67e5: mov      eax, dword ptr [rcx + 0x3c]                 
  0001406b67e8: sub      eax, dword ptr [rip + 0x37f5032]              ; 0x143eab820 DAT_143eab820 (.bss)
  0001406b67ee: sub      eax, 0x316af845                             
  0001406b67f3: mov      dword ptr [rbp - 0x74], eax                 
  0001406b67f6: mov      r12, qword ptr [rbp - 0x78]                 
  0001406b67fa: test     r12, r12                                    
  0001406b67fd: je       0x1406b6cc0                                 
  0001406b6803: mov      rcx, r14                                    
  0001406b6806: call     0x140724940                                 
  0001406b680b: test     al, al                                      
  0001406b680d: jne      0x1406b6cc0                                 
  0001406b6813: movzx    eax, byte ptr [rbp + 0xc0]                  
  0001406b681a: movzx    ecx, byte ptr [r14 + 0x44]                  
  0001406b681f: movzx    edx, al                                     
  0001406b6822: mov      byte ptr [rsp + 0x30], al                   
  0001406b6826: cmp      al, cl                                      
  0001406b6828: je       0x1406b685a                                 
  0001406b682a: lea      r8, [rip - 0x6b6831]                          ; 0x140000000 
  0001406b6831: mov      eax, dword ptr [r8 + rcx*4 + 0x40466e0]     
  0001406b6839: mov      r8d, dword ptr [rsp + 0x6c]                 
  0001406b683e: bt       eax, r8d                                    
  0001406b6842: jae      0x1406b684d                                 
  0001406b6844: movzx    edx, cl                                     
  0001406b6847: mov      byte ptr [rsp + 0x30], cl                   
  0001406b684b: jmp      0x1406b685a                                 
  0001406b684d: cmp      byte ptr [rbp + 0xc8], 0                    
  0001406b6854: jne      0x1406b6cc0                                 
  0001406b685a: mov      r9b, 1                                      
  0001406b685d: mov      byte ptr [rsp + 0x20], 1                    
  0001406b6862: xor      r8d, r8d                                    
  0001406b6865: mov      rcx, r14                                    
  0001406b6868: call     0x140781550                                   ; FUN_140781550 (680B)
  0001406b686d: test     al, al                                      
  0001406b686f: je       0x1406b6cc0                                 
  0001406b6875: inc      dword ptr [rsp + 0x5c]                      
  0001406b6879: mov      rax, qword ptr [r14 + 0x20]                 
  0001406b687d: test     rax, rax                                    
  0001406b6880: je       0x1406b68c9                                 
  0001406b6882: mov      r15, qword ptr [rax]                        
  0001406b6885: mov      eax, 0                                      
  0001406b688a: and      r15, 0xfffffffffffffffe                     
  0001406b688e: lea      r15, [r15 - 8]                              
  0001406b6892: cmove    r15, rax                                    
  0001406b6896: test     r15, r15                                    
  0001406b6899: je       0x1406b68c9                                 
  0001406b689b: mov      rax, qword ptr [r15]                        
  0001406b689e: mov      rcx, r15                                    
  0001406b68a1: call     qword ptr [rax + 0x48]                      
  0001406b68a4: cmp      eax, 1                                      
  0001406b68a7: jg       0x1406b68c9                                 
  0001406b68a9: lea      rdx, [r15 + 0x40]                           
  0001406b68ad: mov      rcx, r12                                    
  0001406b68b0: call     0x140763a20                                   ; FUN_140763a20 (111B)
  0001406b68b5: test     al, al                                      
  0001406b68b7: je       0x1406b68c9                                 
  0001406b68b9: movzx    eax, byte ptr [r15 + 0x70]                  
  0001406b68be: shr      al, 4                                       
  0001406b68c1: test     al, 1                                       
  0001406b68c3: jne      0x1406b6c69                                 
  0001406b68c9: mov      eax, dword ptr [rip + 0x38d8bd1]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001406b68cf: xor      r15d, r15d                                  
  0001406b68d2: mov      qword ptr [rsp + 0x38], r15                 
  0001406b68d7: cmp      eax, 0xf                                    
  0001406b68da: ja       0x1406b69f6                                 
  0001406b68e0: lea      rdx, [rip - 0x6b68e7]                         ; 0x140000000 
  0001406b68e7: mov      ecx, dword ptr [rdx + rax*4 + 0x6b6d48]     
  0001406b68ee: add      rcx, rdx                                    
  0001406b68f1: jmp      rcx                                         
  0001406b68f3: mov      rdx, rbx                                    
  0001406b68f6: lea      rcx, [rsp + 0x38]                           
  0001406b68fb: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001406b6905: mov      rdx, rbx                                    
  0001406b6908: lea      rcx, [rsp + 0x38]                           
  0001406b690d: ... [16-way coord transform switch -> 0x1401adf20] ...
  0001406b6917: mov      rdx, rbx                                    
  0001406b691a: lea      rcx, [rsp + 0x38]                           
  0001406b691f: ... [16-way coord transform switch -> 0x1401adfd0] ...
  0001406b6929: mov      rdx, rbx                                    
  0001406b692c: lea      rcx, [rsp + 0x38]                           
  0001406b6931: ... [16-way coord transform switch -> 0x1401ae090] ...
  0001406b693b: mov      rdx, rbx                                    
  0001406b693e: lea      rcx, [rsp + 0x38]                           
  0001406b6943: ... [16-way coord transform switch -> 0x1401ae140] ...
  0001406b694d: mov      rdx, rbx                                    
  0001406b6950: lea      rcx, [rsp + 0x38]                           
  0001406b6955: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  0001406b695f: mov      rdx, rbx                                    
  0001406b6962: lea      rcx, [rsp + 0x38]                           
  0001406b6967: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  0001406b6971: mov      rdx, rbx                                    
  0001406b6974: lea      rcx, [rsp + 0x38]                           
  0001406b6979: ... [16-way coord transform switch -> 0x1401ae360] ...
  0001406b6980: mov      rdx, rbx                                    
  0001406b6983: lea      rcx, [rsp + 0x38]                           
  0001406b6988: ... [16-way coord transform switch -> 0x1401ae420] ...
  0001406b698f: mov      rdx, rbx                                    
  0001406b6992: lea      rcx, [rsp + 0x38]                           
  0001406b6997: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  0001406b699e: mov      rdx, rbx                                    
  0001406b69a1: lea      rcx, [rsp + 0x38]                           
  0001406b69a6: ... [16-way coord transform switch -> 0x1401ae590] ...
  0001406b69ad: mov      rdx, rbx                                    
  0001406b69b0: lea      rcx, [rsp + 0x38]                           
  0001406b69b5: ... [16-way coord transform switch -> 0x1401ae630] ...
  0001406b69bc: mov      rdx, rbx                                    
  0001406b69bf: lea      rcx, [rsp + 0x38]                           
  0001406b69c4: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  0001406b69cb: mov      rdx, rbx                                    
  0001406b69ce: lea      rcx, [rsp + 0x38]                           
  0001406b69d3: ... [16-way coord transform switch -> 0x1401ae780] ...
  0001406b69da: mov      rdx, rbx                                    
  0001406b69dd: lea      rcx, [rsp + 0x38]                           
  0001406b69e2: ... [16-way coord transform switch -> 0x1401ae830] ...
  0001406b69e9: mov      rdx, rbx                                    
  0001406b69ec: lea      rcx, [rsp + 0x38]                           
  0001406b69f1: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  0001406b69f6: mov      rbx, qword ptr [rip + 0x3b22b3b]              ; 0x1441d9538 DAT_1441d9538 (.bss)
  0001406b69fd: mov      rcx, rbx                                    
  0001406b6a00: call     0x140792790                                 
  0001406b6a05: lea      rdx, [rbp - 0x64]                           
  0001406b6a09: mov      rcx, r14                                    
  0001406b6a0c: mov      r15d, eax                                   
  0001406b6a0f: call     0x14057c630                                   ; FUN_14057c630 (239B)
  0001406b6a14: lea      r9, [rsp + 0x54]                            
  0001406b6a19: mov      r8, r13                                     
  0001406b6a1c: mov      edx, r15d                                   
  0001406b6a1f: mov      ecx, dword ptr [rax]                        
  0001406b6a21: lea      eax, [rdi + 0x4000]                         
  0001406b6a27: mov      dword ptr [rsp + 0x58], eax                 
  0001406b6a2b: add      ecx, 0x600                                  
  0001406b6a31: lea      rax, [rsp + 0x38]                           
  0001406b6a36: mov      dword ptr [rsp + 0x54], ecx                 
  0001406b6a3a: mov      qword ptr [rsp + 0x28], rax                 
  0001406b6a3f: mov      rcx, rbx                                    
  0001406b6a42: lea      rax, [rsp + 0x58]                           
  0001406b6a47: mov      qword ptr [rsp + 0x20], rax                 
  0001406b6a4c: call     0x140798120                                   ; FUN_140798120 (72B)
  0001406b6a51: test     al, al                                      
  0001406b6a53: jne      0x1406b6b9a                                 
  0001406b6a59: movzx    eax, byte ptr [r14 + 0x32]                  
  0001406b6a5e: and      al, 4                                       
  0001406b6a60: test     byte ptr [r14 + 0x31], 0x30                 
  0001406b6a65: je       0x1406b6a92                                 
  0001406b6a67: test     al, al                                      
  0001406b6a69: lea      rax, [r14 + 0x10]                           
  0001406b6a6d: jne      0x1406b6a73                                 
  0001406b6a6f: lea      rax, [r14 + 8]                              
  0001406b6a73: mov      rax, qword ptr [rax]                        
  0001406b6a76: mov      rcx, rax                                    
  0001406b6a79: shl      rax, 5                                      
  0001406b6a7d: shr      rcx, 0x3b                                   
  0001406b6a81: mov      rax, qword ptr [rax + 0x18]                 
  0001406b6a85: mov      rdx, qword ptr [rax + rcx*8]                
  0001406b6a89: add      rdx, 0x25c                                  
  0001406b6a90: jmp      0x1406b6abb                                 
  0001406b6a92: test     al, al                                      
  0001406b6a94: lea      rax, [r14 + 0x10]                           
  0001406b6a98: jne      0x1406b6a9e                                 
  0001406b6a9a: lea      rax, [r14 + 8]                              
  0001406b6a9e: mov      rax, qword ptr [rax]                        
  0001406b6aa1: mov      rdx, rax                                    
  0001406b6aa4: shl      rax, 5                                      
  0001406b6aa8: shr      rdx, 0x3b                                   
  0001406b6aac: mov      rax, qword ptr [rax + 0x18]                 
  0001406b6ab0: mov      rdx, qword ptr [rax + rdx*8]                
  0001406b6ab4: add      rdx, 0x258                                  
  0001406b6abb: mov      eax, dword ptr [rdx]                        
  0001406b6abd: lea      r9, [rsp + 0x54]                            
  0001406b6ac2: mov      dword ptr [rsp + 0x54], eax                 
  0001406b6ac6: mov      r8, r13                                     
  0001406b6ac9: lea      rax, [rsp + 0x38]                           
  0001406b6ace: mov      edx, r15d                                   
  0001406b6ad1: mov      qword ptr [rsp + 0x28], rax                 
  0001406b6ad6: mov      rcx, rbx                                    
  0001406b6ad9: lea      rax, [rsp + 0x58]                           
  0001406b6ade: mov      qword ptr [rsp + 0x20], rax                 
  0001406b6ae3: call     0x140798120                                   ; FUN_140798120 (72B)
  0001406b6ae8: test     al, al                                      
  0001406b6aea: jne      0x1406b6b9a                                 
  0001406b6af0: lea      rcx, [rsp + 0x60]                           
  0001406b6af5: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  0001406b6afa: test     eax, eax                                    
  0001406b6afc: jne      0x1406b6b56                                 
  0001406b6afe: mov      ebx, dword ptr [r14 + 0x84]                 
  0001406b6b05: mov      r15d, ebx                                   
  0001406b6b08: shl      r15d, 0x11                                  
  0001406b6b0c: mov      ecx, r15d                                   
  0001406b6b0f: call     0x1401d7030                                 
  0001406b6b14: sar      eax, 0x12                                   
  0001406b6b17: add      ebx, 0xffffe000                             
  0001406b6b1d: sar      r15d, 0x1f                                  
  0001406b6b21: xor      eax, r15d                                   
  0001406b6b24: shl      ebx, 0x11                                   
  0001406b6b27: sub      eax, r15d                                   
  0001406b6b2a: mov      ecx, ebx                                    
  0001406b6b2c: cdqe                                                 
  0001406b6b2e: shl      rax, 0xc                                    
  0001406b6b32: sar      rax, 0xc                                    
  0001406b6b36: mov      dword ptr [rsp + 0x60], eax                 
  0001406b6b3a: call     0x1401d7030                                 
  0001406b6b3f: sar      eax, 0x12                                   
  0001406b6b42: sar      ebx, 0x1f                                   
  0001406b6b45: xor      eax, ebx                                    
  0001406b6b47: sub      eax, ebx                                    
  0001406b6b49: movsxd   rdx, eax                                    
  0001406b6b4c: shl      rdx, 0xc                                    
  0001406b6b50: sar      rdx, 0xc                                    
  0001406b6b54: jmp      0x1406b6b5a                                 
  0001406b6b56: mov      edx, dword ptr [rsp + 0x64]                 
  0001406b6b5a: movsxd   rax, dword ptr [rsp + 0x58]                 
  0001406b6b5f: movsxd   rcx, dword ptr [rsp + 0x60]                 
  0001406b6b64: imul     rcx, rax                                    
  0001406b6b68: movsxd   rdx, edx                                    
  0001406b6b6b: sar      rcx, 0xc                                    
  0001406b6b6f: imul     rdx, rax                                    
  0001406b6b73: mov      dword ptr [rsp + 0x60], ecx                 
  0001406b6b77: add      ecx, dword ptr [r13]                        
  0001406b6b7b: mov      dword ptr [rbp - 0x70], ecx                 
  0001406b6b7e: mov      ecx, dword ptr [r13 + 4]                    
  0001406b6b82: sar      rdx, 0xc                                    
  0001406b6b86: add      ecx, edx                                    
  0001406b6b88: mov      dword ptr [rsp + 0x64], edx                 
  0001406b6b8c: mov      dword ptr [rbp - 0x6c], ecx                 
  0001406b6b8f: mov      rax, qword ptr [rbp - 0x70]                 
  0001406b6b93: mov      qword ptr [rsp + 0x38], rax                 
  0001406b6b98: jmp      0x1406b6b9f                                 
  0001406b6b9a: mov      rax, qword ptr [rsp + 0x38]                 
  0001406b6b9f: shr      rax, 0x20                                   
  0001406b6ba3: sub      eax, dword ptr [r13 + 4]                    
  0001406b6ba7: movsxd   rdx, eax                                    
  0001406b6baa: mov      eax, dword ptr [rsp + 0x38]                 
  0001406b6bae: sub      eax, dword ptr [r13]                        
  0001406b6bb2: movsxd   rcx, eax                                    
  0001406b6bb5: imul     rcx, rcx                                    
  0001406b6bb9: imul     rdx, rdx                                    
  0001406b6bbd: add      rcx, rdx                                    
  0001406b6bc0: call     0x1401d7160                                   ; FUN_1401d7160 (345B)
  0001406b6bc5: mov      ebx, eax                                    
  0001406b6bc7: lea      rdx, [rbp - 0x60]                           
  0001406b6bcb: mov      rcx, r14                                    
  0001406b6bce: sub      ebx, edi                                    
  0001406b6bd0: call     0x14057c630                                   ; FUN_14057c630 (239B)
  0001406b6bd5: mov      r14d, 0                                     
  0001406b6bdb: mov      edi, r14d                                   
  0001406b6bde: mov      ecx, dword ptr [rax]                        
  0001406b6be0: lea      ecx, [rcx*2 + 0x2000]                       
  0001406b6be7: sub      ebx, ecx                                    
  0001406b6be9: lea      rcx, [rbp - 0x30]                           
  0001406b6bed: cmovns   edi, ebx                                    
  0001406b6bf0: call     0x14238eb80                                   ; FUN_14238eb80 (153B)
  0001406b6bf5: movzx    r8d, byte ptr [rsp + 0x30]                  
  0001406b6bfb: lea      r9, [rsp + 0x38]                            
  0001406b6c00: lea      rdx, [rbp - 0x30]                           
  0001406b6c04: mov      dword ptr [rsp + 0x20], r14d                
  0001406b6c09: mov      rcx, r12                                    
  0001406b6c0c: call     0x140763800                                   ; FUN_140763800 (102B)
  0001406b6c11: or       dword ptr [rbp + 8], 0x1004                 
  0001406b6c18: lea      r8, [rbp - 0x30]                            
  0001406b6c1c: mov      rax, qword ptr [r12]                        
  0001406b6c20: lea      rdx, [rbp + 0x40]                           
  0001406b6c24: mov      rcx, r12                                    
  0001406b6c27: call     qword ptr [rax + 0xb8]                      
  0001406b6c2d: cmp      dword ptr [rbp + 0x40], r14d                
  0001406b6c31: jne      0x1406b6cb1                                 
  0001406b6c33: mov      eax, dword ptr [rip + 0x34ea3d7]              ; 0x143ba1010 DAT_143ba1010 (.data, init=0x50000)
  0001406b6c39: lea      r9, [rsp + 0x70]                            
  0001406b6c3e: mov      r8d, edi                                    
  0001406b6c41: mov      dword ptr [rsp + 0x70], eax                 
  0001406b6c45: lea      rdx, [rbp - 0x30]                           
  0001406b6c49: mov      dword ptr [rsp + 0x20], r14d                
  0001406b6c4e: mov      rcx, r12                                    
  0001406b6c51: call     0x140762ce0                                   ; FUN_140762ce0 (518B)
  0001406b6c56: test     al, al                                      
  0001406b6c58: je       0x1406b6cb1                                 
  0001406b6c5a: mov      rcx, qword ptr [rbp + 0x28]                 
  0001406b6c5e: test     rcx, rcx                                    
  0001406b6c61: je       0x1406b6c69                                 
  0001406b6c63: mov      rax, qword ptr [rcx]                        
  0001406b6c66: call     qword ptr [rax + 0x18]                      
  0001406b6c69: mov      r15, qword ptr [rbp + 0xb8]                 
  0001406b6c70: xor      r12d, r12d                                  
  0001406b6c73: mov      edx, dword ptr [rsp + 0x50]                 
  0001406b6c77: mov      rdi, qword ptr [rbp + 0xa0]                 
  0001406b6c7e: mov      eax, dword ptr [rsp + 0x68]                 
  0001406b6c82: inc      eax                                         
  0001406b6c84: mov      dword ptr [rsp + 0x68], eax                 
  0001406b6c88: cmp      eax, edx                                    
  0001406b6c8a: jb       0x1406b643f                                 
  0001406b6c90: mov      ecx, dword ptr [rsp + 0x5c]                 
  0001406b6c94: mov      eax, ecx                                    
  0001406b6c96: mov      rbx, qword ptr [rsp + 0x1a8]                
  0001406b6c9e: add      rsp, 0x160                                  
  0001406b6ca5: pop      r15                                         
  0001406b6ca7: pop      r14                                         
  0001406b6ca9: pop      r13                                         
  0001406b6cab: pop      r12                                         
  0001406b6cad: pop      rdi                                         
  0001406b6cae: pop      rsi                                         
  0001406b6caf: pop      rbp                                         
  0001406b6cb0: ret                                                  
  0001406b6cb1: mov      rcx, qword ptr [rbp + 0x28]                 
  0001406b6cb5: test     rcx, rcx                                    
  0001406b6cb8: je       0x1406b6cc0                                 
  0001406b6cba: mov      rax, qword ptr [rcx]                        
  0001406b6cbd: call     qword ptr [rax + 0x18]                      
  0001406b6cc0: mov      eax, 0xffffffff                             
  0001406b6cc5: jmp      0x1406b6c96                                 
  0001406b6cc7: nop                                                  
  0001406b6cc8: adc      byte ptr [rbp + 0x6b], ah                   
  0001406b6ccb: add      byte ptr [rdx], ah                          
  0001406b6ccd: imul     eax, dword ptr gs:[rax], 0x34               
  0001406b6cd1: imul     eax, dword ptr gs:[rax], 0x46               
  0001406b6cd5: imul     eax, dword ptr gs:[rax], 0x58               
  0001406b6cd9: imul     eax, dword ptr gs:[rax], 0x6a               
  0001406b6cdd: imul     eax, dword ptr gs:[rax], 0x7c               
  0001406b6ce1: imul     eax, dword ptr gs:[rax], -0x72              
  0001406b6ce5: imul     eax, dword ptr gs:[rax], -0x63              
  0001406b6ce9: imul     eax, dword ptr gs:[rax], -0x54              
  0001406b6ced: imul     eax, dword ptr gs:[rax], -0x45              
  0001406b6cf1: imul     eax, dword ptr gs:[rax], -0x36              
  0001406b6cf5: imul     eax, dword ptr gs:[rax], -0x27              
  0001406b6cf9: imul     eax, dword ptr gs:[rax], -0x18              
  0001406b6cfd: imul     eax, dword ptr gs:[rax], -9                 
  0001406b6d01: imul     eax, dword ptr gs:[rax], 6                  
  0001406b6d05: imul     ax, word ptr [rax], 0x5f                    
  0001406b6d09: imul     ax, word ptr [rax], 0x71                    
  0001406b6d0d: imul     ax, word ptr [rax], -0x7d                   
  0001406b6d11: imul     ax, word ptr [rax], -0x6b                   
  0001406b6d15: imul     ax, word ptr [rax], -0x59                   
  0001406b6d19: imul     ax, word ptr [rax], -0x47                   
  0001406b6d1d: imul     ax, word ptr [rax], -0x35                   
  0001406b6d21: imul     ax, word ptr [rax], -0x23                   
  0001406b6d25: imul     ax, word ptr [rax], -0x14                   
  0001406b6d29: imul     ax, word ptr [rax], -5                      
  0001406b6d2d: imul     ax, word ptr [rax], 0xa                     
  0001406b6d31: imul     eax, dword ptr [eax], 0x19                  
  0001406b6d35: imul     eax, dword ptr [eax], 0x28                  
  0001406b6d39: imul     eax, dword ptr [eax], 0x37                  
  0001406b6d3d: imul     eax, dword ptr [eax], 0x46                  
  0001406b6d41: imul     eax, dword ptr [eax], 0x55                  
  0001406b6d45: imul     eax, dword ptr [eax], -0xd                  
  0001406b6d49: push     0x6905006b                                  
  0001406b6d4e: imul     eax, dword ptr [rax], 0x17                  
  0001406b6d51: imul     ebp, dword ptr [rbx], 0x6b6929              
  0001406b6d58: cmp      ebp, dword ptr [rcx + 0x6b]                 
  0001406b6d5b: add      byte ptr [rbp + 0x69], cl                   
  0001406b6d5e: imul     eax, dword ptr [rax], 0x5f                  
  0001406b6d61: imul     ebp, dword ptr [rbx], 0x6b6971              
  0001406b6d68: sub      byte ptr [rcx + 0x6b], 0                    
