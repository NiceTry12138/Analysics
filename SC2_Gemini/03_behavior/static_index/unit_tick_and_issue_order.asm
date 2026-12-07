
=== FUN_14057e1a1 @ 0x14057e1a1 [0x14057e1a1..0x14057e299, total=248B, showing=248B] ===
  00014057e1a1: mov      qword ptr [rsp + 0x58], rbx                 
  00014057e1a6: mov      ebx, 0x7fffffff                             
  00014057e1ab: mov      qword ptr [rsp + 0x68], rsi                 
  00014057e1b0: mov      qword ptr [rsp + 0x38], r14                 
  00014057e1b5: mov      qword ptr [rsp + 0x30], r15                 
  00014057e1ba: je       0x14057e1e7                                 
  00014057e1bc: add      rcx, 0x208                                  
  00014057e1c3: lea      rdx, [rsp + 0x50]                           
  00014057e1c8: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  00014057e1cd: movsxd   rcx, dword ptr [rax]                        
  00014057e1d0: shl      rcx, 8                                      
  00014057e1d4: sar      rcx, 0xc                                    
  00014057e1d8: add      ecx, dword ptr [rdi + 0x210]                
  00014057e1de: cmovs    ecx, ebx                                    
  00014057e1e1: mov      dword ptr [rdi + 0x210], ecx                
  00014057e1e7: test     byte ptr [rdi + 0x33], 0x40                 
  00014057e1eb: je       0x14057e218                                 
  00014057e1ed: lea      rcx, [rdi + 0x208]                          
  00014057e1f4: lea      rdx, [rsp + 0x50]                           
  00014057e1f9: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  00014057e1fe: movsxd   rcx, dword ptr [rax]                        
  00014057e201: shl      rcx, 8                                      
  00014057e205: sar      rcx, 0xc                                    
  00014057e209: add      ecx, dword ptr [rdi + 0x214]                
  00014057e20f: cmovs    ecx, ebx                                    
  00014057e212: mov      dword ptr [rdi + 0x214], ecx                
  00014057e218: test     byte ptr [rdi + 0x31], 2                    
  00014057e21c: jne      0x14057e226                                 
  00014057e21e: mov      rcx, rdi                                    
  00014057e221: call     0x14072e620                                   ; FUN_14072e620 (76B)
  00014057e226: mov      rcx, rdi                                    
  00014057e229: call     0x14057fff0                                   ; FUN_14057fff0 (40B)
  00014057e22e: mov      rcx, rdi                                    
  00014057e231: call     0x140580b20                                   ; FUN_140580b20 (34B)
  00014057e236: mov      rcx, rdi                                    
  00014057e239: call     0x140588cb0                                   ; FUN_140588cb0 (80B)
  00014057e23e: mov      rcx, rdi                                    
  00014057e241: call     0x140741a00                                   ; FUN_140741a00 (102B)
  00014057e246: mov      rcx, rdi                                    
  00014057e249: call     0x140721640                                   ; FUN_140721640 (16B)
  00014057e24e: lea      rsi, [rdi + 0x118]                          
  00014057e255: mov      rcx, rsi                                    
  00014057e258: call     0x14071ce70                                   ; FUN_14071ce70 (218B)
  00014057e25d: xor      r15d, r15d                                  
  00014057e260: test     byte ptr [rdi + 0x34], 1                    
  00014057e264: lea      r14d, [r15 + 0x10]                          
  00014057e268: jne      0x14057e3a4                                 
  00014057e26e: mov      rcx, rdi                                    
  00014057e271: call     0x140585fd0                                 
  00014057e276: test     al, al                                      
  00014057e278: jne      0x14057e3a4                                 
  00014057e27e: mov      rcx, qword ptr [rdi + 0x140]                
  00014057e285: mov      ebx, 0x1000                                 
  00014057e28a: test     rcx, rcx                                    
  00014057e28d: je       0x14057e31b                                 
  00014057e293: test     byte ptr [rsi + 0xe], 2                     
  00014057e297: mov      eax, ebx                                    

