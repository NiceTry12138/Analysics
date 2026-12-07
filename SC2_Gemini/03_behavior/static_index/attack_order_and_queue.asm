
=== FUN_14074b030 @ 0x14074b030 [0x14074b030..0x14074b3c1, total=913B, showing=913B] ===
  00014074b030: mov      qword ptr [rsp + 0x10], rbx                 
  00014074b035: push     rbp                                         
  00014074b036: push     rsi                                         
  00014074b037: push     rdi                                         
  00014074b038: push     r12                                         
  00014074b03a: push     r13                                         
  00014074b03c: push     r14                                         
  00014074b03e: push     r15                                         
  00014074b040: lea      rbp, [rsp - 0x27]                           
  00014074b045: sub      rsp, 0x100                                  
  00014074b04c: mov      rax, qword ptr [rcx + 0x18]                 
  00014074b050: xor      r13d, r13d                                  
  00014074b053: mov      rsi, r9                                     
  00014074b056: mov      r15d, r8d                                   
  00014074b059: mov      r12d, edx                                   
  00014074b05c: mov      rdi, rcx                                    
  00014074b05f: mov      rax, qword ptr [rax + 0x20]                 
  00014074b063: test     rax, rax                                    
  00014074b066: je       0x14074b0c4                                 
  00014074b068: mov      rbx, qword ptr [rax]                        
  00014074b06b: and      rbx, 0xfffffffffffffffe                     
  00014074b06f: lea      rbx, [rbx - 8]                              
  00014074b073: cmove    rbx, r13                                    
  00014074b077: test     rbx, rbx                                    
  00014074b07a: je       0x14074b0c4                                 
  00014074b07c: mov      rax, qword ptr [rbx]                        
  00014074b07f: mov      rcx, rbx                                    
  00014074b082: call     qword ptr [rax]                             
  00014074b084: cmp      eax, 1                                      
  00014074b087: jne      0x14074b0c4                                 
  00014074b089: test     rsi, rsi                                    
  00014074b08c: je       0x14074b0ab                                 
  00014074b08e: movzx    eax, byte ptr [rbx + 0x70]                  
  00014074b092: lea      rcx, [rbx + 0x50]                           
  00014074b096: shr      al, 6                                       
  00014074b099: test     al, 1                                       
  00014074b09b: je       0x14074b0ab                                 
  00014074b09d: call     0x14054de10                                   ; FUN_14054de10 (103B)
  00014074b0a2: cmp      rsi, rax                                    
  00014074b0a5: je       0x14074b28d                                 
  00014074b0ab: movzx    eax, byte ptr [rbx + 0x70]                  
  00014074b0af: lea      rcx, [rbx + 0x50]                           
  00014074b0b3: shr      al, 6                                       
  00014074b0b6: test     al, 1                                       
  00014074b0b8: je       0x14074b0c7                                 
  00014074b0ba: call     0x14054de10                                   ; FUN_14054de10 (103B)
  00014074b0bf: mov      r14, rax                                    
  00014074b0c2: jmp      0x14074b0ca                                 
  00014074b0c4: mov      rbx, r13                                    
  00014074b0c7: mov      r14, r13                                    
  00014074b0ca: mov      rcx, qword ptr [rdi + 0x18]                 
  00014074b0ce: mov      edx, 0xfffff000                             
  00014074b0d3: add      rcx, 0x118                                  
  00014074b0da: mov      dword ptr [rsp + 0x48], 0x26                
  00014074b0e2: mov      byte ptr [rsp + 0x4c], r13b                 
  00014074b0e7: mov      r8d, r13d                                   
  00014074b0ea: mov      dword ptr [rsp + 0x50], r13d                
  00014074b0ef: mov      dword ptr [rsp + 0x54], edx                 
  00014074b0f3: test     byte ptr [rcx + 0xf], 0x20                  
  00014074b0f7: je       0x14074b10c                                 
  00014074b0f9: lea      rdx, [rsp + 0x48]                           
  00014074b0fe: call     0x14071bb70                                   ; FUN_14071bb70 (144B)
  00014074b103: mov      edx, dword ptr [rsp + 0x54]                 
  00014074b107: mov      r8d, dword ptr [rsp + 0x50]                 
  00014074b10c: mov      dword ptr [rsp + 0x58], r12d                
  00014074b111: mov      dword ptr [rbp - 0x7d], r15d                
  00014074b115: mov      qword ptr [rbp - 0x79], rsi                 
  00014074b119: mov      qword ptr [rbp - 0x71], r14                 
  00014074b11d: test     rbx, rbx                                    
  00014074b120: je       0x14074b12e                                 
  00014074b122: movsx    eax, byte ptr [rbx + 0xc8]                  
  00014074b129: mov      dword ptr [rbp - 0x69], eax                 
  00014074b12c: jmp      0x14074b135                                 
  00014074b12e: mov      dword ptr [rbp - 0x69], 5                   
  00014074b135: mov      rax, qword ptr [rdi + 0x20]                 
  00014074b139: shl      rax, 5                                      
  00014074b13d: movups   xmm0, xmmword ptr [rax + 0x198]             
  00014074b144: mov      dword ptr [rbp - 0x51], r8d                 
  00014074b148: mov      dword ptr [rbp - 0x4d], edx                 
  00014074b14b: movups   xmmword ptr [rbp - 0x65], xmm0              
  00014074b14f: cmp      r15d, 4                                     
  00014074b153: jne      0x14074b15e                                 
  00014074b155: mov      dword ptr [rbp - 0x55], 0x16b000            
  00014074b15c: jmp      0x14074b171                                 
  00014074b15e: mov      eax, dword ptr [rdi + 0x6c]                 
  00014074b161: mov      dword ptr [rbp - 0x55], eax                 
  00014074b164: test     r15d, r15d                                  
  00014074b167: jne      0x14074b171                                 
  00014074b169: test     edx, edx                                    
  00014074b16b: je       0x14074b28d                                 
  00014074b171: cmp      r12d, 1                                     
  00014074b175: jle      0x14074b213                                 
  00014074b17b: test     r14, r14                                    
  00014074b17e: jne      0x14074b213                                 
  00014074b184: mov      rcx, qword ptr [rdi + 0x18]                 
  00014074b188: mov      eax, 0x10                                   
  00014074b18d: mov      edx, 8                                      
  00014074b192: test     byte ptr [rcx + 0x32], 0x20                 
  00014074b196: cmove    eax, edx                                    
  00014074b199: mov      rax, qword ptr [rax + rcx]                  
  00014074b19d: shl      rax, 5                                      
  00014074b1a1: test     byte ptr [rax + 0xf0], 0x20                 
  00014074b1a8: je       0x14074b213                                 
  00014074b1aa: movzx    eax, byte ptr [rdi + 0xd8]                  
  00014074b1b1: shr      al, 5                                       
  00014074b1b4: test     al, 1                                       
  00014074b1b6: je       0x14074b213                                 
  00014074b1b8: movzx    edx, byte ptr [rcx + 0x44]                  
  00014074b1bc: xor      r8d, r8d                                    
  00014074b1bf: lea      rcx, [rdi + 0xb8]                           
  00014074b1c6: call     0x14054def0                                   ; FUN_14054def0 (47B)
  00014074b1cb: movzx    eax, byte ptr [rdi + 0xd8]                  
  00014074b1d2: shr      al, 6                                       
  00014074b1d5: test     al, 1                                       
  00014074b1d7: je       0x14074b213                                 
  00014074b1d9: lea      rcx, [rdi + 0xb8]                           
  00014074b1e0: call     0x14054de10                                   ; FUN_14054de10 (103B)
  00014074b1e5: mov      rsi, rax                                    
  00014074b1e8: test     rax, rax                                    
  00014074b1eb: je       0x14074b216                                 
  00014074b1ed: mov      rcx, qword ptr [rdi + 0x18]                 
  00014074b1f1: lea      r8, [rip + 0x3456aac]                         ; 0x143ba1ca4 DAT_143ba1ca4 (.data, init=0x3f8000000000000f)
  00014074b1f8: movzx    edx, byte ptr [rcx + 0x44]                  
  00014074b1fc: mov      rcx, rax                                    
  00014074b1ff: call     0x140587cd0                                   ; FUN_140587cd0 (54B)
  00014074b204: cmp      eax, 4                                      
  00014074b207: jne      0x14074b216                                 
  00014074b209: mov      qword ptr [rbp - 0x71], rsi                 
  00014074b20d: mov      dword ptr [rbp - 0x69], r13d                
  00014074b211: jmp      0x14074b216                                 
  00014074b213: mov      rsi, r13                                    
  00014074b216: lea      r8, [rbp + 0x67]                            
  00014074b21a: lea      rdx, [rsp + 0x58]                           
  00014074b21f: lea      rcx, [rdi + 0x90]                           
  00014074b226: call     0x140747950                                   ; FUN_140747950 (63B)
  00014074b22b: mov      edx, dword ptr [rdi + 0x10]                 
  00014074b22e: mov      r13, rax                                    
  00014074b231: mov      ecx, edx                                    
  00014074b233: shr      ecx, 8                                      
  00014074b236: not      cl                                          
  00014074b238: test     cl, 1                                       
  00014074b23b: je       0x14074b25f                                 
  00014074b23d: test     byte ptr [rdi + 0x98], 1                    
  00014074b244: jne      0x14074b250                                 
  00014074b246: cmp      qword ptr [rdi + 0x90], 0                   
  00014074b24e: je       0x14074b25f                                 
  00014074b250: bts      edx, 8                                      
  00014074b254: mov      rcx, rdi                                    
  00014074b257: mov      dword ptr [rdi + 0x10], edx                 
  00014074b25a: call     0x1405a4d80                                 
  00014074b25f: test     r13, r13                                    
  00014074b262: jne      0x14074b294                                 
  00014074b264: test     r15d, r15d                                  
  00014074b267: jne      0x14074b28d                                 
  00014074b269: test     rbx, rbx                                    
  00014074b26c: je       0x14074b28d                                 
  00014074b26e: cmp      byte ptr [rbx + 0x20], r15b                 
  00014074b272: jbe      0x14074b28d                                 
  00014074b274: lea      rcx, [rbx + 0x50]                           
  00014074b278: call     0x14074d240                                   ; FUN_14074d240 (44B)
  00014074b27d: test     al, al                                      
  00014074b27f: je       0x14074b28d                                 
  00014074b281: mov      rax, qword ptr [rbx]                        
  00014074b284: mov      rcx, rbx                                    
  00014074b287: call     qword ptr [rax + 0xc8]                      
  00014074b28d: xor      eax, eax                                    
  00014074b28f: jmp      0x14074b3a6                                 
  00014074b294: cmp      r13, r14                                    
  00014074b297: jne      0x14074b2aa                                 
  00014074b299: movzx    eax, byte ptr [rbp + 0x67]                  
  00014074b29d: mov      byte ptr [rbx + 0xc8], al                   
  00014074b2a3: xor      eax, eax                                    
  00014074b2a5: jmp      0x14074b3a6                                 
  00014074b2aa: movabs   rax, 0x8000000000000000                     
  00014074b2b4: lea      rcx, [rsp + 0x30]                           
  00014074b2b9: xor      ebx, ebx                                    
  00014074b2bb: mov      qword ptr [rsp + 0x28], rax                 
  00014074b2c0: mov      dword ptr [rsp + 0x20], ebx                 
  00014074b2c4: call     0x14054bfe0                                   ; FUN_14054bfe0 (512B)
  00014074b2c9: mov      rdx, r13                                    
  00014074b2cc: mov      word ptr [rsp + 0x3c], bx                   
  00014074b2d1: lea      rcx, [rsp + 0x20]                           
  00014074b2d6: mov      dword ptr [rsp + 0x3e], 0xf0010             
  00014074b2de: mov      byte ptr [rsp + 0x43], bl                   
  00014074b2e2: call     0x14054da80                                 
  00014074b2e7: mov      eax, 0xfffd                                 
  00014074b2ec: lea      rcx, [rbp - 0x49]                           
  00014074b2f0: and      word ptr [rsp + 0x40], ax                   
  00014074b2f5: call     0x14238eb80                                   ; FUN_14238eb80 (153B)
  00014074b2fa: lea      rdx, [rbp + 0x7f]                           
  00014074b2fe: lea      rcx, [rdi + 0x20]                           
  00014074b302: call     0x1423847a0                                   ; FUN_1423847a0 (59B)
  00014074b307: mov      rax, qword ptr [rbp + 0x7f]                 
  00014074b30b: mov      rcx, qword ptr [rdi + 0x18]                 
  00014074b30f: mov      qword ptr [rbp - 0x49], rax                 
  00014074b313: mov      byte ptr [rbp - 9], bl                      
  00014074b316: movzx    eax, byte ptr [rcx + 0x44]                  
  00014074b31a: mov      byte ptr [rbp - 7], al                      
  00014074b31d: mov      eax, dword ptr [rsp + 0x20]                 
  00014074b321: mov      dword ptr [rbp - 0x39], eax                 
  00014074b324: mov      rax, qword ptr [rsp + 0x28]                 
  00014074b329: mov      qword ptr [rbp - 0x31], rax                 
  00014074b32d: mov      eax, dword ptr [rsp + 0x30]                 
  00014074b331: mov      dword ptr [rbp - 0x29], eax                 
  00014074b334: mov      eax, dword ptr [rsp + 0x34]                 
  00014074b338: mov      dword ptr [rbp - 0x25], eax                 
  00014074b33b: mov      eax, dword ptr [rsp + 0x38]                 
  00014074b33f: mov      dword ptr [rbp - 0x21], eax                 
  00014074b342: movzx    eax, word ptr [rsp + 0x3c]                  
  00014074b347: mov      word ptr [rbp - 0x1d], ax                   
  00014074b34b: movzx    eax, byte ptr [rsp + 0x3e]                  
  00014074b350: mov      byte ptr [rbp - 0x1b], al                   
  00014074b353: movzx    eax, word ptr [rsp + 0x40]                  
  00014074b358: mov      word ptr [rbp - 0x19], ax                   
  00014074b35c: movzx    eax, byte ptr [rsp + 0x42]                  
  00014074b361: mov      byte ptr [rbp - 0x17], al                   
  00014074b364: mov      eax, dword ptr [rbp - 0x11]                 
  00014074b367: and      eax, 0xfffff9ff                             
  00014074b36c: mov      dword ptr [rbp - 0x11], eax                 
  00014074b36f: cmp      r13, rsi                                    
  00014074b372: jne      0x14074b37b                                 
  00014074b374: bts      eax, 8                                      
  00014074b378: mov      dword ptr [rbp - 0x11], eax                 
  00014074b37b: lea      r8, [rbp - 0x49]                            
  00014074b37f: mov      rdx, rdi                                    
  00014074b382: call     0x14074c3d0                                   ; FUN_14074c3d0 (47B)
  00014074b387: movzx    ecx, byte ptr [rbp + 0x67]                  
  00014074b38b: mov      rbx, rax                                    
  00014074b38e: mov      byte ptr [rax + 0xc8], cl                   
  00014074b394: mov      rcx, qword ptr [rbp + 0xf]                  
  00014074b398: test     rcx, rcx                                    
  00014074b39b: je       0x14074b3a3                                 
  00014074b39d: mov      rdx, qword ptr [rcx]                        
  00014074b3a0: call     qword ptr [rdx + 0x18]                      
  00014074b3a3: mov      rax, rbx                                    
  00014074b3a6: mov      rbx, qword ptr [rsp + 0x148]                
  00014074b3ae: add      rsp, 0x100                                  
  00014074b3b5: pop      r15                                         
  00014074b3b7: pop      r14                                         
  00014074b3b9: pop      r13                                         
  00014074b3bb: pop      r12                                         
  00014074b3bd: pop      rdi                                         
  00014074b3be: pop      rsi                                         
  00014074b3bf: pop      rbp                                         
  00014074b3c0: ret                                                  

