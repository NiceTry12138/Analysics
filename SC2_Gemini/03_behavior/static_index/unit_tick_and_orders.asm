
=== FUN_14057e900 @ 0x14057e900 [0x14057e900..0x14057f9b8, total=4280B, showing=4280B] ===
  00014057e900: push     rbp                                         
  00014057e902: push     rbx                                         
  00014057e903: push     rsi                                         
  00014057e904: push     rdi                                         
  00014057e905: push     r12                                         
  00014057e907: push     r13                                         
  00014057e909: push     r14                                         
  00014057e90b: push     r15                                         
  00014057e90d: sub      rsp, 0xd8                                   
  00014057e914: lea      rbp, [rsp + 0x20]                           
  00014057e919: mov      eax, 0x2000                                 
  00014057e91e: mov      byte ptr [rip + 0x3a1449b], 1                 ; 0x143f92dc0 DAT_143f92dc0 (.bss)
  00014057e925: call     0x141bba710                                   ; FUN_141bba710 (78B)
  00014057e92a: sub      rsp, rax                                    
  00014057e92d: xor      edx, edx                                    
  00014057e92f: mov      r8d, eax                                    
  00014057e932: lea      rsi, [rsp + 0x20]                           
  00014057e937: mov      rcx, rsi                                    
  00014057e93a: mov      qword ptr [rbp], rsi                        
  00014057e93e: call     0x141bc2b40                                   ; FUN_141bc2b40 (400B)
  00014057e943: movzx    eax, word ptr [rip + 0x361f2f6]               ; 0x143b9dc40 DAT_143b9dc40 (.data, init=0xffffffffffffffff)
  00014057e94a: lea      r14, [rip - 0x57e951]                         ; 0x140000000 
  00014057e951: mov      edi, 0xffff                                 
  00014057e956: lea      r12, [rip + 0x3a144e3]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  00014057e95d: xor      r15d, r15d                                  
  00014057e960: cmp      ax, di                                      
  00014057e963: je       0x14057ee37                                 
  00014057e969: mov      edx, eax                                    
  00014057e96b: mov      rcx, r12                                    
  00014057e96e: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  00014057e973: mov      r14, rax                                    
  00014057e976: test     rax, rax                                    
  00014057e979: je       0x14057ee30                                 
  00014057e97f: lea      r13, [rip - 0x57e986]                         ; 0x140000000 
  00014057e986: movzx    eax, word ptr [r14 + 4]                     
  00014057e98b: cmp      ax, di                                      
  00014057e98e: jne      0x14057e998                                 
  00014057e990: mov      r12, r15                                    
  00014057e993: jmp      0x14057eada                                 
  00014057e998: mov      ebx, eax                                    
  00014057e99a: shr      rax, 4                                      
  00014057e99e: mov      rcx, qword ptr [rsi + rax*8]                
  00014057e9a2: lea      rdi, [rsi + rax*8]                          
  00014057e9a6: and      ebx, 0xf                                    
  00014057e9a9: test     rcx, rcx                                    
  00014057e9ac: jne      0x14057ead0                                 
  00014057e9b2: add      rax, 0xf                                    
  00014057e9b6: lea      rdx, [r12 + rax*8]                          
  00014057e9ba: mov      eax, dword ptr [rip + 0x3a10ae0]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014057e9c0: cmp      eax, 0xf                                    
  00014057e9c3: ja       0x14057eac6                                 
  00014057e9c9: mov      ecx, dword ptr [r13 + rax*4 + 0x57f838]     
  00014057e9d1: add      rcx, r13                                    
  00014057e9d4: jmp      rcx                                         
  00014057e9d6: lea      rcx, [rbp + 0x118]                          
  00014057e9dd: call     0x1401b43d0                                   ; FUN_1401b43d0 (161B)
  00014057e9e2: jmp      0x14057eac6                                 
  00014057e9e7: lea      rcx, [rbp + 0x118]                          
  00014057e9ee: call     0x1401b4480                                   ; FUN_1401b4480 (166B)
  00014057e9f3: jmp      0x14057eac6                                 
  00014057e9f8: lea      rcx, [rbp + 0x118]                          
  00014057e9ff: call     0x1401b4530                                   ; FUN_1401b4530 (173B)
  00014057ea04: jmp      0x14057eac6                                 
  00014057ea09: lea      rcx, [rbp + 0x118]                          
  00014057ea10: call     0x1401b45e0                                   ; FUN_1401b45e0 (175B)
  00014057ea15: jmp      0x14057eac6                                 
  00014057ea1a: lea      rcx, [rbp + 0x118]                          
  00014057ea21: call     0x1401b4690                                   ; FUN_1401b4690 (165B)
  00014057ea26: jmp      0x14057eac6                                 
  00014057ea2b: lea      rcx, [rbp + 0x118]                          
  00014057ea32: call     0x1401b4740                                   ; FUN_1401b4740 (169B)
  00014057ea37: jmp      0x14057eac6                                 
  00014057ea3c: lea      rcx, [rbp + 0x118]                          
  00014057ea43: call     0x1401b47f0                                   ; FUN_1401b47f0 (161B)
  00014057ea48: jmp      0x14057eac6                                 
  00014057ea4a: lea      rcx, [rbp + 0x118]                          
  00014057ea51: call     0x1401b48a0                                   ; FUN_1401b48a0 (161B)
  00014057ea56: jmp      0x14057eac6                                 
  00014057ea58: lea      rcx, [rbp + 0x118]                          
  00014057ea5f: call     0x1401b4950                                   ; FUN_1401b4950 (171B)
  00014057ea64: jmp      0x14057eac6                                 
  00014057ea66: lea      rcx, [rbp + 0x118]                          
  00014057ea6d: call     0x1401b4a00                                   ; FUN_1401b4a00 (166B)
  00014057ea72: jmp      0x14057eac6                                 
  00014057ea74: lea      rcx, [rbp + 0x118]                          
  00014057ea7b: call     0x1401b4ab0                                   ; FUN_1401b4ab0 (166B)
  00014057ea80: jmp      0x14057eac6                                 
  00014057ea82: lea      rcx, [rbp + 0x118]                          
  00014057ea89: call     0x1401b4b60                                   ; FUN_1401b4b60 (169B)
  00014057ea8e: jmp      0x14057eac6                                 
  00014057ea90: lea      rcx, [rbp + 0x118]                          
  00014057ea97: call     0x1401b4c10                                   ; FUN_1401b4c10 (166B)
  00014057ea9c: jmp      0x14057eac6                                 
  00014057ea9e: lea      rcx, [rbp + 0x118]                          
  00014057eaa5: call     0x1401b4cc0                                   ; FUN_1401b4cc0 (170B)
  00014057eaaa: jmp      0x14057eac6                                 
  00014057eaac: lea      rcx, [rbp + 0x118]                          
  00014057eab3: call     0x1401b4d70                                   ; FUN_1401b4d70 (175B)
  00014057eab8: jmp      0x14057eac6                                 
  00014057eaba: lea      rcx, [rbp + 0x118]                          
  00014057eac1: call     0x1401b4e20                                   ; FUN_1401b4e20 (168B)
  00014057eac6: mov      rcx, qword ptr [rbp + 0x118]                
  00014057eacd: mov      qword ptr [rdi], rcx                        
  00014057ead0: imul     r12d, ebx, 0x268                            
  00014057ead7: add      r12, rcx                                    
  00014057eada: test     byte ptr [r14 + 0x32], 0x20                 
  00014057eadf: lea      rdi, [r14 + 8]                              
  00014057eae3: mov      eax, 0x10                                   
  00014057eae8: lea      rsi, [r14 + 0x10]                           
  00014057eaec: mov      ecx, 8                                      
  00014057eaf1: cmove    eax, ecx                                    
  00014057eaf4: mov      rax, qword ptr [rax + r14]                  
  00014057eaf8: shl      rax, 5                                      
  00014057eafc: test     byte ptr [rax + 0xf3], 0x10                 
  00014057eb03: jne      0x14057ee14                                 
  00014057eb09: mov      qword ptr [rip + 0x3a142b8], r14              ; 0x143f92dc8 DAT_143f92dc8 (.bss)
  00014057eb10: test     byte ptr [r14 + 0x3b], 0x10                 
  00014057eb15: je       0x14057ec62                                 
  00014057eb1b: lea      rdx, [rip + 0x361f0c2]                        ; 0x143b9dbe4 DAT_143b9dbe4 (.data, init=0x3f8000000000000f)
  00014057eb22: mov      rcx, r14                                    
  00014057eb25: call     0x140588d00                                   ; FUN_140588d00 (85B)
  00014057eb2a: movzx    ecx, byte ptr [r14 + 0x44]                  
  00014057eb2f: mov      edx, dword ptr [r13 + rcx*4 + 0x40469a0]    
  00014057eb37: not      edx                                         
  00014057eb39: test     eax, edx                                    
  00014057eb3b: jne      0x14057ec30                                 
  00014057eb41: mov      ebx, dword ptr [r14]                        
  00014057eb44: call     0x140562c30                                   ; FUN_140562c30 (70B)
  00014057eb49: shr      ebx, 0x12                                   
  00014057eb4c: sub      eax, ebx                                    
  00014057eb4e: test     al, 0xf                                     
  00014057eb50: jne      0x14057ec62                                 
  00014057eb56: mov      rdx, qword ptr [r14 + 0x68]                 
  00014057eb5a: and      rdx, 0xfffffffffffffffc                     
  00014057eb5e: je       0x14057ec62                                 
  00014057eb64: movzx    r8d, byte ptr [rdx + 0x30]                  
  00014057eb69: cmp      r8b, byte ptr [rdx + 0x33]                  
  00014057eb6d: jae      0x14057ec62                                 
  00014057eb73: mov      eax, dword ptr [rdx + 0x20]                 
  00014057eb76: bt       eax, r8d                                    
  00014057eb7a: jae      0x14057ec62                                 
  00014057eb80: mov      eax, dword ptr [rdx + r8*8 + 0x38]          
  00014057eb85: lea      rcx, [rdx + r8*8]                           
  00014057eb89: not      eax                                         
  00014057eb8b: add      eax, dword ptr [rip + 0x392e773]              ; 0x143ead304 DAT_143ead304 (.bss)
  00014057eb91: mov      dword ptr [rbp + 0x10], eax                 
  00014057eb94: mov      eax, dword ptr [rcx + 0x3c]                 
  00014057eb97: sub      eax, dword ptr [rip + 0x392cc83]              ; 0x143eab820 DAT_143eab820 (.bss)
  00014057eb9d: sub      eax, 0x316af845                             
  00014057eba2: mov      dword ptr [rbp + 0x14], eax                 
  00014057eba5: mov      rcx, qword ptr [rbp + 0x10]                 
  00014057eba9: test     rcx, rcx                                    
  00014057ebac: je       0x14057ec62                                 
  00014057ebb2: add      rcx, 0x90                                   
  00014057ebb9: lea      rdx, [rbp + 0x100]                          
  00014057ebc0: call     0x140747c30                                   ; FUN_140747c30 (33B)
  00014057ebc5: mov      ebx, dword ptr [rbp + 0x100]                
  00014057ebcb: cmp      ebx, 0x1000                                 
  00014057ebd1: jl       0x14057ec62                                 
  00014057ebd7: mov      rcx, r14                                    
  00014057ebda: call     0x14057c330                                   ; FUN_14057c330 (103B)
  00014057ebdf: mov      r9d, 1                                      
  00014057ebe5: lea      rcx, [rbp + 0x30]                           
  00014057ebe9: mov      r8d, ebx                                    
  00014057ebec: mov      rdx, rax                                    
  00014057ebef: call     0x140574500                                   ; FUN_140574500 (504B)
  00014057ebf4: mov      eax, 0x80000000                             
  00014057ebf9: mov      qword ptr [rbp + 0xa0], 0xe                 
  00014057ec04: mov      rdx, r14                                    
  00014057ec07: mov      qword ptr [rbp + 0x98], rax                 
  00014057ec0e: lea      rcx, [rbp + 0x30]                           
  00014057ec12: call     0x140595610                                   ; FUN_140595610 (78B)
  00014057ec17: lea      rcx, [rbp + 0x30]                           
  00014057ec1b: call     0x1405953d0                                   ; FUN_1405953d0 (422B)
  00014057ec20: lea      rcx, [rbp + 0x30]                           
  00014057ec24: movzx    ebx, al                                     
  00014057ec27: call     0x1405937f0                                   ; FUN_1405937f0 (80B)
  00014057ec2c: test     bl, bl                                      
  00014057ec2e: je       0x14057ec62                                 
  00014057ec30: movzx    eax, byte ptr [r14 + 0x3b]                  
  00014057ec35: test     al, 0x10                                    
  00014057ec37: je       0x14057ec62                                 
  00014057ec39: movzx    ecx, byte ptr [r14 + 0x34]                  
  00014057ec3e: test     cl, 1                                       
  00014057ec41: je       0x14057ec62                                 
  00014057ec43: and      cl, 0xfe                                    
  00014057ec46: and      al, 0xef                                    
  00014057ec48: mov      byte ptr [r14 + 0x3b], al                   
  00014057ec4c: xor      edx, edx                                    
  00014057ec4e: mov      byte ptr [r14 + 0x34], cl                   
  00014057ec52: mov      rcx, r14                                    
  00014057ec55: call     0x140726aa0                                 
  00014057ec5a: mov      rcx, r14                                    
  00014057ec5d: call     0x140741990                                   ; FUN_140741990 (97B)
  00014057ec62: test     byte ptr [r14 + 0x34], 1                    
  00014057ec67: mov      rcx, r14                                    
  00014057ec6a: je       0x14057ec73                                 
  00014057ec6c: call     0x140588cb0                                   ; FUN_140588cb0 (80B)
  00014057ec71: jmp      0x14057ec78                                 
  00014057ec73: call     0x14057e190                                   ; FUN_14057e190 (17B)
  00014057ec78: movzx    eax, byte ptr [r14 + 0x31]                  
  00014057ec7d: test     al, 0x10                                    
  00014057ec7f: je       0x14057ec8e                                 
  00014057ec81: mov      rcx, r14                                    
  00014057ec84: call     0x140741d50                                   ; FUN_140741d50 (29B)
  00014057ec89: movzx    eax, byte ptr [r14 + 0x31]                  
  00014057ec8e: test     al, 0x30                                    
  00014057ec90: je       0x14057ee14                                 
  00014057ec96: cmp      dword ptr [r14 + 0x88], r15d                
  00014057ec9d: jle      0x14057eccb                                 
  00014057ec9f: test     byte ptr [r14 + 0x3c], 1                    
  00014057eca4: jne      0x14057ee14                                 
  00014057ecaa: lea      rdx, [rbp + 0x110]                          
  00014057ecb1: lea      rcx, [rip + 0x361f40c]                        ; 0x143b9e0c4 DAT_143b9e0c4 (.data, init=0x80000001000)
  00014057ecb8: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  00014057ecbd: mov      eax, dword ptr [rax]                        
  00014057ecbf: sub      dword ptr [r14 + 0x88], eax                 
  00014057ecc6: jmp      0x14057ee14                                 
  00014057eccb: movzx    eax, byte ptr [r14 + 0x35]                  
  00014057ecd0: test     al, al                                      
  00014057ecd2: jns      0x14057ed30                                 
  00014057ecd4: and      al, 0x7f                                    
  00014057ecd6: mov      rcx, r14                                    
  00014057ecd9: mov      byte ptr [r14 + 0x35], al                   
  00014057ecdd: call     0x140582cf0                                   ; FUN_140582cf0 (205B)
  00014057ece2: movzx    ecx, byte ptr [r14 + 0x36]                  
  00014057ece7: test     byte ptr [r14 + 0x32], 0x20                 
  00014057ecec: cmovne   rdi, rsi                                    
  00014057ecf0: mov      rax, qword ptr [rdi]                        
  00014057ecf3: shl      rax, 5                                      
  00014057ecf7: mov      ebx, dword ptr [rax + 0xa4]                 
  00014057ecfd: movzx    eax, cl                                     
  00014057ed00: or       cl, 1                                       
  00014057ed03: and      al, 0xfe                                    
  00014057ed05: movzx    ecx, cl                                     
  00014057ed08: test     ebx, ebx                                    
  00014057ed0a: movzx    eax, al                                     
  00014057ed0d: cmovs    ecx, eax                                    
  00014057ed10: mov      byte ptr [r14 + 0x36], cl                   
  00014057ed14: mov      rcx, r14                                    
  00014057ed17: call     0x1405829c0                                 
  00014057ed1c: test     ebx, ebx                                    
  00014057ed1e: mov      eax, r15d                                   
  00014057ed21: cmovg    eax, ebx                                    
  00014057ed24: mov      dword ptr [r14 + 0x88], eax                 
  00014057ed2b: jmp      0x14057ee14                                 
  00014057ed30: test     byte ptr [r14 + 0x36], 1                    
  00014057ed35: je       0x14057ee14                                 
  00014057ed3b: mov      rcx, r14                                    
  00014057ed3e: call     0x140587650                                   ; FUN_140587650 (646B)
  00014057ed43: mov      eax, dword ptr [r14]                        
  00014057ed46: lea      rcx, [rbp + 0x108]                          
  00014057ed4d: mov      dword ptr [rbp + 0x108], eax                
  00014057ed53: call     0x140676df0                                   ; FUN_140676df0 (39B)
  00014057ed58: mov      rcx, r14                                    
  00014057ed5b: call     0x1406b2960                                   ; FUN_1406b2960 (20B)
  00014057ed60: mov      eax, dword ptr [r14]                        
  00014057ed63: lea      rcx, [rbp + 0x108]                          
  00014057ed6a: mov      dword ptr [rbp + 0x108], eax                
  00014057ed70: call     0x140658770                                 
  00014057ed75: or       byte ptr [r14 + 0x31], 0x40                 
  00014057ed7a: mov      rcx, r14                                    
  00014057ed7d: call     0x140594640                                   ; FUN_140594640 (238B)
  00014057ed82: lea      r9, [rip + 0x361eec3]                         ; 0x143b9dc4c DAT_143b9dc4c (.data, init=0x0)
  00014057ed89: mov      rdx, r14                                    
  00014057ed8c: lea      r8, [rip + 0x361eead]                         ; 0x143b9dc40 DAT_143b9dc40 (.data, init=0xffffffffffffffff)
  00014057ed93: lea      rcx, [rip + 0x361eea6]                        ; 0x143b9dc40 DAT_143b9dc40 (.data, init=0xffffffffffffffff)
  00014057ed9a: call     0x14057cb20                                   ; FUN_14057cb20 (162B)
  00014057ed9f: mov      eax, dword ptr [r14]                        
  00014057eda2: mov      rdx, r14                                    
  00014057eda5: lea      ecx, [rax + 1]                              
  00014057eda8: xor      ecx, eax                                    
  00014057edaa: and      ecx, 0x3ffff                                
  00014057edb0: xor      ecx, eax                                    
  00014057edb2: mov      dword ptr [r14], ecx                        
  00014057edb5: and      ecx, 0x3ffff                                
  00014057edbb: cmp      ecx, 0x3ffff                                
  00014057edc1: lea      rcx, [rip + 0x361ee78]                        ; 0x143b9dc40 DAT_143b9dc40 (.data, init=0xffffffffffffffff)
  00014057edc8: jb       0x14057ee01                                 
  00014057edca: lea      r9, [rip + 0x361ee81]                         ; 0x143b9dc52 DAT_143b9dc52 (.data, init=0xffffffff0000)
  00014057edd1: lea      r8, [rip + 0x361ee6e]                         ; 0x143b9dc46 DAT_143b9dc46 (.data, init=0xffff)
  00014057edd8: call     0x140574ea0                                   ; FUN_140574ea0 (144B)
  00014057eddd: mov      edi, dword ptr [r14]                        
  00014057ede0: mov      rcx, r14                                    
  00014057ede3: movzx    esi, word ptr [r14 + 4]                     
  00014057ede8: movzx    ebx, word ptr [r14 + 6]                     
  00014057eded: call     0x140583a90                                   ; FUN_140583a90 (646B)
  00014057edf2: mov      dword ptr [r14], edi                        
  00014057edf5: mov      word ptr [r14 + 4], si                      
  00014057edfa: mov      word ptr [r14 + 6], bx                      
  00014057edff: jmp      0x14057ee14                                 
  00014057ee01: lea      r9, [rip + 0x361ee46]                         ; 0x143b9dc4e DAT_143b9dc4e (.data, init=0xffff000000000000)
  00014057ee08: lea      r8, [rip + 0x361ee33]                         ; 0x143b9dc42 DAT_143b9dc42 (.data, init=0xffffffffffff)
  00014057ee0f: call     0x140574ea0                                   ; FUN_140574ea0 (144B)
  00014057ee14: mov      rsi, qword ptr [rbp]                        
  00014057ee18: mov      r14, r12                                    
  00014057ee1b: test     r12, r12                                    
  00014057ee1e: mov      edi, 0xffff                                 
  00014057ee23: lea      r12, [rip + 0x3a14016]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  00014057ee2a: jne      0x14057e986                                 
  00014057ee30: lea      r14, [rip - 0x57ee37]                         ; 0x140000000 
  00014057ee37: mov      qword ptr [rip + 0x3a13f8a], r15              ; 0x143f92dc8 DAT_143f92dc8 (.bss)
  00014057ee3e: call     0x1405ff7e0                                   ; FUN_1405ff7e0 (51B)
  00014057ee43: call     0x1406034a0                                   ; FUN_1406034a0 (51B)
  00014057ee48: call     0x140640aa0                                   ; FUN_140640aa0 (588B)
  00014057ee4d: mov      eax, dword ptr [rip + 0x3d2658d]              ; 0x1442a53e0 DAT_1442a53e0 (.bss)
  00014057ee53: mov      edx, 1                                      
  00014057ee58: lea      rcx, [rax + rax*2]                          
  00014057ee5c: lea      rbx, [rcx*8]                                
  00014057ee64: mov      rcx, rbx                                    
  00014057ee67: call     0x140133d70                                   ; FUN_140133d70 (255B)
  00014057ee6c: mov      r13, rax                                    
  00014057ee6f: mov      qword ptr [rbp + 0x10], rax                 
  00014057ee73: mov      rcx, rax                                    
  00014057ee76: lea      rdx, [rbx + rax]                            
  00014057ee7a: cmp      rax, rdx                                    
  00014057ee7d: je       0x14057ee94                                 
  00014057ee7f: nop                                                  
  00014057ee80: mov      qword ptr [rcx], r15                        
  00014057ee83: mov      qword ptr [rcx + 8], r15                    
  00014057ee87: mov      qword ptr [rcx + 0x10], r15                 
  00014057ee8b: add      rcx, 0x18                                   
  00014057ee8f: cmp      rcx, rdx                                    
  00014057ee92: jne      0x14057ee80                                 
  00014057ee94: movzx    eax, word ptr [rip + 0x361eda5]               ; 0x143b9dc40 DAT_143b9dc40 (.data, init=0xffffffffffffffff)
  00014057ee9b: mov      r12d, r15d                                  
  00014057ee9e: mov      dword ptr [rbp + 0x100], r15d               
  00014057eea5: mov      byte ptr [rip + 0x3a13f15], 1                 ; 0x143f92dc1 DAT_143f92dc1 (.bss)
  00014057eeac: cmp      ax, di                                      
  00014057eeaf: je       0x14057f239                                 
  00014057eeb5: mov      edx, eax                                    
  00014057eeb7: lea      rcx, [rip + 0x3a13f82]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  00014057eebe: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  00014057eec3: mov      rbx, rax                                    
  00014057eec6: test     rax, rax                                    
  00014057eec9: je       0x14057f239                                 
  00014057eecf: nop                                                  
  00014057eed0: movzx    eax, word ptr [rbx + 4]                     
  00014057eed4: cmp      ax, di                                      
  00014057eed7: jne      0x14057eee1                                 
  00014057eed9: mov      rdi, r15                                    
  00014057eedc: jmp      0x14057f029                                 
  00014057eee1: mov      edi, eax                                    
  00014057eee3: shr      rax, 4                                      
  00014057eee7: mov      rcx, qword ptr [rsi + rax*8]                
  00014057eeeb: lea      rsi, [rsi + rax*8]                          
  00014057eeef: and      edi, 0xf                                    
  00014057eef2: test     rcx, rcx                                    
  00014057eef5: jne      0x14057f020                                 
  00014057eefb: lea      rcx, [rip + 0x3a13f3e]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  00014057ef02: lea      rcx, [rcx + 0x78]                           
  00014057ef06: lea      rdx, [rcx + rax*8]                          
  00014057ef0a: mov      eax, dword ptr [rip + 0x3a10590]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014057ef10: cmp      eax, 0xf                                    
  00014057ef13: ja       0x14057f016                                 
  00014057ef19: mov      ecx, dword ptr [r14 + rax*4 + 0x57f878]     
  00014057ef21: add      rcx, r14                                    
  00014057ef24: jmp      rcx                                         
  00014057ef26: lea      rcx, [rbp + 0x108]                          
  00014057ef2d: call     0x1401b43d0                                   ; FUN_1401b43d0 (161B)
  00014057ef32: jmp      0x14057f016                                 
  00014057ef37: lea      rcx, [rbp + 0x108]                          
  00014057ef3e: call     0x1401b4480                                   ; FUN_1401b4480 (166B)
  00014057ef43: jmp      0x14057f016                                 
  00014057ef48: lea      rcx, [rbp + 0x108]                          
  00014057ef4f: call     0x1401b4530                                   ; FUN_1401b4530 (173B)
  00014057ef54: jmp      0x14057f016                                 
  00014057ef59: lea      rcx, [rbp + 0x108]                          
  00014057ef60: call     0x1401b45e0                                   ; FUN_1401b45e0 (175B)
  00014057ef65: jmp      0x14057f016                                 
  00014057ef6a: lea      rcx, [rbp + 0x108]                          
  00014057ef71: call     0x1401b4690                                   ; FUN_1401b4690 (165B)
  00014057ef76: jmp      0x14057f016                                 
  00014057ef7b: lea      rcx, [rbp + 0x108]                          
  00014057ef82: call     0x1401b4740                                   ; FUN_1401b4740 (169B)
  00014057ef87: jmp      0x14057f016                                 
  00014057ef8c: lea      rcx, [rbp + 0x108]                          
  00014057ef93: call     0x1401b47f0                                   ; FUN_1401b47f0 (161B)
  00014057ef98: jmp      0x14057f016                                 
  00014057ef9a: lea      rcx, [rbp + 0x108]                          
  00014057efa1: call     0x1401b48a0                                   ; FUN_1401b48a0 (161B)
  00014057efa6: jmp      0x14057f016                                 
  00014057efa8: lea      rcx, [rbp + 0x108]                          
  00014057efaf: call     0x1401b4950                                   ; FUN_1401b4950 (171B)
  00014057efb4: jmp      0x14057f016                                 
  00014057efb6: lea      rcx, [rbp + 0x108]                          
  00014057efbd: call     0x1401b4a00                                   ; FUN_1401b4a00 (166B)
  00014057efc2: jmp      0x14057f016                                 
  00014057efc4: lea      rcx, [rbp + 0x108]                          
  00014057efcb: call     0x1401b4ab0                                   ; FUN_1401b4ab0 (166B)
  00014057efd0: jmp      0x14057f016                                 
  00014057efd2: lea      rcx, [rbp + 0x108]                          
  00014057efd9: call     0x1401b4b60                                   ; FUN_1401b4b60 (169B)
  00014057efde: jmp      0x14057f016                                 
  00014057efe0: lea      rcx, [rbp + 0x108]                          
  00014057efe7: call     0x1401b4c10                                   ; FUN_1401b4c10 (166B)
  00014057efec: jmp      0x14057f016                                 
  00014057efee: lea      rcx, [rbp + 0x108]                          
  00014057eff5: call     0x1401b4cc0                                   ; FUN_1401b4cc0 (170B)
  00014057effa: jmp      0x14057f016                                 
  00014057effc: lea      rcx, [rbp + 0x108]                          
  00014057f003: call     0x1401b4d70                                   ; FUN_1401b4d70 (175B)
  00014057f008: jmp      0x14057f016                                 
  00014057f00a: lea      rcx, [rbp + 0x108]                          
  00014057f011: call     0x1401b4e20                                   ; FUN_1401b4e20 (168B)
  00014057f016: mov      rcx, qword ptr [rbp + 0x108]                
  00014057f01d: mov      qword ptr [rsi], rcx                        
  00014057f020: imul     edi, edi, 0x268                             
  00014057f026: add      rdi, rcx                                    
  00014057f029: test     byte ptr [rbx + 0x32], 0x20                 
  00014057f02d: lea      rax, [rbx + 0x10]                           
  00014057f031: jne      0x14057f037                                 
  00014057f033: lea      rax, [rbx + 8]                              
  00014057f037: mov      rax, qword ptr [rax]                        
  00014057f03a: shl      rax, 5                                      
  00014057f03e: test     byte ptr [rax + 0xf3], 0x10                 
  00014057f045: jne      0x14057f21d                                 
  00014057f04b: mov      qword ptr [rip + 0x3a13d76], rbx              ; 0x143f92dc8 DAT_143f92dc8 (.bss)
  00014057f052: test     byte ptr [rbx + 0x31], 2                    
  00014057f056: jne      0x14057f06c                                 
  00014057f058: movzx    eax, byte ptr [rbx + 0x35]                  
  00014057f05c: shr      al, 1                                       
  00014057f05e: not      al                                          
  00014057f060: test     al, 1                                       
  00014057f062: je       0x14057f06c                                 
  00014057f064: mov      rcx, rbx                                    
  00014057f067: call     0x1405806f0                                   ; FUN_1405806f0 (1069B)
  00014057f06c: test     byte ptr [rbx + 0x34], 1                    
  00014057f070: jne      0x14057f21d                                 
  00014057f076: mov      rcx, qword ptr [rbx + 0x160]                
  00014057f07d: test     rcx, rcx                                    
  00014057f080: je       0x14057f215                                 
  00014057f086: test     byte ptr [rcx + 0x55], 1                    
  00014057f08a: je       0x14057f215                                 
  00014057f090: call     0x140617b30                                   ; FUN_140617b30 (64B)
  00014057f095: mov      rcx, qword ptr [rbx + 0x160]                
  00014057f09c: mov      rax, qword ptr [rcx + 0xd8]                 
  00014057f0a3: shl      rax, 5                                      
  00014057f0a7: test     byte ptr [rax + 0x134], 1                   
  00014057f0ae: je       0x14057f215                                 
  00014057f0b4: call     0x140613b10                                 
  00014057f0b9: test     al, al                                      
  00014057f0bb: jne      0x14057f215                                 
  00014057f0c1: mov      eax, dword ptr [rip + 0x3a103d9]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014057f0c7: lea      rdx, [rbx + 0x110]                          
  00014057f0ce: mov      qword ptr [rbp + 0x100], r15                
  00014057f0d5: cmp      eax, 0xf                                    
  00014057f0d8: ja       0x14057f1db                                 
  00014057f0de: mov      ecx, dword ptr [r14 + rax*4 + 0x57f8b8]     
  00014057f0e6: add      rcx, r14                                    
  00014057f0e9: jmp      rcx                                         
  00014057f0eb: lea      rcx, [rbp + 0x100]                          
  00014057f0f2: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014057f1db: mov      rax, qword ptr [rbx + 0x160]                
  00014057f1e2: mov      qword ptr [rbp + 0x20], rax                 
  00014057f1e6: mov      rax, qword ptr [rbp + 0x100]                
  00014057f1ed: mov      qword ptr [rbp + 0x28], rax                 
  00014057f1f1: movsd    xmm1, qword ptr [rbp + 0x28]                
  00014057f1f6: mov      eax, r12d                                   
  00014057f1f9: inc      r12d                                        
  00014057f1fc: mov      qword ptr [rbp + 0x18], rbx                 
  00014057f200: movups   xmm0, xmmword ptr [rbp + 0x18]              
  00014057f204: lea      rdx, [rax + rax*2]                          
  00014057f208: movups   xmmword ptr [r13 + rdx*8], xmm0             
  00014057f20e: movsd    qword ptr [r13 + rdx*8 + 0x10], xmm1        
  00014057f215: mov      rcx, rbx                                    
  00014057f218: call     0x14057be80                                   ; FUN_14057be80 (377B)
  00014057f21d: mov      rsi, qword ptr [rbp]                        
  00014057f221: mov      rbx, rdi                                    
  00014057f224: test     rdi, rdi                                    
  00014057f227: mov      edi, 0xffff                                 
  00014057f22c: jne      0x14057eed0                                 
  00014057f232: mov      dword ptr [rbp + 0x100], r12d               
  00014057f239: mov      byte ptr [rip + 0x3a13b81], r15b              ; 0x143f92dc1 DAT_143f92dc1 (.bss)
  00014057f240: mov      qword ptr [rip + 0x3a13b81], r15              ; 0x143f92dc8 DAT_143f92dc8 (.bss)
  00014057f247: call     0x140578790                                   ; FUN_140578790 (56B)
  00014057f24c: call     0x140739990                                   ; FUN_140739990 (5504B)
  00014057f251: movzx    eax, word ptr [rip + 0x361e9e8]               ; 0x143b9dc40 DAT_143b9dc40 (.data, init=0xffffffffffffffff)
  00014057f258: cmp      ax, di                                      
  00014057f25b: je       0x14057f7ca                                 
  00014057f261: lea      rdi, [rip + 0x3a13bd8]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  00014057f268: mov      edx, eax                                    
  00014057f26a: mov      rcx, rdi                                    
  00014057f26d: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  00014057f272: mov      rsi, rax                                    
  00014057f275: test     rax, rax                                    
  00014057f278: je       0x14057f7ca                                 
  00014057f27e: mov      r13, qword ptr [rbp]                        
  00014057f282: lea      r12, [rip - 0x57f289]                         ; 0x140000000 
  00014057f289: nop      dword ptr [rax]                             
  00014057f290: test     byte ptr [rsi + 0x32], 0x20                 
  00014057f294: mov      ecx, 0x10                                   
  00014057f299: mov      eax, 8                                      
  00014057f29e: cmove    ecx, eax                                    
  00014057f2a1: mov      rcx, qword ptr [rcx + rsi]                  
  00014057f2a5: shl      rcx, 5                                      
  00014057f2a9: test     byte ptr [rcx + 0xf3], 0x10                 
  00014057f2b0: jne      0x14057f653                                 
  00014057f2b6: mov      qword ptr [rip + 0x3a13b0b], rsi              ; 0x143f92dc8 DAT_143f92dc8 (.bss)
  00014057f2bd: mov      edx, dword ptr [rsi + 0x18]                 
  00014057f2c0: lea      eax, [rdx - 1]                              
  00014057f2c3: cmp      eax, -3                                     
  00014057f2c6: ja       0x14057f5f5                                 
  00014057f2cc: shr      edx, 0x12                                   
  00014057f2cf: cmp      edx, dword ptr [rip + 0x3a13b6f]              ; 0x143f92e44 DAT_143f92e44 (.bss)
  00014057f2d5: jae      0x14057f5f5                                 
  00014057f2db: mov      rcx, rdi                                    
  00014057f2de: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  00014057f2e3: mov      rdx, r15                                    
  00014057f2e6: mov      r14, rsi                                    
  00014057f2e9: mov      ecx, dword ptr [rax]                        
  00014057f2eb: cmp      dword ptr [rsi + 0x18], ecx                 
  00014057f2ee: cmove    rdx, rax                                    
  00014057f2f2: test     rdx, rdx                                    
  00014057f2f5: cmovne   r14, rdx                                    
  00014057f2f9: cmp      r14, rsi                                    
  00014057f2fc: je       0x14057f5f5                                 
  00014057f302: mov      edx, dword ptr [r14 + 0x18]                 
  00014057f306: lea      eax, [rdx - 1]                              
  00014057f309: cmp      eax, -3                                     
  00014057f30c: ja       0x14057f385                                 
  00014057f30e: shr      edx, 0x12                                   
  00014057f311: cmp      edx, dword ptr [rip + 0x3a13b2d]              ; 0x143f92e44 DAT_143f92e44 (.bss)
  00014057f317: jb       0x14057f31e                                 
  00014057f319: mov      rdx, r15                                    
  00014057f31c: jmp      0x14057f333                                 
  00014057f31e: mov      rcx, rdi                                    
  00014057f321: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  00014057f326: mov      rdx, r15                                    
  00014057f329: mov      ecx, dword ptr [rax]                        
  00014057f32b: cmp      dword ptr [r14 + 0x18], ecx                 
  00014057f32f: cmove    rdx, rax                                    
  00014057f333: test     rdx, rdx                                    
  00014057f336: mov      rbx, r14                                    
  00014057f339: cmovne   rbx, rdx                                    
  00014057f33d: cmp      rbx, r14                                    
  00014057f340: je       0x14057f385                                 
  00014057f342: cmp      rbx, rsi                                    
  00014057f345: je       0x14057f385                                 
  00014057f347: mov      edx, dword ptr [rbx + 0x18]                 
  00014057f34a: mov      r14, rbx                                    
  00014057f34d: lea      eax, [rdx - 1]                              
  00014057f350: cmp      eax, -3                                     
  00014057f353: ja       0x14057f385                                 
  00014057f355: shr      edx, 0x12                                   
  00014057f358: cmp      edx, dword ptr [rip + 0x3a13ae6]              ; 0x143f92e44 DAT_143f92e44 (.bss)
  00014057f35e: jb       0x14057f365                                 
  00014057f360: mov      rdx, r15                                    
  00014057f363: jmp      0x14057f379                                 
  00014057f365: mov      rcx, rdi                                    
  00014057f368: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  00014057f36d: mov      rdx, r15                                    
  00014057f370: mov      ecx, dword ptr [rax]                        
  00014057f372: cmp      dword ptr [rbx + 0x18], ecx                 
  00014057f375: cmove    rdx, rax                                    
  00014057f379: test     rdx, rdx                                    
  00014057f37c: cmovne   rbx, rdx                                    
  00014057f380: cmp      rbx, r14                                    
  00014057f383: jne      0x14057f342                                 
  00014057f385: mov      eax, dword ptr [rip + 0x3a10115]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014057f38b: lea      rdx, [rsi + 0x110]                          
  00014057f392: mov      edi, dword ptr [rsi + 0x70]                 
  00014057f395: mov      qword ptr [rbp + 0x110], r15                
  00014057f39c: cmp      eax, 0xf                                    
  00014057f39f: ja       0x14057f4a2                                 
  00014057f3a5: mov      ecx, dword ptr [r12 + rax*4 + 0x57f8f8]     
  00014057f3ad: add      rcx, r12                                    
  00014057f3b0: jmp      rcx                                         
  00014057f3b2: lea      rcx, [rbp + 0x110]                          
  00014057f3b9: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014057f4a2: mov      eax, dword ptr [rip + 0x3a0fff8]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014057f4a8: lea      rdx, [r14 + 0x110]                          
  00014057f4af: mov      ebx, dword ptr [r14 + 0x70]                 
  00014057f4b3: mov      qword ptr [rbp + 0x108], r15                
  00014057f4ba: cmp      eax, 0xf                                    
  00014057f4bd: ja       0x14057f5c0                                 
  00014057f4c3: mov      ecx, dword ptr [r12 + rax*4 + 0x57f938]     
  00014057f4cb: add      rcx, r12                                    
  00014057f4ce: jmp      rcx                                         
  00014057f4d0: lea      rcx, [rbp + 0x108]                          
  00014057f4d7: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014057f5c0: mov      eax, dword ptr [rbp + 0x108]                
  00014057f5c6: mov      ecx, dword ptr [rbp + 0x10c]                
  00014057f5cc: mov      dword ptr [rbp], eax                        
  00014057f5cf: mov      dword ptr [rbp + 4], ecx                    
  00014057f5d2: mov      dword ptr [rbp + 8], ebx                    
  00014057f5d5: cmp      dword ptr [rbp + 0x110], eax                
  00014057f5db: jne      0x14057f5e9                                 
  00014057f5dd: cmp      dword ptr [rbp + 0x114], ecx                
  00014057f5e3: jne      0x14057f5e9                                 
  00014057f5e5: cmp      edi, ebx                                    
  00014057f5e7: je       0x14057f5f5                                 
  00014057f5e9: lea      rdx, [rbp]                                  
  00014057f5ed: mov      rcx, rsi                                    
  00014057f5f0: call     0x14057d930                                   ; FUN_14057d930 (564B)
  00014057f5f5: mov      rcx, rsi                                    
  00014057f5f8: call     0x140595270                                   ; FUN_140595270 (25B)
  00014057f5fd: and      byte ptr [rsi + 0x3b], 0xfe                 
  00014057f601: test     byte ptr [rsi + 0x34], 1                    
  00014057f605: jne      0x14057f645                                 
  00014057f607: mov      rax, qword ptr [rsi + 0x28]                 
  00014057f60b: shr      rax, 0x2d                                   
  00014057f60f: test     al, 1                                       
  00014057f611: jne      0x14057f625                                 
  00014057f613: cmp      byte ptr [rsi + 0x36], r15b                 
  00014057f617: jge      0x14057f625                                 
  00014057f619: lea      rcx, [rsi + 0x188]                          
  00014057f620: call     0x14071f740                                   ; FUN_14071f740 (23B)
  00014057f625: mov      rcx, rsi                                    
  00014057f628: call     0x1407290b0                                 
  00014057f62d: mov      rcx, qword ptr [rsi + 0x158]                
  00014057f634: test     rcx, rcx                                    
  00014057f637: je       0x14057f645                                 
  00014057f639: lea      rdx, [rsi + 0x208]                          
  00014057f640: call     0x1407676a0                                   ; FUN_1407676a0 (30B)
  00014057f645: test     byte ptr [rsi + 0x31], 0x30                 
  00014057f649: jne      0x14057f653                                 
  00014057f64b: mov      rcx, rsi                                    
  00014057f64e: call     0x141e68f90                                   ; FUN_141e68f90 (22B)
  00014057f653: movzx    eax, word ptr [rsi + 4]                     
  00014057f657: mov      ecx, 0xffff                                 
  00014057f65c: cmp      ax, cx                                      
  00014057f65f: je       0x14057f7bf                                 
  00014057f665: mov      ebx, eax                                    
  00014057f667: shr      rax, 4                                      
  00014057f66b: and      ebx, 0xf                                    
  00014057f66e: lea      rdi, [rax*8]                                
  00014057f676: mov      rcx, qword ptr [rdi + r13]                  
  00014057f67a: test     rcx, rcx                                    
  00014057f67d: jne      0x14057f7a9                                 
  00014057f683: lea      rcx, [rip + 0x3a137b6]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  00014057f68a: lea      rcx, [rcx + 0x78]                           
  00014057f68e: lea      rdx, [rcx + rax*8]                          
  00014057f692: mov      eax, dword ptr [rip + 0x3a0fe08]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014057f698: cmp      eax, 0xf                                    
  00014057f69b: ja       0x14057f79e                                 
  00014057f6a1: mov      ecx, dword ptr [r12 + rax*4 + 0x57f978]     
  00014057f6a9: add      rcx, r12                                    
  00014057f6ac: jmp      rcx                                         
  00014057f6ae: lea      rcx, [rbp + 0x118]                          
  00014057f6b5: call     0x1401b43d0                                   ; FUN_1401b43d0 (161B)
  00014057f6ba: jmp      0x14057f79e                                 
  00014057f6bf: lea      rcx, [rbp + 0x118]                          
  00014057f6c6: call     0x1401b4480                                   ; FUN_1401b4480 (166B)
  00014057f6cb: jmp      0x14057f79e                                 
  00014057f6d0: lea      rcx, [rbp + 0x118]                          
  00014057f6d7: call     0x1401b4530                                   ; FUN_1401b4530 (173B)
  00014057f6dc: jmp      0x14057f79e                                 
  00014057f6e1: lea      rcx, [rbp + 0x118]                          
  00014057f6e8: call     0x1401b45e0                                   ; FUN_1401b45e0 (175B)
  00014057f6ed: jmp      0x14057f79e                                 
  00014057f6f2: lea      rcx, [rbp + 0x118]                          
  00014057f6f9: call     0x1401b4690                                   ; FUN_1401b4690 (165B)
  00014057f6fe: jmp      0x14057f79e                                 
  00014057f703: lea      rcx, [rbp + 0x118]                          
  00014057f70a: call     0x1401b4740                                   ; FUN_1401b4740 (169B)
  00014057f70f: jmp      0x14057f79e                                 
  00014057f714: lea      rcx, [rbp + 0x118]                          
  00014057f71b: call     0x1401b47f0                                   ; FUN_1401b47f0 (161B)
  00014057f720: jmp      0x14057f79e                                 
  00014057f722: lea      rcx, [rbp + 0x118]                          
  00014057f729: call     0x1401b48a0                                   ; FUN_1401b48a0 (161B)
  00014057f72e: jmp      0x14057f79e                                 
  00014057f730: lea      rcx, [rbp + 0x118]                          
  00014057f737: call     0x1401b4950                                   ; FUN_1401b4950 (171B)
  00014057f73c: jmp      0x14057f79e                                 
  00014057f73e: lea      rcx, [rbp + 0x118]                          
  00014057f745: call     0x1401b4a00                                   ; FUN_1401b4a00 (166B)
  00014057f74a: jmp      0x14057f79e                                 
  00014057f74c: lea      rcx, [rbp + 0x118]                          
  00014057f753: call     0x1401b4ab0                                   ; FUN_1401b4ab0 (166B)
  00014057f758: jmp      0x14057f79e                                 
  00014057f75a: lea      rcx, [rbp + 0x118]                          
  00014057f761: call     0x1401b4b60                                   ; FUN_1401b4b60 (169B)
  00014057f766: jmp      0x14057f79e                                 
  00014057f768: lea      rcx, [rbp + 0x118]                          
  00014057f76f: call     0x1401b4c10                                   ; FUN_1401b4c10 (166B)
  00014057f774: jmp      0x14057f79e                                 
  00014057f776: lea      rcx, [rbp + 0x118]                          
  00014057f77d: call     0x1401b4cc0                                   ; FUN_1401b4cc0 (170B)
  00014057f782: jmp      0x14057f79e                                 
  00014057f784: lea      rcx, [rbp + 0x118]                          
  00014057f78b: call     0x1401b4d70                                   ; FUN_1401b4d70 (175B)
  00014057f790: jmp      0x14057f79e                                 
  00014057f792: lea      rcx, [rbp + 0x118]                          
  00014057f799: call     0x1401b4e20                                   ; FUN_1401b4e20 (168B)
  00014057f79e: mov      rcx, qword ptr [rbp + 0x118]                
  00014057f7a5: mov      qword ptr [rdi + r13], rcx                  
  00014057f7a9: imul     esi, ebx, 0x268                             
  00014057f7af: lea      rdi, [rip + 0x3a1368a]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  00014057f7b6: add      rsi, rcx                                    
  00014057f7b9: jne      0x14057f290                                 
  00014057f7bf: mov      r12d, dword ptr [rbp + 0x100]               
  00014057f7c6: mov      r13, qword ptr [rbp + 0x10]                 
  00014057f7ca: test     r12d, r12d                                  
  00014057f7cd: je       0x14057f7fc                                 
  00014057f7cf: lea      rbx, [r13 + 0x10]                           
  00014057f7d3: mov      edi, r12d                                   
  00014057f7d6: mov      rax, qword ptr [rbx - 0x10]                 
  00014057f7da: test     byte ptr [rax + 0x31], 0x30                 
  00014057f7de: jne      0x14057f7f2                                 
  00014057f7e0: mov      rcx, qword ptr [rbx - 8]                    
  00014057f7e4: test     byte ptr [rcx + 0x55], 1                    
  00014057f7e8: je       0x14057f7f2                                 
  00014057f7ea: mov      rdx, rbx                                    
  00014057f7ed: call     0x140613cd0                                   ; FUN_140613cd0 (291B)
  00014057f7f2: add      rbx, 0x18                                   
  00014057f7f6: sub      rdi, 1                                      
  00014057f7fa: jne      0x14057f7d6                                 
  00014057f7fc: mov      ecx, dword ptr [rip + 0x361e6da]              ; 0x143b9dedc DAT_143b9dedc (.data, init=0xffffffff)
  00014057f802: not      ecx                                         
  00014057f804: call     0x140565330                                 
  00014057f809: mov      byte ptr [rip + 0x3a135b0], r15b              ; 0x143f92dc0 DAT_143f92dc0 (.bss)
  00014057f810: mov      qword ptr [rip + 0x3a135b1], r15              ; 0x143f92dc8 DAT_143f92dc8 (.bss)
  00014057f817: call     0x14057f9c0                                   ; FUN_14057f9c0 (1516B)
  00014057f81c: mov      rcx, r13                                    
  00014057f81f: call     0x140133e70                                   ; FUN_140133e70 (39B)
  00014057f824: lea      rsp, [rbp + 0xb8]                           
  00014057f82b: pop      r15                                         
  00014057f82d: pop      r14                                         
  00014057f82f: pop      r13                                         
  00014057f831: pop      r12                                         
  00014057f833: pop      rdi                                         
  00014057f834: pop      rsi                                         
  00014057f835: pop      rbx                                         
  00014057f836: pop      rbp                                         
  00014057f837: ret                                                  

