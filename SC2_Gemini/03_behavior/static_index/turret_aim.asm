
=== FUN_140818ccd @ 0x140818ccd [0x140818ccd..0x140818dc7, total=250B, showing=250B] ===
  000140818ccd: mov      qword ptr [rsp + 0xb8], rbx                 
  000140818cd5: xor      r8d, r8d                                    
  000140818cd8: lea      rbx, [rcx + 0x10]                           
  000140818cdc: mov      rdx, rsi                                    
  000140818cdf: mov      rcx, rbx                                    
  000140818ce2: call     0x14054d2c0                                   ; FUN_14054d2c0 (85B)
  000140818ce7: mov      rcx, qword ptr [rsp + 0xd0]                 
  000140818cef: movzx    r8d, al                                     
  000140818cf3: mov      byte ptr [rdi + 0x42], bpl                  
  000140818cf7: mov      rdx, qword ptr [rcx]                        
  000140818cfa: mov      qword ptr [rdi + 0x48], rdx                 
  000140818cfe: cmp      rsi, rbx                                    
  000140818d01: je       0x140818d3f                                 
  000140818d03: mov      ecx, dword ptr [rsi]                        
  000140818d05: mov      dword ptr [rbx], ecx                        
  000140818d07: mov      rcx, qword ptr [rsi + 8]                    
  000140818d0b: mov      qword ptr [rbx + 8], rcx                    
  000140818d0f: mov      eax, dword ptr [rsi + 0x10]                 
  000140818d12: mov      dword ptr [rbx + 0x10], eax                 
  000140818d15: mov      eax, dword ptr [rsi + 0x14]                 
  000140818d18: mov      dword ptr [rbx + 0x14], eax                 
  000140818d1b: mov      eax, dword ptr [rsi + 0x18]                 
  000140818d1e: mov      dword ptr [rbx + 0x18], eax                 
  000140818d21: movzx    eax, word ptr [rsi + 0x1c]                  
  000140818d25: mov      word ptr [rbx + 0x1c], ax                   
  000140818d29: movzx    eax, byte ptr [rsi + 0x1e]                  
  000140818d2d: mov      byte ptr [rbx + 0x1e], al                   
  000140818d30: movzx    eax, word ptr [rsi + 0x20]                  
  000140818d34: mov      word ptr [rbx + 0x20], ax                   
  000140818d38: movzx    eax, byte ptr [rsi + 0x22]                  
  000140818d3c: mov      byte ptr [rbx + 0x22], al                   
  000140818d3f: movzx    ecx, byte ptr [rdi + 0x40]                  
  000140818d43: mov      eax, ecx                                    
  000140818d45: and      ecx, 0xfffffffb                             
  000140818d48: or       eax, 4                                      
  000140818d4b: test     r14b, r14b                                  
  000140818d4e: cmovne   ecx, eax                                    
  000140818d51: movzx    edx, cl                                     
  000140818d54: mov      eax, edx                                    
  000140818d56: and      edx, 0xffffffef                             
  000140818d59: or       eax, 0x10                                   
  000140818d5c: cmp      byte ptr [rsp + 0xd8], 0                    
  000140818d64: cmovne   edx, eax                                    
  000140818d67: mov      byte ptr [rdi + 0x40], dl                   
  000140818d6a: test     r8b, r8b                                    
  000140818d6d: jne      0x140818dbf                                 
  000140818d6f: cmp      dword ptr [rsp + 0xe0], 0                   
  000140818d77: jne      0x140818dbf                                 
  000140818d79: lea      rdx, [rsp + 0xb0]                           
  000140818d81: mov      rcx, rdi                                    
  000140818d84: call     0x142389ab0                                   ; FUN_142389ab0 (59B)
  000140818d89: mov      rdx, rax                                    
  000140818d8c: lea      r9, [rip + 0x3c22d1d]                         ; 0x14443bab0 DAT_14443bab0 (.bss)
  000140818d93: mov      r8, rbx                                     
  000140818d96: lea      rcx, [rsp + 0x20]                           
  000140818d9b: call     0x141c88100                                   ; FUN_141c88100 (270B)
  000140818da0: mov      rcx, qword ptr [rdi + 8]                    
  000140818da4: lea      rdx, [rsp + 0x20]                           
  000140818da9: mov      rcx, qword ptr [rcx + 0x190]                
  000140818db0: call     0x141ccd450                                   ; FUN_141ccd450 (243B)
  000140818db5: lea      rcx, [rsp + 0x20]                           
  000140818dba: call     0x141c89410                                   ; FUN_141c89410 (81B)
  000140818dbf: mov      rbx, qword ptr [rsp + 0xb8]                 