=== FUN_14074c7f0 @ 0x14074c7f0 [0x14074c7f0..0x14074c95f, total=367B, showing=367B] ===
  00014074c7f0: push     rsi                                         
  00014074c7f2: push     rdi                                         
  00014074c7f3: push     r14                                         
  00014074c7f5: push     r15                                         
  00014074c7f7: sub      rsp, 0x48                                   
  00014074c7fb: mov      rax, qword ptr [rcx + 0x20]                 
  00014074c7ff: mov      rsi, r8                                     
  00014074c802: mov      r11, rax                                    
  00014074c805: mov      rdi, rdx                                    
  00014074c808: shl      rax, 5                                      
  00014074c80c: mov      r14, rcx                                    
  00014074c80f: shr      r11, 0x3b                                   
  00014074c813: mov      r10, qword ptr [rax + 0x18]                 
  00014074c817: mov      rax, qword ptr [r10 + r11*8]                
  00014074c81b: mov      r10d, dword ptr [rax + 0x18]                
  00014074c81f: mov      dword ptr [r9], r10d                        
  00014074c822: test     r10d, r10d                                  
  00014074c825: jne      0x14074c850                                 
  00014074c827: mov      dword ptr [rdx], 1                          
  00014074c82d: xor      ecx, ecx                                    
  00014074c82f: mov      rax, qword ptr [rip + 0x37a2a52]              ; 0x143eef288 DAT_143eef288 (.bss)
  00014074c836: mov      qword ptr [rdx + 8], rcx                    
  00014074c83a: mov      qword ptr [rdx + 0x10], rax                 
  00014074c83e: mov      rax, rdi                                    
  00014074c841: mov      qword ptr [rdx + 0x18], rcx                 
  00014074c845: add      rsp, 0x48                                   
  00014074c849: pop      r15                                         
  00014074c84b: pop      r14                                         
  00014074c84d: pop      rdi                                         
  00014074c84e: pop      rsi                                         
  00014074c84f: ret                                                  
  00014074c850: movzx    eax, byte ptr [r8 + 0x30]                   
  00014074c855: shr      al, 5                                       
  00014074c858: test     al, 1                                       
  00014074c85a: jne      0x14074c8a1                                 
  00014074c85c: movzx    eax, byte ptr [r8 + 0x38]                   
  00014074c861: not      al                                          
  00014074c863: test     al, 1                                       
  00014074c865: jne      0x14074c827                                 
  00014074c867: lea      rdx, [rsp + 0x70]                           
  00014074c86c: add      rcx, 0x20                                   
  00014074c870: call     0x1423847a0                                   ; FUN_1423847a0 (59B)
  00014074c875: mov      rax, qword ptr [rsp + 0x70]                 
  00014074c87a: mov      r8, rsi                                     
  00014074c87d: mov      qword ptr [rsi], rax                        
  00014074c880: mov      rdx, rdi                                    
  00014074c883: mov      byte ptr [rsi + 0x40], 0                    
  00014074c887: mov      rcx, r14                                    
  00014074c88a: mov      rax, qword ptr [r14]                        
  00014074c88d: call     qword ptr [rax + 0xb8]                      
  00014074c893: mov      rax, rdi                                    
  00014074c896: add      rsp, 0x48                                   
  00014074c89a: pop      r15                                         
  00014074c89c: pop      r14                                         
  00014074c89e: pop      rdi                                         
  00014074c89f: pop      rsi                                         
  00014074c8a0: ret                                                  
  00014074c8a1: mov      rcx, qword ptr [rcx + 0x20]                 
  00014074c8a5: lea      r9, [rsp + 0x70]                            
  00014074c8aa: mov      r8, qword ptr [r14 + 0x18]                  
  00014074c8ae: lea      rdx, [rsi + 0x10]                           
  00014074c8b2: movabs   rax, 0x3fffffffffffffff                     
  00014074c8bc: shl      rcx, 5                                      
  00014074c8c0: mov      qword ptr [rsp + 0x70], rax                 
  00014074c8c5: add      rcx, 0x1a8                                  
  00014074c8cc: lea      rax, [rip + 0x34553d1]                        ; 0x143ba1ca4 DAT_143ba1ca4 (.data, init=0x3f8000000000000f)
  00014074c8d3: mov      qword ptr [rsp + 0x40], rbp                 
  00014074c8d8: mov      qword ptr [rsp + 0x20], rax                 
  00014074c8dd: call     0x14054e7d0                                   ; FUN_14054e7d0 (34B)
  00014074c8e2: test     al, al                                      
  00014074c8e4: jne      0x14074c906                                 
  00014074c8e6: mov      dword ptr [rdi], 1                          
  00014074c8ec: xor      ecx, ecx                                    
  00014074c8ee: mov      rax, qword ptr [rip + 0x37a2993]              ; 0x143eef288 DAT_143eef288 (.bss)
  00014074c8f5: mov      qword ptr [rdi + 8], rcx                    
  00014074c8f9: mov      qword ptr [rdi + 0x10], rax                 
  00014074c8fd: mov      qword ptr [rdi + 0x18], rcx                 
  00014074c901: jmp      0x14074c9d0                                   ; FUN_14074c98b (88B)
  00014074c906: movabs   rax, 0x8000000000000000                     
  00014074c910: lea      rcx, [rsi + 0x10]                           
  00014074c914: mov      qword ptr [rsp + 0x88], rax                 
  00014074c91c: call     0x14054e410                                   ; FUN_14054e410 (43B)
  00014074c921: lea      rdx, [rsp + 0x30]                           
  00014074c926: mov      byte ptr [rsp + 0x70], al                   
  00014074c92a: lea      rcx, [rsi + 0x10]                           
  00014074c92e: call     0x14054de80                                   ; FUN_14054de80 (109B)
  00014074c933: mov      rdx, rax                                    
  00014074c936: lea      r8, [rsp + 0x70]                            
  00014074c93b: xor      r9d, r9d                                    
  00014074c93e: lea      rcx, [rsp + 0x88]                           
  00014074c946: call     0x142380c70                                   ; FUN_142380c70 (135B)
  00014074c94b: movabs   rax, 0x7ffffffffffffff                      
  00014074c955: test     qword ptr [rsp + 0x88], rax                 
  00014074c95d: je       0x14074c8e6                                 