=== FUN_14073ea61 @ 0x14073ea61 [0x14073ea61..0x14073ebcb, total=362B, showing=362B] ===
  00014073ea61: mov      qword ptr [rax + 8], rbp                    
  00014073ea65: mov      rbp, rcx                                    
  00014073ea68: mov      qword ptr [rax + 0x18], rdi                 
  00014073ea6c: mov      rdi, rdx                                    
  00014073ea6f: call     0x14073ee00                                   ; FUN_14073ee00 (667B)
  00014073ea74: test     al, al                                      
  00014073ea76: je       0x14073eaab                                 
  00014073ea78: lea      rdx, [rdi + 0x40]                           
  00014073ea7c: lea      rcx, [rsp + 0x20]                           
  00014073ea81: call     0x14238e600                                   ; FUN_14238e600 (243B)
  00014073ea86: or       dword ptr [rsp + 0x58], 0x400002            
  00014073ea8e: lea      rdx, [rsp + 0x20]                           
  00014073ea93: mov      rcx, rdi                                    
  00014073ea96: call     0x14059c730                                   ; FUN_14059c730 (176B)
  00014073ea9b: mov      rcx, qword ptr [rsp + 0x78]                 
  00014073eaa0: test     rcx, rcx                                    
  00014073eaa3: je       0x14073eaab                                 
  00014073eaa5: mov      rax, qword ptr [rcx]                        
  00014073eaa8: call     qword ptr [rax + 0x18]                      
  00014073eaab: mov      rdx, qword ptr [rbp + 0x20]                 
  00014073eaaf: mov      ebx, dword ptr [rdi + 0x78]                 
  00014073eab2: mov      qword ptr [rsp + 0xb8], rsi                 
  00014073eaba: mov      qword ptr [rsp + 0x98], r14                 
  00014073eac2: xor      r14d, r14d                                  
  00014073eac5: test     rdx, rdx                                    
  00014073eac8: je       0x14073eb0c                                 
  00014073eaca: mov      rsi, qword ptr [rdx]                        
  00014073eacd: and      rsi, 0xfffffffffffffffe                     
  00014073ead1: lea      rsi, [rsi - 8]                              
  00014073ead5: cmove    rsi, r14                                    
  00014073ead9: test     rsi, rsi                                    
  00014073eadc: je       0x14073eb0f                                 
  00014073eade: mov      eax, ebx                                    
  00014073eae0: shr      eax, 1                                      
  00014073eae2: test     al, 1                                       
  00014073eae4: je       0x14073eb0f                                 
  00014073eae6: mov      rax, qword ptr [rdx]                        
  00014073eae9: lea      rcx, [rdi + 8]                              
  00014073eaed: mov      qword ptr [rcx], rax                        
  00014073eaf0: mov      rax, qword ptr [rbp + 0x20]                 
  00014073eaf4: mov      qword ptr [rax], rcx                        
  00014073eaf7: mov      qword ptr [rbp + 0x20], rcx                 
  00014073eafb: mov      rcx, rdi                                    
  00014073eafe: or       byte ptr [rdi + 0x1c], 2                    
  00014073eb02: call     0x14059c170                                   ; FUN_14059c170 (37B)
  00014073eb07: jmp      0x14073ed79                                   ; FUN_14073ed79 (33B)
  00014073eb0c: mov      rsi, r14                                    
  00014073eb0f: mov      rax, qword ptr [rdi]                        
  00014073eb12: mov      rcx, rdi                                    
  00014073eb15: call     qword ptr [rax + 0x68]                      
  00014073eb18: test     al, al                                      
  00014073eb1a: je       0x14073ebcb                                 
  00014073eb20: test     rsi, rsi                                    
  00014073eb23: je       0x14073eb82                                 
  00014073eb25: mov      rax, qword ptr [rsi]                        
  00014073eb28: mov      rcx, rsi                                    
  00014073eb2b: call     qword ptr [rax + 0x58]                      
  00014073eb2e: mov      rdx, qword ptr [rdi]                        
  00014073eb31: mov      rcx, rdi                                    
  00014073eb34: mov      ebx, eax                                    
  00014073eb36: call     qword ptr [rdx + 0x58]                      
  00014073eb39: cmp      ebx, eax                                    
  00014073eb3b: jge      0x14073eb82                                 
  00014073eb3d: cmp      byte ptr [rbp + 0x4d], 0                    
  00014073eb41: jg       0x14073eb66                                 
  00014073eb43: cmp      byte ptr [rbp + 0x4c], 0                    
  00014073eb47: jg       0x14073eb66                                 
  00014073eb49: test     byte ptr [rbp + 0x34], 1                    
  00014073eb4d: jne      0x14073eb66                                 
  00014073eb4f: mov      rax, qword ptr [rsi]                        
  00014073eb52: mov      rcx, rsi                                    
  00014073eb55: call     qword ptr [rax + 0x60]                      
  00014073eb58: test     al, al                                      
  00014073eb5a: jne      0x14073eb66                                 
  00014073eb5c: mov      rcx, rbp                                    
  00014073eb5f: call     0x140740a90                                   ; FUN_140740a90 (398B)
  00014073eb64: jmp      0x14073eb82                                 
  00014073eb66: movzx    eax, byte ptr [rsi + 0x1c]                  
  00014073eb6a: or       al, 0x10                                    
  00014073eb6c: movzx    ecx, al                                     
  00014073eb6f: mov      byte ptr [rsi + 0x1c], al                   
  00014073eb72: mov      eax, dword ptr [rdi + 0x78]                 
  00014073eb75: shr      eax, 0xf                                    
  00014073eb78: test     al, 1                                       
  00014073eb7a: je       0x14073eb82                                 
  00014073eb7c: or       cl, 0x40                                    
  00014073eb7f: mov      byte ptr [rsi + 0x1c], cl                   
  00014073eb82: mov      rdx, rdi                                    
  00014073eb85: mov      rcx, rbp                                    
  00014073eb88: call     0x140740fe0                                   ; FUN_140740fe0 (271B)
  00014073eb8d: mov      rax, qword ptr [rbp + 0x20]                 
  00014073eb91: test     rax, rax                                    
  00014073eb94: je       0x14073ed79                                 
  00014073eb9a: mov      rcx, qword ptr [rax]                        
  00014073eb9d: and      rcx, 0xfffffffffffffffe                     
  00014073eba1: lea      rcx, [rcx - 8]                              
  00014073eba5: cmove    rcx, r14                                    
  00014073eba9: test     rcx, rcx                                    
  00014073ebac: je       0x14073ed79                                 
  00014073ebb2: test     byte ptr [rcx + 0x1c], 2                    
  00014073ebb6: je       0x14073ed79                                 
  00014073ebbc: mov      dl, 1                                       
  00014073ebbe: mov      rcx, rbp                                    
  00014073ebc1: call     0x14073ffc0                                   ; FUN_14073ffc0 (14B)
  00014073ebc6: jmp      0x14073ed79                                   ; FUN_14073ed79 (33B)