=== FUN_1407628c0 @ 0x1407628c0 [0x1407628c0..0x140762bf8, total=824B, showing=824B] ===
  0001407628c0: push     rbp                                         
  0001407628c2: push     rsi                                         
  0001407628c3: sub      rsp, 0x38                                   
  0001407628c7: mov      eax, dword ptr [rcx + 0x10]                 
  0001407628ca: mov      rbp, rdx                                    
  0001407628cd: shr      eax, 6                                      
  0001407628d0: mov      rsi, rcx                                    
  0001407628d3: test     al, 1                                       
  0001407628d5: je       0x1407628e6                                 
  0001407628d7: lea      r9, [rip + 0x2377b72]                         ; 0x142ada450 "Attempting to Execute Command"
  0001407628de: xor      r8d, r8d                                    
  0001407628e1: call     0x1405a23e0                                   ; FUN_1405a23e0 (45B)
  0001407628e6: movzx    ecx, byte ptr [rbp + 0x40]                  
  0001407628ea: mov      qword ptr [rsp + 0x58], rbx                 
  0001407628ef: mov      qword ptr [rsp + 0x60], rdi                 
  0001407628f4: mov      qword ptr [rsp + 0x30], r14                 
  0001407628f9: test     ecx, ecx                                    
  0001407628fb: je       0x140762a6e                                 
  000140762901: sub      ecx, 1                                      
  000140762904: je       0x1407629c3                                 
  00014076290a: sub      ecx, 1                                      
  00014076290d: je       0x14076293a                                 
  00014076290f: cmp      ecx, 1                                      
  000140762912: jne      0x140762bc1                                 
  000140762918: xor      ebx, ebx                                    
  00014076291a: lea      r9, [rsp + 0x50]                            
  00014076291f: mov      r8d, ebx                                    
  000140762922: mov      dword ptr [rsp + 0x50], ebx                 
  000140762926: mov      rdx, rbp                                    
  000140762929: mov      dword ptr [rsp + 0x20], ebx                 
  00014076292d: mov      rcx, rsi                                    
  000140762930: call     0x140762ce0                                   ; FUN_140762ce0 (518B)
  000140762935: jmp      0x140762bc3                                 
  00014076293a: mov      rdi, qword ptr [rsi + 0x18]                 
  00014076293e: mov      edx, 8                                      
  000140762943: mov      eax, 0x10                                   
  000140762948: mov      ecx, 0xb0                                   
  00014076294d: test     byte ptr [rdi + 0x32], 0x20                 
  000140762951: cmove    eax, edx                                    
  000140762954: mov      rax, qword ptr [rax + rdi]                  
  000140762958: shl      rax, 5                                      
  00014076295c: mov      r14d, dword ptr [rax + 0x110]               
  000140762963: call     0x1413bfd00                                 
  000140762968: mov      rbx, rax                                    
  00014076296b: test     rax, rax                                    
  00014076296e: je       0x140762b94                                 
  000140762974: mov      rcx, rax                                    
  000140762977: call     0x14059ba10                                   ; FUN_14059ba10 (65B)
  00014076297c: lea      rax, [rip + 0x236e48d]                        ; 0x142ad0e10 .rdata 0x142ad0e10 (u32=0x4061e730, f32=3.5297, f64=2.6557e-314)
  000140762983: mov      byte ptr [rsp + 0x50], 0                    
  000140762988: mov      qword ptr [rbx], rax                        
  00014076298b: lea      r9, [rsp + 0x50]                            
  000140762990: mov      dword ptr [rbx + 0xa8], 0                   
  00014076299a: mov      r8, rbp                                     
  00014076299d: mov      rdx, rsi                                    
  0001407629a0: mov      qword ptr [rbx + 0x10], rdi                 
  0001407629a4: mov      rcx, rbx                                    
  0001407629a7: call     0x14059c310                                   ; FUN_14059c310 (377B)
  0001407629ac: mov      rdx, rbx                                    
  0001407629af: mov      byte ptr [rbx + 0xa8], r14b                 
  0001407629b6: mov      rcx, rsi                                    
  0001407629b9: call     0x1405a2b70                                 
  0001407629be: jmp      0x140762bc3                                 
  0001407629c3: mov      rax, qword ptr [rsi + 0x18]                 
  0001407629c7: mov      rdi, qword ptr [rax + 0x20]                 
  0001407629cb: test     rdi, rdi                                    
  0001407629ce: je       0x1407629ff                                 
  0001407629d0: mov      rdi, qword ptr [rdi]                        
  0001407629d3: and      rdi, 0xfffffffffffffffe                     
  0001407629d7: je       0x1407629ff                                 
  0001407629d9: nop      dword ptr [rax]                             
  0001407629e0: mov      rax, qword ptr [rdi - 8]                    
  0001407629e4: lea      rbx, [rdi - 8]                              
  0001407629e8: mov      rcx, rbx                                    
  0001407629eb: call     qword ptr [rax]                             
  0001407629ed: cmp      eax, 0x17                                   
  0001407629f0: je       0x140762a01                                 
  0001407629f2: test     byte ptr [rdi], 1                           
  0001407629f5: jne      0x1407629ff                                 
  0001407629f7: mov      rdi, qword ptr [rdi]                        
  0001407629fa: test     rdi, rdi                                    
  0001407629fd: jne      0x1407629e0                                 
  0001407629ff: xor      ebx, ebx                                    
  000140762a01: mov      eax, dword ptr [rbp + 0x38]                 
  000140762a04: shr      eax, 1                                      
  000140762a06: not      al                                          
  000140762a08: test     al, 1                                       
  000140762a0a: jne      0x140762a2f                                 
  000140762a0c: test     rbx, rbx                                    
  000140762a0f: je       0x140762a2f                                 
  000140762a11: lea      rcx, [rbp + 0x10]                           
  000140762a15: lea      rdx, [rsp + 0x50]                           
  000140762a1a: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  000140762a1f: mov      rdx, rax                                    
  000140762a22: mov      rcx, rbx                                    
  000140762a25: call     0x14075f080                                   ; FUN_14075f080 (289B)
  000140762a2a: jmp      0x140762bc3                                 
  000140762a2f: mov      rcx, qword ptr [rsi + 0x18]                 
  000140762a33: mov      edx, 8                                      
  000140762a38: mov      eax, 0x10                                   
  000140762a3d: mov      r8, rbp                                     
  000140762a40: test     byte ptr [rcx + 0x32], 0x20                 
  000140762a44: cmove    eax, edx                                    
  000140762a47: mov      rdx, rsi                                    
  000140762a4a: mov      rax, qword ptr [rax + rcx]                  
  000140762a4e: shl      rax, 5                                      
  000140762a52: mov      r9d, dword ptr [rax + 0x110]                
  000140762a59: call     0x140760640                                   ; FUN_140760640 (55B)
  000140762a5e: mov      rdx, rax                                    
  000140762a61: mov      rcx, rsi                                    
  000140762a64: call     0x1405a2b70                                 
  000140762a69: jmp      0x140762bc3                                 
  000140762a6e: movzx    eax, byte ptr [rbp + 0x41]                  
  000140762a72: cmp      eax, 6                                      
  000140762a75: ja       0x140762bc1                                 
  000140762a7b: lea      rdx, [rip - 0x762a82]                         ; 0x140000000 
  000140762a82: mov      ecx, dword ptr [rdx + rax*4 + 0x762bdc]     
  000140762a89: add      rcx, rdx                                    
  000140762a8c: jmp      rcx                                         
  000140762a8e: movzx    eax, byte ptr [rbp + 0x38]                  
  000140762a92: lea      r9, [rsp + 0x50]                            
  000140762a97: xor      ebx, ebx                                    
  000140762a99: and      al, 0x19                                    
  000140762a9b: cmp      al, 1                                       
  000140762a9d: mov      dword ptr [rsp + 0x50], ebx                 
  000140762aa1: mov      r8d, ebx                                    
  000140762aa4: mov      dword ptr [rsp + 0x20], ebx                 
  000140762aa8: mov      ecx, 0x16b000                               
  000140762aad: mov      rdx, rbp                                    
  000140762ab0: cmove    r8d, ecx                                    
  000140762ab4: mov      rcx, rsi                                    
  000140762ab7: call     0x140762ce0                                   ; FUN_140762ce0 (518B)
  000140762abc: jmp      0x140762bc3                                 
  000140762ac1: mov      rax, qword ptr [rsi + 0x18]                 
  000140762ac5: mov      ecx, 0xb8                                   
  000140762aca: or       byte ptr [rax + 0x35], 0x40                 
  000140762ace: mov      r14, qword ptr [rsi + 0x18]                 
  000140762ad2: call     0x1413bfd00                                 
  000140762ad7: mov      rdi, rax                                    
  000140762ada: test     rax, rax                                    
  000140762add: je       0x140762b27                                 
  000140762adf: mov      rcx, rax                                    
  000140762ae2: call     0x14059ba10                                   ; FUN_14059ba10 (65B)
  000140762ae7: xor      ebx, ebx                                    
  000140762ae9: lea      rax, [rip + 0x236e460]                        ; 0x142ad0f50 .rdata 0x142ad0f50 (u32=0x4061e6a0, f32=3.5297, f64=2.6557e-314)
  000140762af0: mov      qword ptr [rdi], rax                        
  000140762af3: lea      r9, [rsp + 0x50]                            
  000140762af8: mov      dword ptr [rdi + 0xa8], ebx                 
  000140762afe: mov      r8, rbp                                     
  000140762b01: mov      byte ptr [rdi + 0xb0], bl                   
  000140762b07: mov      rdx, rsi                                    
  000140762b0a: mov      word ptr [rdi + 0xb2], bx                   
  000140762b11: mov      rcx, rdi                                    
  000140762b14: mov      qword ptr [rdi + 0x10], r14                 
  000140762b18: mov      byte ptr [rsp + 0x50], bl                   
  000140762b1c: call     0x14059c310                                   ; FUN_14059c310 (377B)
  000140762b21: or       byte ptr [rdi + 0x1d], 2                    
  000140762b25: jmp      0x140762b2b                                 
  000140762b27: xor      ebx, ebx                                    
  000140762b29: mov      edi, ebx                                    
  000140762b2b: mov      rdx, rdi                                    
  000140762b2e: mov      rcx, rsi                                    
  000140762b31: call     0x1405a2b70                                 
  000140762b36: mov      rcx, qword ptr [rsi + 0x18]                 
  000140762b3a: and      byte ptr [rcx + 0x35], 0xbf                 
  000140762b3e: jmp      0x140762bc3                                 
  000140762b43: mov      rdi, qword ptr [rsi + 0x18]                 
  000140762b47: mov      ecx, 0xa8                                   
  000140762b4c: call     0x1413bfd00                                 
  000140762b51: mov      rbx, rax                                    
  000140762b54: test     rax, rax                                    
  000140762b57: je       0x140762b94                                 
  000140762b59: mov      rcx, rax                                    
  000140762b5c: call     0x14059ba10                                   ; FUN_14059ba10 (65B)
  000140762b61: lea      rax, [rip + 0x236e528]                        ; 0x142ad1090 .rdata 0x142ad1090 (u32=0x4061e7c0, f32=3.5298, f64=2.6557e-314)
  000140762b68: mov      byte ptr [rsp + 0x50], 0                    
  000140762b6d: mov      qword ptr [rbx], rax                        
  000140762b70: lea      r9, [rsp + 0x50]                            
  000140762b75: mov      r8, rbp                                     
  000140762b78: mov      qword ptr [rbx + 0x10], rdi                 
  000140762b7c: mov      rdx, rsi                                    
  000140762b7f: mov      rcx, rbx                                    
  000140762b82: call     0x14059c310                                   ; FUN_14059c310 (377B)
  000140762b87: mov      rdx, rbx                                    
  000140762b8a: mov      rcx, rsi                                    
  000140762b8d: call     0x1405a2b70                                 
  000140762b92: jmp      0x140762bc3                                 
  000140762b94: xor      ebx, ebx                                    
  000140762b96: mov      rcx, rsi                                    
  000140762b99: mov      edx, ebx                                    
  000140762b9b: call     0x1405a2b70                                 
  000140762ba0: jmp      0x140762bc3                                 
  000140762ba2: mov      rcx, qword ptr [rsi + 0x18]                 
  000140762ba6: xor      r9d, r9d                                    
  000140762ba9: mov      r8, rbp                                     
  000140762bac: mov      rdx, rsi                                    
  000140762baf: call     0x140760880                                   ; FUN_140760880 (466B)
  000140762bb4: mov      rdx, rax                                    
  000140762bb7: mov      rcx, rsi                                    
  000140762bba: call     0x1405a2b70                                 
  000140762bbf: jmp      0x140762bc3                                 
  000140762bc1: xor      al, al                                      
  000140762bc3: mov      r14, qword ptr [rsp + 0x30]                 
  000140762bc8: mov      rdi, qword ptr [rsp + 0x60]                 
  000140762bcd: mov      rbx, qword ptr [rsp + 0x58]                 
  000140762bd2: add      rsp, 0x38                                   
  000140762bd6: pop      rsi                                         
  000140762bd7: pop      rbp                                         
  000140762bd8: ret                                                  
  000140762bd9: nop      dword ptr [rax]                             
  000140762bdc: mov      gs, word ptr [rdx]                          
  000140762bde: jbe      0x140762be0                                 
  000140762be0: mov      gs, word ptr [rdx]                          
  000140762be2: jbe      0x140762be4                                 
  000140762be4: mov      gs, word ptr [rdx]                          
  000140762be6: jbe      0x140762be8                                 
  000140762be8: shr      dword ptr [rdx], 0x76                       
  000140762beb: add      byte ptr [rbx + 0x2b], al                   
  000140762bee: jbe      0x140762bf0                                 