=== FUN_14074c9f0 @ 0x14074c9f0 [0x14074c9f0..0x14074cb50, total=352B, showing=352B] ===
  00014074c9f0: mov      qword ptr [rsp + 0x18], rbx                 
  00014074c9f5: mov      qword ptr [rsp + 0x20], rsi                 
  00014074c9fa: push     rdi                                         
  00014074c9fb: sub      rsp, 0x20                                   
  00014074c9ff: mov      rdi, qword ptr [rcx + 0x38]                 
  00014074ca03: mov      rbx, rcx                                    
  00014074ca06: test     rdi, rdi                                    
  00014074ca09: je       0x14074cb1c                                 
  00014074ca0f: lea      rcx, [rdi + 0x20]                           
  00014074ca13: mov      edx, 6                                      
  00014074ca18: call     0x142384760                                 
  00014074ca1d: test     al, al                                      
  00014074ca1f: je       0x14074cb1c                                 
  00014074ca25: mov      eax, dword ptr [rbx + 0x78]                 
  00014074ca28: shr      eax, 8                                      
  00014074ca2b: test     al, 1                                       
  00014074ca2d: je       0x14074ca38                                 
  00014074ca2f: mov      rcx, qword ptr [rbx + 0x10]                 
  00014074ca33: call     0x1407202b0                                   ; FUN_1407202b0 (287B)
  00014074ca38: movzx    eax, byte ptr [rbx + 0x70]                  
  00014074ca3c: shr      al, 5                                       
  00014074ca3f: test     al, 1                                       
  00014074ca41: je       0x14074ca65                                 
  00014074ca43: movzx    eax, byte ptr [rbx + 0x1d]                  
  00014074ca47: shr      al, 5                                       
  00014074ca4a: not      al                                          
  00014074ca4c: test     al, 1                                       
  00014074ca4e: je       0x14074ca65                                 
  00014074ca50: mov      rcx, qword ptr [rbx + 0x10]                 
  00014074ca54: lea      rdx, [rbx + 0x50]                           
  00014074ca58: call     0x1408a4010                                   ; FUN_1408a4010 (10B)
  00014074ca5d: test     al, al                                      
  00014074ca5f: jne      0x14074cb11                                 
  00014074ca65: cmp      byte ptr [rbx + 0x20], 0                    
  00014074ca69: jbe      0x14074cac2                                 
  00014074ca6b: cmp      qword ptr [rdi + 0x18], 0                   
  00014074ca70: je       0x14074cac2                                 
  00014074ca72: movzx    eax, byte ptr [rbx + 0x70]                  
  00014074ca76: shr      al, 6                                       
  00014074ca79: test     al, 1                                       
  00014074ca7b: je       0x14074cac2                                 
  00014074ca7d: lea      rcx, [rbx + 0x50]                           
  00014074ca81: call     0x14054de10                                   ; FUN_14054de10 (103B)
  00014074ca86: test     rax, rax                                    
  00014074ca89: je       0x14074cac2                                 
  00014074ca8b: movzx    eax, byte ptr [rbx + 0x70]                  
  00014074ca8f: shr      al, 6                                       
  00014074ca92: test     al, 1                                       
  00014074ca94: je       0x14074caa1                                 
  00014074ca96: lea      rcx, [rbx + 0x50]                           
  00014074ca9a: call     0x14054de10                                   ; FUN_14054de10 (103B)
  00014074ca9f: jmp      0x14074caa3                                 
  00014074caa1: xor      eax, eax                                    
  00014074caa3: mov      eax, dword ptr [rax]                        
  00014074caa5: lea      rdx, [rsp + 0x30]                           
  00014074caaa: mov      dword ptr [rsp + 0x30], eax                 
  00014074caae: mov      rax, qword ptr [rdi + 0x18]                 
  00014074cab2: mov      ecx, dword ptr [rax]                        
  00014074cab4: mov      dword ptr [rsp + 0x38], ecx                 
  00014074cab8: lea      rcx, [rsp + 0x38]                           
  00014074cabd: call     0x140775460                                   ; FUN_140775460 (77B)
  00014074cac2: lea      rcx, [rdi + 0x90]                           
  00014074cac9: mov      rdx, rbx                                    
  00014074cacc: call     0x140749720                                   ; FUN_140749720 (54B)
  00014074cad1: mov      ecx, dword ptr [rdi + 0x10]                 
  00014074cad4: mov      eax, ecx                                    
  00014074cad6: shr      eax, 7                                      
  00014074cad9: not      al                                          
  00014074cadb: test     al, 1                                       
  00014074cadd: je       0x14074caee                                 
  00014074cadf: bts      ecx, 7                                      
  00014074cae3: mov      dword ptr [rdi + 0x10], ecx                 
  00014074cae6: mov      rcx, rdi                                    
  00014074cae9: call     0x1405a4d80                                 
  00014074caee: lea      r8, [rbx + 0x50]                            
  00014074caf2: mov      rcx, rdi                                    
  00014074caf5: lea      rdx, [rip + 0x3c1dbec]                        ; 0x14436a6e8 DAT_14436a6e8 (.bss)
  00014074cafc: call     0x1405a4b80                                   ; FUN_1405a4b80 (345B)
  00014074cb01: or       byte ptr [rbx + 0x1d], 0x10                 
  00014074cb05: mov      rcx, rbx                                    
  00014074cb08: call     0x14074de50                                   ; FUN_14074de50 (2480B)
  00014074cb0d: cmp      al, 1                                       
  00014074cb0f: jne      0x14074cb2e                                 
  00014074cb11: mov      rdx, rbx                                    
  00014074cb14: mov      rcx, rdi                                    
  00014074cb17: call     0x14074cbf0                                   ; FUN_14074cbf0 (39B)
  00014074cb1c: mov      al, 1                                       
  00014074cb1e: mov      rbx, qword ptr [rsp + 0x40]                 
  00014074cb23: mov      rsi, qword ptr [rsp + 0x48]                 
  00014074cb28: add      rsp, 0x20                                   
  00014074cb2c: pop      rdi                                         
  00014074cb2d: ret                                                  
  00014074cb2e: mov      rax, qword ptr [rdi]                        
  00014074cb31: lea      rdx, [rbx + 0x40]                           
  00014074cb35: mov      rcx, rdi                                    
  00014074cb38: call     qword ptr [rax + 0x158]                     
  00014074cb3e: mov      rbx, qword ptr [rsp + 0x40]                 
  00014074cb43: xor      al, al                                      
  00014074cb45: mov      rsi, qword ptr [rsp + 0x48]                 
  00014074cb4a: add      rsp, 0x20                                   
  00014074cb4e: pop      rdi                                         
  00014074cb4f: ret                                                  