=== FUN_1405ff7e0 @ 0x1405ff7e0 [0x1405ff7e0..0x1405ff813, total=51B, showing=51B] ===
  0001405ff7e0: push     rbx                                         
  0001405ff7e2: sub      rsp, 0x30                                   
  0001405ff7e6: mov      rbx, qword ptr [rip + 0x3ca45e3]              ; 0x1442a3dd0 DAT_1442a3dd0 (.bss)
  0001405ff7ed: test     bl, 3                                       
  0001405ff7f0: je       0x1405ff80a                                 
  0001405ff7f2: test     bl, 1                                       
  0001405ff7f5: jne      0x1405ff968                                 
  0001405ff7fb: and      rbx, 0xfffffffffffffffc                     
  0001405ff7ff: mov      rcx, rbx                                    
  0001405ff802: call     0x1405ff0b0                                 
  0001405ff807: mov      rbx, rax                                    
  0001405ff80a: test     rbx, rbx                                    
  0001405ff80d: je       0x1405ff968                                 

=== FUN_1406034a0 @ 0x1406034a0 [0x1406034a0..0x1406034d3, total=51B, showing=51B] ===
  0001406034a0: push     rbx                                         
  0001406034a2: sub      rsp, 0x30                                   
  0001406034a6: mov      rbx, qword ptr [rip + 0x3ca093b]              ; 0x1442a3de8 DAT_1442a3de8 (.bss)
  0001406034ad: test     bl, 3                                       
  0001406034b0: je       0x1406034ca                                 
  0001406034b2: test     bl, 1                                       
  0001406034b5: jne      0x140603642                                 
  0001406034bb: and      rbx, 0xfffffffffffffffc                     
  0001406034bf: mov      rcx, rbx                                    
  0001406034c2: call     0x140602bb0                                 
  0001406034c7: mov      rbx, rax                                    
  0001406034ca: test     rbx, rbx                                    
  0001406034cd: je       0x140603642                                 