=== FUN_140762ce0 @ 0x140762ce0 [0x140762ce0..0x140762ee6, total=518B, showing=518B] ===
  000140762ce0: mov      qword ptr [rsp + 8], rbx                    
  000140762ce5: mov      qword ptr [rsp + 0x18], rbp                 
  000140762cea: mov      qword ptr [rsp + 0x20], rsi                 
  000140762cef: push     rdi                                         
  000140762cf0: push     r12                                         
  000140762cf2: push     r13                                         
  000140762cf4: push     r14                                         
  000140762cf6: push     r15                                         
  000140762cf8: sub      rsp, 0x40                                   
  000140762cfc: movzx    eax, byte ptr [rdx + 0x30]                  
  000140762d00: mov      r12, r9                                     
  000140762d03: movzx    r15d, byte ptr [rdx + 0x41]                 
  000140762d08: mov      ebx, r8d                                    
  000140762d0b: shr      al, 5                                       
  000140762d0e: mov      r14, rdx                                    
  000140762d11: mov      rsi, rcx                                    
  000140762d14: test     al, 1                                       
  000140762d16: je       0x140762e48                                 
  000140762d1c: mov      rax, qword ptr [rcx + 0x20]                 
  000140762d20: mov      r8, rdx                                     
  000140762d23: mov      rdx, qword ptr [rcx + 0x18]                 
  000140762d27: lea      rcx, [rsp + 0x78]                           
  000140762d2c: mov      qword ptr [rsp + 0x78], rax                 
  000140762d31: call     0x140760120                                   ; FUN_140760120 (322B)
  000140762d36: test     al, al                                      
  000140762d38: je       0x140762e48                                 
  000140762d3e: mov      r13, qword ptr [rsi + 0x18]                 
  000140762d42: mov      ecx, 0xc8                                   
  000140762d47: call     0x1413bfd00                                 
  000140762d4c: mov      rdi, rax                                    
  000140762d4f: test     rax, rax                                    
  000140762d52: je       0x140762e42                                 
  000140762d58: mov      rcx, rax                                    
  000140762d5b: call     0x14059ba10                                   ; FUN_14059ba10 (65B)
  000140762d60: xor      ebp, ebp                                    
  000140762d62: lea      rax, [rip + 0x236de27]                        ; 0x142ad0b90 .rdata 0x142ad0b90 (u32=0x4061e710, f32=3.5297, f64=2.6557e-314)
  000140762d69: mov      qword ptr [rdi], rax                        
  000140762d6c: lea      r9, [rsp + 0x78]                            
  000140762d71: mov      qword ptr [rdi + 0xa8], rbp                 
  000140762d78: mov      r8, r14                                     
  000140762d7b: mov      qword ptr [rdi + 0xb0], rbp                 
  000140762d82: mov      rdx, rsi                                    
  000140762d85: mov      qword ptr [rdi + 0xb8], rbp                 
  000140762d8c: mov      rcx, rdi                                    
  000140762d8f: mov      qword ptr [rdi + 0xc0], rbp                 
  000140762d96: mov      qword ptr [rdi + 0x10], r13                 
  000140762d9a: mov      byte ptr [rsp + 0x78], bpl                  
  000140762d9f: call     0x14059c310                                   ; FUN_14059c310 (377B)
  000140762da4: mov      dword ptr [rdi + 0xa8], ebx                 
  000140762daa: mov      rax, qword ptr [rsi + 0x20]                 
  000140762dae: shl      rax, 5                                      
  000140762db2: mov      ecx, dword ptr [rax + 0x1f0]                
  000140762db8: mov      dword ptr [rdi + 0xac], ecx                 
  000140762dbe: mov      rax, qword ptr [rsi + 0x20]                 
  000140762dc2: shl      rax, 5                                      
  000140762dc6: mov      ecx, dword ptr [rax + 0x1f4]                
  000140762dcc: cmp      ecx, ebx                                    
  000140762dce: cmovl    ecx, ebx                                    
  000140762dd1: mov      dword ptr [rdi + 0xb0], ecx                 
  000140762dd7: mov      eax, dword ptr [r12]                        
  000140762ddb: mov      dword ptr [rdi + 0xb4], eax                 
  000140762de1: movzx    ecx, byte ptr [rdi + 0x1d]                  
  000140762de5: movzx    eax, cl                                     
  000140762de8: or       cl, 2                                       
  000140762deb: and      al, 0xfd                                    
  000140762ded: movzx    edx, cl                                     
  000140762df0: movzx    eax, al                                     
  000140762df3: cmp      r15b, 1                                     
  000140762df7: cmove    edx, eax                                    
  000140762dfa: mov      byte ptr [rdi + 0x1d], dl                   
  000140762dfd: movzx    eax, dl                                     
  000140762e00: and      al, 0xfb                                    
  000140762e02: or       dl, 4                                       
  000140762e05: cmp      dword ptr [r12], ebp                        
  000140762e09: movzx    eax, al                                     
  000140762e0c: movzx    ecx, dl                                     
  000140762e0f: cmove    ecx, eax                                    
  000140762e12: mov      byte ptr [rdi + 0x1d], cl                   
  000140762e15: mov      byte ptr [rdi + 0x81], 6                    
  000140762e1c: mov      eax, dword ptr [rdi + 0x78]                 
  000140762e1f: shr      eax, 1                                      
  000140762e21: not      al                                          
  000140762e23: test     al, 1                                       
  000140762e25: je       0x140762ebd                                 
  000140762e2b: movzx    eax, byte ptr [rdi + 0x70]                  
  000140762e2f: shr      al, 6                                       
  000140762e32: test     al, 1                                       
  000140762e34: je       0x140762e39                                 
  000140762e36: mov      ebp, dword ptr [rdi + 0x50]                 
  000140762e39: mov      dword ptr [rsi + 0x68], ebp                 
  000140762e3c: or       byte ptr [rdi + 0x1d], 8                    
  000140762e40: jmp      0x140762ebd                                 
  000140762e42: xor      ebp, ebp                                    
  000140762e44: mov      edi, ebp                                    
  000140762e46: jmp      0x140762ebd                                 
  000140762e48: mov      rcx, qword ptr [rsi + 0x18]                 
  000140762e4c: cmp      r15b, 1                                     
  000140762e50: je       0x140762e73                                 
  000140762e52: test     byte ptr [rcx + 0x32], 0x20                 
  000140762e56: mov      edx, 8                                      
  000140762e5b: mov      eax, 0x10                                   
  000140762e60: cmove    eax, edx                                    
  000140762e63: mov      rax, qword ptr [rax + rcx]                  
  000140762e67: shl      rax, 5                                      
  000140762e6b: mov      edx, dword ptr [rax + 0x110]                
  000140762e71: jmp      0x140762e78                                 
  000140762e73: mov      edx, 1                                      
  000140762e78: mov      dword ptr [rsp + 0x30], edx                 
  000140762e7c: lea      r8, [rsp + 0x78]                            
  000140762e81: mov      qword ptr [rsp + 0x28], r12                 
  000140762e86: mov      rdx, rsi                                    
  000140762e89: mov      r9, r14                                     
  000140762e8c: mov      dword ptr [rsp + 0x20], ebx                 
  000140762e90: mov      byte ptr [rsp + 0x78], 0                    
  000140762e95: call     0x140760570                                   ; FUN_140760570 (201B)
  000140762e9a: mov      rdi, rax                                    
  000140762e9d: test     rax, rax                                    
  000140762ea0: je       0x140762ebd                                 
  000140762ea2: mov      eax, dword ptr [rsp + 0x90]                 
  000140762ea9: sub      eax, 1                                      
  000140762eac: je       0x140762eb9                                 
  000140762eae: cmp      eax, 1                                      
  000140762eb1: jne      0x140762ebd                                 
  000140762eb3: or       byte ptr [rdi + 0x1d], 8                    
  000140762eb7: jmp      0x140762ebd                                 
  000140762eb9: or       byte ptr [rdi + 0x1d], 4                    
  000140762ebd: mov      rdx, rdi                                    
  000140762ec0: mov      rcx, rsi                                    
  000140762ec3: call     0x1405a2b70                                 
  000140762ec8: lea      r11, [rsp + 0x40]                           
  000140762ecd: mov      rbx, qword ptr [r11 + 0x30]                 
  000140762ed1: mov      rbp, qword ptr [r11 + 0x40]                 
  000140762ed5: mov      rsi, qword ptr [r11 + 0x48]                 
  000140762ed9: mov      rsp, r11                                    
  000140762edc: pop      r15                                         
  000140762ede: pop      r14                                         
  000140762ee0: pop      r13                                         
  000140762ee2: pop      r12                                         
  000140762ee4: pop      rdi                                         
  000140762ee5: ret                                                  