=== 0x14074d230 [no .pdata, showing=64B] ===
  00014074d230: movzx    eax, byte ptr [rcx + 0x1d]                  
  00014074d234: shr      al, 1                                       
  00014074d236: and      al, 1                                       
  00014074d238: ret                                                  
  00014074d239: int3                                                 
  00014074d23a: int3                                                 
  00014074d23b: int3                                                 
  00014074d23c: int3                                                 
  00014074d23d: int3                                                 
  00014074d23e: int3                                                 
  00014074d23f: int3                                                 
  00014074d240: sub      rsp, 0x28                                   
  00014074d244: movzx    eax, byte ptr [rcx + 0x20]                  
  00014074d248: shr      al, 6                                       
  00014074d24b: test     al, 1                                       
  00014074d24d: je       0x14074d25f                                 
  00014074d24f: call     0x14054de10                                   ; FUN_14054de10 (103B)
  00014074d254: test     rax, rax                                    
  00014074d257: setne    al                                          
  00014074d25a: add      rsp, 0x28                                   
  00014074d25e: ret                                                  
  00014074d25f: xor      eax, eax                                    
  00014074d261: test     rax, rax                                    
  00014074d264: setne    al                                          
  00014074d267: add      rsp, 0x28                                   
  00014074d26b: ret                                                  
  00014074d26c: int3                                                 
  00014074d26d: int3                                                 
  00014074d26e: int3                                                 
  00014074d26f: int3                                                 