=== FUN_140640aa0 @ 0x140640aa0 [0x140640aa0..0x140640cec, total=588B, showing=588B] ===
  000140640aa0: push     rbp                                         
  000140640aa2: push     rbx                                         
  000140640aa3: push     rsi                                         
  000140640aa4: push     rdi                                         
  000140640aa5: push     r12                                         
  000140640aa7: push     r13                                         
  000140640aa9: push     r14                                         
  000140640aab: push     r15                                         
  000140640aad: mov      rbp, rsp                                    
  000140640ab0: sub      rsp, 0x28                                   
  000140640ab4: call     0x1406299b0                                 
  000140640ab9: mov      r12, rax                                    
  000140640abc: mov      qword ptr [rbp + 0x58], rax                 
  000140640ac0: xor      r14b, r14b                                  
  000140640ac3: cmp      byte ptr [rip + 0x3c66170], 0                 ; 0x1442a6c3a DAT_1442a6c3a (.bss)
  000140640aca: jne      0x140640ad1                                 
  000140640acc: xor      r13d, r13d                                  
  000140640acf: jmp      0x140640ae0                                 
  000140640ad1: mov      rdx, r12                                    
  000140640ad4: movzx    ecx, r14b                                   
  000140640ad8: call     0x140629510                                   ; FUN_140629510 (580B)
  000140640add: mov      r13, rax                                    
  000140640ae0: xor      esi, esi                                    
  000140640ae2: lea      rdi, [r13 + 0xbc4]                          
  000140640ae9: lea      r12, [rip - 0x640af0]                         ; 0x140000000 
  000140640af0: test     byte ptr [rdi + 0x24], 0x30                 
  000140640af4: je       0x140640c78                                 
  000140640afa: mov      ebx, esi                                    
  000140640afc: lea      rdx, [r13 + 0xbc0]                          
  000140640b03: shl      rbx, 6                                      
  000140640b07: movzx    ecx, r14b                                   
  000140640b0b: add      rdx, rbx                                    
  000140640b0e: call     0x141ebe970                                   ; FUN_141ebe970 (38B)
  000140640b13: lea      r15, [rbx + r13]                            
  000140640b17: xor      r8d, r8d                                    
  000140640b1a: lea      rcx, [r15 + 0xbc8]                          
  000140640b21: movzx    edx, r14b                                   
  000140640b25: call     0x14054def0                                   ; FUN_14054def0 (47B)
  000140640b2a: mov      edx, dword ptr [rdi]                        
  000140640b2c: lea      eax, [rdx - 1]                              
  000140640b2f: cmp      eax, -3                                     
  000140640b32: ja       0x140640c78                                 
  000140640b38: shr      edx, 0x12                                   
  000140640b3b: cmp      edx, dword ptr [rip + 0x3952303]              ; 0x143f92e44 DAT_143f92e44 (.bss)
  000140640b41: jae      0x140640c78                                 
  000140640b47: lea      rcx, [rip + 0x39522f2]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  000140640b4e: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  000140640b53: xor      ebx, ebx                                    
  000140640b55: mov      ecx, dword ptr [rax]                        
  000140640b57: cmp      dword ptr [rdi], ecx                        
  000140640b59: cmove    rbx, rax                                    
  000140640b5d: test     rbx, rbx                                    
  000140640b60: je       0x140640c78                                 
  000140640b66: mov      eax, dword ptr [rip + 0x394e934]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140640b6c: lea      rdx, [rbx + 0x110]                          
  000140640b73: mov      qword ptr [rbp + 0x48], 0                   
  000140640b7b: cmp      eax, 0xf                                    
  000140640b7e: ja       0x140640c4b                                 
  000140640b84: mov      ecx, dword ptr [r12 + rax*4 + 0x640cac]     
  000140640b8c: add      rcx, r12                                    
  000140640b8f: jmp      rcx                                         
  000140640b91: lea      rcx, [rbp + 0x48]                           
  000140640b95: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140640c4b: lea      rdx, [rbp + 0x60]                           
  000140640c4f: lea      rcx, [r15 + 0xbc8]                          
  000140640c56: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  000140640c5b: mov      rcx, rbx                                    
  000140640c5e: mov      edx, dword ptr [rax + 4]                    
  000140640c61: mov      eax, dword ptr [rax]                        
  000140640c63: sub      edx, dword ptr [rbp + 0x4c]                 
  000140640c66: sub      eax, dword ptr [rbp + 0x48]                 
  000140640c69: mov      dword ptr [rbp + 0x54], edx                 
  000140640c6c: lea      rdx, [rbp + 0x50]                           
  000140640c70: mov      dword ptr [rbp + 0x50], eax                 
  000140640c73: call     0x140575d10                                   ; FUN_140575d10 (988B)
  000140640c78: inc      esi                                         
  000140640c7a: add      rdi, 0x40                                   
  000140640c7e: cmp      esi, 0xf                                    
  000140640c81: jb       0x140640af0                                 
  000140640c87: mov      r12, qword ptr [rbp + 0x58]                 
  000140640c8b: inc      r14b                                        
  000140640c8e: cmp      r14b, 0x10                                  
  000140640c92: jb       0x140640ac3                                 
  000140640c98: add      rsp, 0x28                                   
  000140640c9c: pop      r15                                         
  000140640c9e: pop      r14                                         
  000140640ca0: pop      r13                                         
  000140640ca2: pop      r12                                         
  000140640ca4: pop      rdi                                         
  000140640ca5: pop      rsi                                         
  000140640ca6: pop      rbx                                         
  000140640ca7: pop      rbp                                         
  000140640ca8: ret                                                  
  000140640ca9: nop      dword ptr [rax]                             
  000140640cac: xchg     ecx, eax                                    
  000140640cad: or       esp, dword ptr [rax + rax - 0x61]           
  000140640cb1: or       esp, dword ptr [rax + rax - 0x53]           
  000140640cb5: or       esp, dword ptr [rax + rax - 0x45]           
  000140640cb9: or       esp, dword ptr [rax + rax - 0x37]           
  000140640cbd: or       esp, dword ptr [rax + rax - 0x2c]           
  000140640cc1: or       esp, dword ptr [rax + rax - 0x21]           
  000140640cc5: or       esp, dword ptr [rax + rax - 0x16]           
  000140640cc9: or       esp, dword ptr [rax + rax - 0xb]            
  000140640ccd: or       esp, dword ptr [rax + rax]                  
  000140640cd1: or       al, 0x64                                    
  000140640cd3: add      byte ptr [rbx], cl                          
  000140640cd5: or       al, 0x64                                    
  000140640cd7: add      byte ptr [rsi], dl                          
  000140640cd9: or       al, 0x64                                    
  000140640cdb: add      byte ptr [rcx], ah                          
  000140640cdd: or       al, 0x64                                    
  000140640cdf: add      byte ptr [rsp + rcx], ch                    
  000140640ce2: add      byte ptr fs:[rdi], dh                       
  000140640ce5: or       al, 0x64                                    
  000140640ce7: add      byte ptr [rdx + 0xc], al                    