=== FUN_14074d330 @ 0x14074d330 [0x14074d330..0x14074d411, total=225B, showing=225B] ===
  00014074d330: mov      qword ptr [rsp + 0x10], rbx                 
  00014074d335: mov      qword ptr [rsp + 0x18], rsi                 
  00014074d33a: push     rdi                                         
  00014074d33b: sub      rsp, 0x30                                   
  00014074d33f: xor      esi, esi                                    
  00014074d341: mov      rbx, rcx                                    
  00014074d344: cmp      qword ptr [rcx + 0xc0], rsi                 
  00014074d34b: je       0x14074d368                                 
  00014074d34d: mov      qword ptr [rcx + 0xc0], rsi                 
  00014074d354: lea      rdx, [rcx + 0x40]                           
  00014074d358: mov      rcx, qword ptr [rcx + 0x10]                 
  00014074d35c: mov      rcx, qword ptr [rcx + 0x190]                
  00014074d363: call     0x141ccfa00                                   ; FUN_141ccfa00 (119B)
  00014074d368: movzx    eax, byte ptr [rbx + 0x1d]                  
  00014074d36c: test     al, 0x10                                    
  00014074d36e: je       0x14074d3aa                                 
  00014074d370: and      al, 0xef                                    
  00014074d372: mov      qword ptr [rsp + 0x40], rsi                 
  00014074d377: mov      byte ptr [rbx + 0x1d], al                   
  00014074d37a: lea      rdx, [rip + 0x3c1d397]                        ; 0x14436a718 DAT_14436a718 (.bss)
  00014074d381: mov      rcx, qword ptr [rbx + 0x38]                 
  00014074d385: lea      rax, [rsp + 0x40]                           
  00014074d38a: mov      r9d, esi                                    
  00014074d38d: mov      qword ptr [rsp + 0x20], rax                 
  00014074d392: xor      r8d, r8d                                    
  00014074d395: call     0x1405a4a80                                   ; FUN_1405a4a80 (244B)
  00014074d39a: mov      rcx, qword ptr [rsp + 0x40]                 
  00014074d39f: test     rcx, rcx                                    
  00014074d3a2: je       0x14074d3aa                                 
  00014074d3a4: mov      rax, qword ptr [rcx]                        
  00014074d3a7: call     qword ptr [rax + 0x18]                      
  00014074d3aa: mov      rdi, qword ptr [rbx + 0x38]                 
  00014074d3ae: test     rdi, rdi                                    
  00014074d3b1: je       0x14074d3ff                                 
  00014074d3b3: lea      rcx, [rdi + 0x20]                           
  00014074d3b7: mov      edx, 6                                      
  00014074d3bc: call     0x142384760                                 
  00014074d3c1: test     al, al                                      
  00014074d3c3: je       0x14074d3ff                                 
  00014074d3c5: lea      rcx, [rdi + 0x90]                           
  00014074d3cc: xor      edx, edx                                    
  00014074d3ce: call     0x140749720                                   ; FUN_140749720 (54B)
  00014074d3d3: mov      dword ptr [rdi + 0x6c], 0x16b000            
  00014074d3da: mov      rcx, qword ptr [rbx + 0x10]                 
  00014074d3de: call     0x14073cdf0                                 
  00014074d3e3: xor      al, al                                      
  00014074d3e5: mov      dword ptr [rbx + 0xa8], 0xffff0000          
  00014074d3ef: mov      rbx, qword ptr [rsp + 0x48]                 
  00014074d3f4: mov      rsi, qword ptr [rsp + 0x50]                 
  00014074d3f9: add      rsp, 0x30                                   
  00014074d3fd: pop      rdi                                         
  00014074d3fe: ret                                                  
  00014074d3ff: mov      rbx, qword ptr [rsp + 0x48]                 
  00014074d404: mov      al, 1                                       
  00014074d406: mov      rsi, qword ptr [rsp + 0x50]                 
  00014074d40b: add      rsp, 0x30                                   
  00014074d40f: pop      rdi                                         
  00014074d410: ret                                                  

=== FUN_14074d8a0 @ 0x14074d8a0 [0x14074d8a0..0x14074da01, total=353B, showing=353B] ===
  00014074d8a0: mov      qword ptr [rsp + 8], rbx                    
  00014074d8a5: mov      qword ptr [rsp + 0x10], rsi                 
  00014074d8aa: push     rdi                                         
  00014074d8ab: sub      rsp, 0x20                                   
  00014074d8af: mov      rbx, rcx                                    
  00014074d8b2: call     0x1405a51e0                                   ; FUN_1405a51e0 (23B)
  00014074d8b7: mov      rax, qword ptr [rbx + 0x18]                 
  00014074d8bb: xor      edi, edi                                    
  00014074d8bd: mov      rax, qword ptr [rax + 0x20]                 
  00014074d8c1: test     rax, rax                                    
  00014074d8c4: je       0x14074d8e7                                 
  00014074d8c6: mov      rsi, qword ptr [rax]                        
  00014074d8c9: and      rsi, 0xfffffffffffffffe                     
  00014074d8cd: lea      rsi, [rsi - 8]                              
  00014074d8d1: cmove    rsi, rdi                                    
  00014074d8d5: test     rsi, rsi                                    
  00014074d8d8: je       0x14074d8e7                                 
  00014074d8da: mov      rax, qword ptr [rsi]                        
  00014074d8dd: mov      rcx, rsi                                    
  00014074d8e0: call     qword ptr [rax]                             
  00014074d8e2: cmp      eax, 1                                      
  00014074d8e5: je       0x14074d90c                                 
  00014074d8e7: mov      ecx, dword ptr [rbx + 0x10]                 
  00014074d8ea: mov      eax, ecx                                    
  00014074d8ec: shr      eax, 7                                      
  00014074d8ef: test     al, 1                                       
  00014074d8f1: je       0x14074d902                                 
  00014074d8f3: btr      ecx, 7                                      
  00014074d8f7: mov      dword ptr [rbx + 0x10], ecx                 
  00014074d8fa: mov      rcx, rbx                                    
  00014074d8fd: call     0x1405a4df0                                 
  00014074d902: mov      dword ptr [rbx + 0x6c], 0x16b000            
  00014074d909: mov      rsi, rdi                                    
  00014074d90c: lea      rdi, [rbx + 0x90]                           
  00014074d913: mov      rdx, rsi                                    
  00014074d916: mov      rcx, rdi                                    
  00014074d919: call     0x140749720                                   ; FUN_140749720 (54B)
  00014074d91e: cmp      qword ptr [rdi], 0                          
  00014074d922: je       0x14074d930                                 
  00014074d924: mov      rcx, rdi                                    
  00014074d927: call     0x140749db0                                   ; FUN_140749db0 (523B)
  00014074d92c: test     al, al                                      
  00014074d92e: je       0x14074d95f                                 
  00014074d930: mov      rax, qword ptr [rbx + 0x18]                 
  00014074d934: mov      rcx, qword ptr [rax + 0x28]                 
  00014074d938: shr      rcx, 0x2d                                   
  00014074d93c: test     cl, 1                                       
  00014074d93f: jne      0x14074d95f                                 
  00014074d941: mov      rcx, rbx                                    
  00014074d944: call     0x14074ce40                                   ; FUN_14074ce40 (88B)
  00014074d949: movzx    ecx, byte ptr [rdi + 8]                     
  00014074d94d: not      cl                                          
  00014074d94f: test     cl, 1                                       
  00014074d952: jne      0x14074d95f                                 
  00014074d954: mov      rdx, rax                                    
  00014074d957: mov      rcx, rdi                                    
  00014074d95a: call     0x1407493d0                                   ; FUN_1407493d0 (655B)
  00014074d95f: test     byte ptr [rdi + 8], 1                       
  00014074d963: jne      0x14074d96f                                 
  00014074d965: cmp      qword ptr [rdi], 0                          
  00014074d969: jne      0x14074d96f                                 
  00014074d96b: xor      dl, dl                                      
  00014074d96d: jmp      0x14074d971                                 
  00014074d96f: mov      dl, 1                                       
  00014074d971: mov      ecx, dword ptr [rbx + 0x10]                 
  00014074d974: mov      eax, ecx                                    
  00014074d976: shr      eax, 8                                      
  00014074d979: and      al, 1                                       
  00014074d97b: cmp      dl, al                                      
  00014074d97d: je       0x14074d9a3                                 
  00014074d97f: test     dl, dl                                      
  00014074d981: je       0x14074d994                                 
  00014074d983: bts      ecx, 8                                      
  00014074d987: mov      dword ptr [rbx + 0x10], ecx                 
  00014074d98a: mov      rcx, rbx                                    
  00014074d98d: call     0x1405a4d80                                 
  00014074d992: jmp      0x14074d9a3                                 
  00014074d994: btr      ecx, 8                                      
  00014074d998: mov      dword ptr [rbx + 0x10], ecx                 
  00014074d99b: mov      rcx, rbx                                    
  00014074d99e: call     0x1405a4df0                                 
  00014074d9a3: mov      ecx, dword ptr [rbx + 0x10]                 
  00014074d9a6: mov      eax, ecx                                    
  00014074d9a8: shr      eax, 9                                      
  00014074d9ab: test     al, 1                                       
  00014074d9ad: je       0x14074d9c9                                 
  00014074d9af: btr      ecx, 9                                      
  00014074d9b3: mov      dword ptr [rbx + 0x10], ecx                 
  00014074d9b6: mov      rcx, rbx                                    
  00014074d9b9: call     0x1405a4df0                                 
  00014074d9be: mov      rcx, rdi                                    
  00014074d9c1: call     0x140748b00                                   ; FUN_140748b00 (28B)
  00014074d9c6: mov      ecx, dword ptr [rbx + 0x10]                 
  00014074d9c9: mov      eax, ecx                                    
  00014074d9cb: shr      eax, 0xa                                    
  00014074d9ce: test     al, 1                                       
  00014074d9d0: je       0x14074d9f1                                 
  00014074d9d2: btr      ecx, 0xa                                    
  00014074d9d6: mov      dword ptr [rbx + 0x10], ecx                 
  00014074d9d9: mov      rcx, rbx                                    
  00014074d9dc: call     0x1405a4df0                                 
  00014074d9e1: mov      rcx, rdi                                    
  00014074d9e4: call     0x1407486a0                                   ; FUN_1407486a0 (23B)
  00014074d9e9: mov      rcx, rdi                                    
  00014074d9ec: call     0x140748b00                                   ; FUN_140748b00 (28B)
  00014074d9f1: mov      rbx, qword ptr [rsp + 0x30]                 
  00014074d9f6: mov      rsi, qword ptr [rsp + 0x38]                 
  00014074d9fb: add      rsp, 0x20                                   
  00014074d9ff: pop      rdi                                         
  00014074da00: ret                                                  

=== FUN_140741a00 @ 0x140741a00 [0x140741a00..0x140741a66, total=102B, showing=102B] ===
  000140741a00: mov      qword ptr [rsp + 8], rbx                    
  000140741a05: push     rdi                                         
  000140741a06: sub      rsp, 0x20                                   
  000140741a0a: mov      rbx, qword ptr [rcx + 0x20]                 
  000140741a0e: mov      rdi, rcx                                    
  000140741a11: test     rbx, rbx                                    
  000140741a14: je       0x140741a5b                                 
  000140741a16: mov      rbx, qword ptr [rbx]                        
  000140741a19: and      rbx, 0xfffffffffffffffe                     
  000140741a1d: je       0x140741a5b                                 
  000140741a1f: nop                                                  
  000140741a20: mov      rax, qword ptr [rbx + 8]                    
  000140741a24: lea      rcx, [rbx - 8]                              
  000140741a28: mov      r8, qword ptr [rcx]                         
  000140741a2b: movzx    edx, byte ptr [rax + 0x44]                  
  000140741a2f: call     qword ptr [r8 + 0xc0]                       
  000140741a36: cmp      rbx, -1                                     
  000140741a3a: je       0x140741a46                                 
  000140741a3c: test     byte ptr [rbx], 1                           
  000140741a3f: jne      0x140741a5b                                 
  000140741a41: mov      rbx, qword ptr [rbx]                        
  000140741a44: jmp      0x140741a56                                 
  000140741a46: mov      rbx, qword ptr [rdi + 0x20]                 
  000140741a4a: test     rbx, rbx                                    
  000140741a4d: je       0x140741a5b                                 
  000140741a4f: mov      rbx, qword ptr [rbx]                        
  000140741a52: and      rbx, 0xfffffffffffffffe                     
  000140741a56: test     rbx, rbx                                    
  000140741a59: jne      0x140741a20                                 
  000140741a5b: mov      rbx, qword ptr [rsp + 0x30]                 
  000140741a60: add      rsp, 0x20                                   
  000140741a64: pop      rdi                                         
  000140741a65: ret                                                  

=== FUN_14073ffc0 @ 0x14073ffc0 [0x14073ffc0..0x14073ffce, total=14B, showing=14B] ===
  00014073ffc0: mov      rax, rsp                                    
  00014073ffc3: push     rbx                                         
  00014073ffc4: sub      rsp, 0x60                                   
  00014073ffc8: inc      dword ptr [rip + 0x3c2a612]                   ; 0x14436a5e0 DAT_14436a5e0 (.bss)

=== FUN_140740a90 @ 0x140740a90 [0x140740a90..0x140740c1e, total=398B, showing=398B] ===
  000140740a90: mov      qword ptr [rsp + 8], rbx                    
  000140740a95: mov      qword ptr [rsp + 0x10], rsi                 
  000140740a9a: push     rdi                                         
  000140740a9b: sub      rsp, 0x20                                   
  000140740a9f: inc      dword ptr [rip + 0x3c29b3b]                   ; 0x14436a5e0 DAT_14436a5e0 (.bss)
  000140740aa5: xor      esi, esi                                    
  000140740aa7: mov      rdx, qword ptr [rcx + 0x20]                 
  000140740aab: mov      rdi, rcx                                    
  000140740aae: test     rdx, rdx                                    
  000140740ab1: je       0x140740abc                                 
  000140740ab3: mov      rax, qword ptr [rdx]                        
  000140740ab6: and      rax, 0xfffffffffffffffe                     
  000140740aba: jmp      0x140740abf                                 
  000140740abc: mov      rax, rsi                                    
  000140740abf: test     rax, rax                                    
  000140740ac2: lea      rbx, [rax - 8]                              
  000140740ac6: cmove    rbx, rsi                                    
  000140740aca: cmp      byte ptr [rbx + 0x20], sil                  
  000140740ace: jbe      0x140740b0e                                 
  000140740ad0: test     rdx, rdx                                    
  000140740ad3: je       0x140740b04                                 
  000140740ad5: mov      rcx, qword ptr [rdx]                        
  000140740ad8: and      rcx, 0xfffffffffffffffe                     
  000140740adc: je       0x140740b04                                 
  000140740ade: test     byte ptr [rcx], 1                           
  000140740ae1: je       0x140740af7                                 
  000140740ae3: mov      qword ptr [rdi + 0x20], rsi                 
  000140740ae7: mov      qword ptr [rcx], rsi                        
  000140740aea: mov      rcx, rbx                                    
  000140740aed: call     0x14059bf10                                   ; FUN_14059bf10 (45B)
  000140740af2: jmp      0x140740b86                                 
  000140740af7: mov      rax, qword ptr [rcx]                        
  000140740afa: or       rax, 1                                      
  000140740afe: mov      qword ptr [rdx], rax                        
  000140740b01: mov      qword ptr [rcx], rsi                        
  000140740b04: mov      rcx, rbx                                    
  000140740b07: call     0x14059bf10                                   ; FUN_14059bf10 (45B)
  000140740b0c: jmp      0x140740b86                                 
  000140740b0e: test     byte ptr [rbx + 0x1c], 4                    
  000140740b12: je       0x140740b1c                                 
  000140740b14: mov      rcx, rbx                                    
  000140740b17: call     0x14059c2b0                                   ; FUN_14059c2b0 (41B)
  000140740b1c: mov      rcx, rbx                                    
  000140740b1f: call     0x14059c140                                   ; FUN_14059c140 (37B)
  000140740b24: mov      rcx, qword ptr [rdi + 0x20]                 
  000140740b28: movzx    edx, al                                     
  000140740b2b: test     rcx, rcx                                    
  000140740b2e: je       0x140740b39                                 
  000140740b30: mov      rcx, qword ptr [rcx]                        
  000140740b33: and      rcx, 0xfffffffffffffffe                     
  000140740b37: jmp      0x140740b3c                                 
  000140740b39: mov      rcx, rsi                                    
  000140740b3c: test     rcx, rcx                                    
  000140740b3f: lea      rax, [rcx - 8]                              
  000140740b43: cmove    rax, rsi                                    
  000140740b47: cmp      rbx, rax                                    
  000140740b4a: jne      0x140740bbd                                 
  000140740b4c: or       byte ptr [rbx + 0x1c], 2                    
  000140740b50: test     dl, dl                                      
  000140740b52: je       0x140740bbd                                 
  000140740b54: mov      rdx, qword ptr [rdi + 0x20]                 
  000140740b58: test     rdx, rdx                                    
  000140740b5b: je       0x140740b7e                                 
  000140740b5d: mov      rcx, qword ptr [rdx]                        
  000140740b60: and      rcx, 0xfffffffffffffffe                     
  000140740b64: je       0x140740b7e                                 
  000140740b66: test     byte ptr [rcx], 1                           
  000140740b69: je       0x140740b71                                 
  000140740b6b: mov      qword ptr [rdi + 0x20], rsi                 
  000140740b6f: jmp      0x140740b7b                                 
  000140740b71: mov      rax, qword ptr [rcx]                        
  000140740b74: or       rax, 1                                      
  000140740b78: mov      qword ptr [rdx], rax                        
  000140740b7b: mov      qword ptr [rcx], rsi                        
  000140740b7e: mov      rcx, rbx                                    
  000140740b81: call     0x14059bf40                                   ; FUN_14059bf40 (62B)
  000140740b86: mov      rax, qword ptr [rip + 0x3c29a5b]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740b8d: add      rbx, 8                                      
  000140740b91: mov      rdx, rbx                                    
  000140740b94: or       rdx, 1                                      
  000140740b98: test     rax, rax                                    
  000140740b9b: je       0x140740bb3                                 
  000140740b9d: mov      rcx, qword ptr [rax]                        
  000140740ba0: and      rcx, 0xfffffffffffffffe                     
  000140740ba4: mov      qword ptr [rbx], rcx                        
  000140740ba7: mov      rax, qword ptr [rip + 0x3c29a3a]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740bae: mov      qword ptr [rax], rdx                        
  000140740bb1: jmp      0x140740bbd                                 
  000140740bb3: mov      qword ptr [rip + 0x3c29a2e], rbx              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740bba: mov      qword ptr [rbx], rdx                        
  000140740bbd: add      dword ptr [rip + 0x3c29a1c], -1               ; 0x14436a5e0 DAT_14436a5e0 (.bss)
  000140740bc4: jne      0x140740c0e                                 
  000140740bc6: mov      rax, qword ptr [rip + 0x3c29a1b]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740bcd: test     rax, rax                                    
  000140740bd0: je       0x140740c07                                 
  000140740bd2: mov      rcx, qword ptr [rax]                        
  000140740bd5: and      rcx, 0xfffffffffffffffe                     
  000140740bd9: je       0x140740c07                                 
  000140740bdb: nop      dword ptr [rax + rax]                       
  000140740be0: test     byte ptr [rcx], 1                           
  000140740be3: mov      rbx, rsi                                    
  000140740be6: jne      0x140740beb                                 
  000140740be8: mov      rbx, qword ptr [rcx]                        
  000140740beb: mov      qword ptr [rcx], rsi                        
  000140740bee: add      rcx, -8                                     
  000140740bf2: je       0x140740bff                                 
  000140740bf4: mov      rax, qword ptr [rcx]                        
  000140740bf7: mov      edx, 1                                      
  000140740bfc: call     qword ptr [rax + 0x10]                      
  000140740bff: mov      rcx, rbx                                    
  000140740c02: test     rbx, rbx                                    
  000140740c05: jne      0x140740be0                                 
  000140740c07: mov      qword ptr [rip + 0x3c299da], rsi              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740c0e: mov      rbx, qword ptr [rsp + 0x30]                 
  000140740c13: mov      rsi, qword ptr [rsp + 0x38]                 
  000140740c18: add      rsp, 0x20                                   
  000140740c1c: pop      rdi                                         
  000140740c1d: ret                                                  
