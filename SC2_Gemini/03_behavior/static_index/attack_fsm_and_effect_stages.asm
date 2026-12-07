
=== FUN_140747950 @ 0x140747950 [0x140747950..0x14074798f, total=63B, showing=63B] ===
  000140747950: mov      qword ptr [rsp + 0x18], r8                  
  000140747955: mov      qword ptr [rsp + 0x10], rdx                 
  00014074795a: push     rsi                                         
  00014074795b: push     rdi                                         
  00014074795c: push     r13                                         
  00014074795e: push     r15                                         
  000140747960: sub      rsp, 0x58                                   
  000140747964: mov      r15, rcx                                    
  000140747967: xor      r13d, r13d                                  
  00014074796a: xor      esi, esi                                    
  00014074796c: xor      dil, dil                                    
  00014074796f: mov      ecx, 5                                      
  000140747974: mov      dword ptr [rsp + 0x98], ecx                 
  00014074797b: movzx    eax, byte ptr [r15 + 0x10]                  
  000140747980: mov      byte ptr [rsp + 0x80], al                   
  000140747987: test     al, al                                      
  000140747989: je       0x140747a93                                 

=== FUN_14074de50 @ 0x14074de50 [0x14074de50..0x14074e800, total=2480B, showing=2480B] ===
  00014074de50: push     rbp                                         
  00014074de52: push     rbx                                         
  00014074de53: push     rsi                                         
  00014074de54: push     rdi                                         
  00014074de55: push     r12                                         
  00014074de57: push     r13                                         
  00014074de59: push     r14                                         
  00014074de5b: push     r15                                         
  00014074de5d: mov      rbp, rsp                                    
  00014074de60: sub      rsp, 0x68                                   
  00014074de64: mov      rbx, qword ptr [rcx + 0x38]                 
  00014074de68: mov      r15, rcx                                    
  00014074de6b: mov      qword ptr [rbp - 0x38], rbx                 
  00014074de6f: test     rbx, rbx                                    
  00014074de72: je       0x14074e4bd                                 
  00014074de78: lea      rcx, [rbx + 0x20]                           
  00014074de7c: mov      edx, 6                                      
  00014074de81: call     0x142384760                                 
  00014074de86: test     al, al                                      
  00014074de88: je       0x14074e4bd                                 
  00014074de8e: test     byte ptr [r15 + 0x1d], 0x40                 
  00014074de93: jne      0x14074e4bd                                 
  00014074de99: xor      eax, eax                                    
  00014074de9b: lea      rcx, [rbx + 0x90]                           
  00014074dea2: xorps    xmm0, xmm0                                  
  00014074dea5: mov      dword ptr [rbp - 0x20], eax                 
  00014074dea8: mov      r8, r15                                     
  00014074deab: mov      qword ptr [rbp - 0x18], rax                 
  00014074deaf: lea      rdx, [rbp - 0x30]                           
  00014074deb3: movdqu   xmmword ptr [rbp - 0x30], xmm0              
  00014074deb8: call     0x140748200                                   ; FUN_140748200 (53B)
  00014074debd: test     al, al                                      
  00014074debf: je       0x14074e4bd                                 
  00014074dec5: lea      rdi, [r15 + 0xc0]                           
  00014074decc: mov      rcx, rdi                                    
  00014074decf: call     0x141675e10                                 
  00014074ded4: lea      rcx, [rbp - 0x18]                           
  00014074ded8: movzx    ebx, ax                                     
  00014074dedb: call     0x141675e10                                 
  00014074dee0: cmp      bx, ax                                      
  00014074dee3: je       0x14074deed                                 
  00014074dee5: mov      rcx, r15                                    
  00014074dee8: call     0x14074d420                                 
  00014074deed: mov      eax, dword ptr [r15 + 0x78]                 
  00014074def1: mov      esi, dword ptr [rbp - 0x30]                 
  00014074def4: shr      eax, 0x1a                                   
  00014074def7: test     al, 1                                       
  00014074def9: je       0x14074df08                                 
  00014074defb: mov      eax, esi                                    
  00014074defd: shr      eax, 2                                      
  00014074df00: test     al, 1                                       
  00014074df02: jne      0x14074e4bd                                 
  00014074df08: cmp      qword ptr [rdi], 0                          
  00014074df0c: jne      0x14074df24                                 
  00014074df0e: cmp      qword ptr [rbp - 0x18], 0                   
  00014074df13: je       0x14074df24                                 
  00014074df15: mov      eax, esi                                    
  00014074df17: shr      eax, 3                                      
  00014074df1a: not      al                                          
  00014074df1c: test     al, 1                                       
  00014074df1e: je       0x14074df24                                 
  00014074df20: mov      bl, 1                                       
  00014074df22: jmp      0x14074df26                                 
  00014074df24: xor      bl, bl                                      
  00014074df26: movzx    ecx, byte ptr [r15 + 0x1d]                  
  00014074df2b: movzx    edx, byte ptr [rbp - 0x30]                  
  00014074df2f: movzx    eax, cl                                     
  00014074df32: or       cl, 2                                       
  00014074df35: and      al, 0xfd                                    
  00014074df37: and      dl, 1                                       
  00014074df3a: movzx    ecx, cl                                     
  00014074df3d: movzx    eax, al                                     
  00014074df40: cmove    ecx, eax                                    
  00014074df43: shr      esi, 1                                      
  00014074df45: mov      byte ptr [r15 + 0x1d], cl                   
  00014074df49: mov      r13, qword ptr [r15 + 0x10]                 
  00014074df4d: mov      edx, dword ptr [rbp - 0x2c]                 
  00014074df50: mov      ecx, edx                                    
  00014074df52: movzx    r14d, word ptr [r15 + 0xa8]                 
  00014074df5a: mov      r12, qword ptr [r13 + 0x190]                
  00014074df61: sub      ecx, 1                                      
  00014074df64: je       0x14074df86                                 
  00014074df66: sub      ecx, 1                                      
  00014074df69: je       0x14074e151                                 
  00014074df6f: sub      ecx, 1                                      
  00014074df72: je       0x14074e0a7                                 
  00014074df78: sub      ecx, 1                                      
  00014074df7b: je       0x14074dff3                                 
  00014074df7d: cmp      ecx, 1                                      
  00014074df80: jne      0x14074e737                                 
  00014074df86: mov      edx, dword ptr [rbp - 0x28]                 
  00014074df89: lea      r8, [r15 + 0x50]                            
  00014074df8d: xor      eax, eax                                    
  00014074df8f: mov      rcx, r13                                    
  00014074df92: mov      r9d, eax                                    
  00014074df95: call     0x14074d160                                   ; FUN_14074d160 (184B)
  00014074df9a: movzx    ecx, word ptr [r15 + 0xaa]                  
  00014074dfa2: test     al, al                                      
  00014074dfa4: je       0x14074e26b                                 
  00014074dfaa: cmp      cx, 1                                       
  00014074dfae: je       0x14074dfc7                                 
  00014074dfb0: mov      ebx, 1                                      
  00014074dfb5: mov      rcx, r15                                    
  00014074dfb8: mov      edx, ebx                                    
  00014074dfba: call     0x14059c1a0                                   ; FUN_14059c1a0 (122B)
  00014074dfbf: mov      word ptr [r15 + 0xaa], bx                   
  00014074dfc7: xor      r13d, r13d                                  
  00014074dfca: cmp      qword ptr [rdi], r13                        
  00014074dfcd: je       0x14074e2a5                                 
  00014074dfd3: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074dfd7: lea      rdx, [r15 + 0x40]                           
  00014074dfdb: mov      qword ptr [rdi], r13                        
  00014074dfde: lea      r8, [rbp - 0x18]                            
  00014074dfe2: mov      rcx, qword ptr [rcx + 0x190]                
  00014074dfe9: call     0x141ccfac0                                   ; FUN_141ccfac0 (117B)
  00014074dfee: jmp      0x14074e2a5                                 
  00014074dff3: cmp      word ptr [r15 + 0xaa], 2                    
  00014074dffc: je       0x14074e018                                 
  00014074dffe: mov      ebx, 2                                      
  00014074e003: mov      rcx, r15                                    
  00014074e006: mov      edx, ebx                                    
  00014074e008: call     0x14059c1a0                                   ; FUN_14059c1a0 (122B)
  00014074e00d: mov      edx, dword ptr [rbp - 0x2c]                 
  00014074e010: mov      word ptr [r15 + 0xaa], bx                   
  00014074e018: cmp      r14d, 5                                     
  00014074e01c: jne      0x14074e032                                 
  00014074e01e: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e022: call     0x140733ed0                                   ; FUN_140733ed0 (208B)
  00014074e027: test     eax, eax                                    
  00014074e029: je       0x14074e737                                 
  00014074e02f: mov      edx, dword ptr [rbp - 0x2c]                 
  00014074e032: cmp      r14d, edx                                   
  00014074e035: je       0x14074e062                                 
  00014074e037: movzx    eax, word ptr [rbp - 0x2c]                  
  00014074e03b: mov      rcx, r15                                    
  00014074e03e: mov      r8d, dword ptr [rbp - 0x28]                 
  00014074e042: mov      edx, dword ptr [rbp - 0x24]                 
  00014074e045: mov      word ptr [r15 + 0xa8], ax                   
  00014074e04d: xor      eax, eax                                    
  00014074e04f: mov      qword ptr [r15 + 0xac], rax                 
  00014074e056: call     0x14074d700                                   ; FUN_14074d700 (370B)
  00014074e05b: xor      al, al                                      
  00014074e05d: jmp      0x14074e4bf                                 
  00014074e062: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e066: lea      r8, [r15 + 0xb8]                            
  00014074e06d: xor      eax, eax                                    
  00014074e06f: mov      edx, 0x400                                  
  00014074e074: mov      r9d, eax                                    
  00014074e077: call     0x14057a9d0                                   ; FUN_14057a9d0 (41B)
  00014074e07c: test     al, al                                      
  00014074e07e: jne      0x14074e091                                 
  00014074e080: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e084: call     0x140733ed0                                   ; FUN_140733ed0 (208B)
  00014074e089: test     eax, eax                                    
  00014074e08b: je       0x14074e737                                 
  00014074e091: mov      r8d, dword ptr [rbp - 0x28]                 
  00014074e095: mov      rcx, r15                                    
  00014074e098: mov      edx, dword ptr [rbp - 0x24]                 
  00014074e09b: call     0x14074d700                                   ; FUN_14074d700 (370B)
  00014074e0a0: xor      al, al                                      
  00014074e0a2: jmp      0x14074e4bf                                 
  00014074e0a7: mov      edx, dword ptr [rbp - 0x28]                 
  00014074e0aa: lea      r8, [r15 + 0x50]                            
  00014074e0ae: xor      ebx, ebx                                    
  00014074e0b0: mov      rcx, r13                                    
  00014074e0b3: mov      r9d, ebx                                    
  00014074e0b6: call     0x14074d160                                   ; FUN_14074d160 (184B)
  00014074e0bb: movzx    ecx, word ptr [r15 + 0xaa]                  
  00014074e0c3: test     al, al                                      
  00014074e0c5: je       0x14074e109                                 
  00014074e0c7: cmp      cx, 1                                       
  00014074e0cb: je       0x14074e0e6                                 
  00014074e0cd: mov      ebx, 1                                      
  00014074e0d2: mov      rcx, r15                                    
  00014074e0d5: mov      edx, ebx                                    
  00014074e0d7: call     0x14059c1a0                                   ; FUN_14059c1a0 (122B)
  00014074e0dc: mov      word ptr [r15 + 0xaa], bx                   
  00014074e0e4: xor      ebx, ebx                                    
  00014074e0e6: cmp      qword ptr [rdi], 0                          
  00014074e0ea: je       0x14074e120                                 
  00014074e0ec: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e0f0: lea      rdx, [r15 + 0x40]                           
  00014074e0f4: mov      qword ptr [rdi], rbx                        
  00014074e0f7: lea      r8, [rbp - 0x18]                            
  00014074e0fb: mov      rcx, qword ptr [rcx + 0x190]                
  00014074e102: call     0x141ccfac0                                   ; FUN_141ccfac0 (117B)
  00014074e107: jmp      0x14074e120                                 
  00014074e109: test     cx, cx                                      
  00014074e10c: je       0x14074e120                                 
  00014074e10e: xor      edx, edx                                    
  00014074e110: mov      rcx, r15                                    
  00014074e113: call     0x14059c1a0                                   ; FUN_14059c1a0 (122B)
  00014074e118: mov      word ptr [r15 + 0xaa], bx                   
  00014074e120: cmp      r14d, dword ptr [rbp - 0x2c]                
  00014074e124: je       0x14074e737                                 
  00014074e12a: movzx    eax, word ptr [rbp - 0x2c]                  
  00014074e12e: mov      word ptr [r15 + 0xa8], ax                   
  00014074e136: mov      qword ptr [r15 + 0xac], 0                   
  00014074e141: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e145: call     0x14073cdf0                                 
  00014074e14a: xor      al, al                                      
  00014074e14c: jmp      0x14074e4bf                                 
  00014074e151: lea      rdx, [rbp + 0x48]                           
  00014074e155: lea      rcx, [r15 + 0x50]                           
  00014074e159: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  00014074e15e: mov      r8d, dword ptr [rbp - 0x20]                 
  00014074e162: mov      rdx, rax                                    
  00014074e165: mov      rcx, r13                                    
  00014074e168: call     0x1405798b0                                   ; FUN_1405798b0 (464B)
  00014074e16d: movzx    ecx, word ptr [r15 + 0xaa]                  
  00014074e175: test     al, al                                      
  00014074e177: je       0x14074e1ba                                 
  00014074e179: cmp      cx, 1                                       
  00014074e17d: je       0x14074e196                                 
  00014074e17f: mov      ebx, 1                                      
  00014074e184: mov      rcx, r15                                    
  00014074e187: mov      edx, ebx                                    
  00014074e189: call     0x14059c1a0                                   ; FUN_14059c1a0 (122B)
  00014074e18e: mov      word ptr [r15 + 0xaa], bx                   
  00014074e196: xor      ebx, ebx                                    
  00014074e198: cmp      qword ptr [rdi], rbx                        
  00014074e19b: je       0x14074e1f0                                 
  00014074e19d: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e1a1: lea      rdx, [r15 + 0x40]                           
  00014074e1a5: mov      qword ptr [rdi], rbx                        
  00014074e1a8: lea      r8, [rbp - 0x18]                            
  00014074e1ac: mov      rcx, qword ptr [rcx + 0x190]                
  00014074e1b3: call     0x141ccfac0                                   ; FUN_141ccfac0 (117B)
  00014074e1b8: jmp      0x14074e1f0                                 
  00014074e1ba: test     cx, cx                                      
  00014074e1bd: je       0x14074e1d3                                 
  00014074e1bf: xor      edx, edx                                    
  00014074e1c1: mov      rcx, r15                                    
  00014074e1c4: call     0x14059c1a0                                   ; FUN_14059c1a0 (122B)
  00014074e1c9: xor      eax, eax                                    
  00014074e1cb: mov      word ptr [r15 + 0xaa], ax                   
  00014074e1d3: test     bl, bl                                      
  00014074e1d5: je       0x14074e1ee                                 
  00014074e1d7: mov      rax, qword ptr [rbp - 0x18]                 
  00014074e1db: lea      rdx, [r15 + 0x40]                           
  00014074e1df: lea      r8, [rbp - 0x18]                            
  00014074e1e3: mov      qword ptr [rdi], rax                        
  00014074e1e6: mov      rcx, r12                                    
  00014074e1e9: call     0x141ccfa80                                   ; FUN_141ccfa80 (59B)
  00014074e1ee: xor      ebx, ebx                                    
  00014074e1f0: cmp      r14d, dword ptr [rbp - 0x2c]                
  00014074e1f4: jne      0x14074e221                                 
  00014074e1f6: mov      eax, dword ptr [rbp - 0x20]                 
  00014074e1f9: cmp      dword ptr [r15 + 0xb0], eax                 
  00014074e200: jne      0x14074e224                                 
  00014074e202: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e206: lea      rdx, [r15 + 0x50]                           
  00014074e20a: add      rcx, 0x98                                   
  00014074e211: mov      r8d, ebx                                    
  00014074e214: call     0x14054d2c0                                   ; FUN_14054d2c0 (85B)
  00014074e219: test     al, al                                      
  00014074e21b: jne      0x14074e737                                 
  00014074e221: mov      eax, dword ptr [rbp - 0x20]                 
  00014074e224: movzx    ecx, word ptr [rbp - 0x2c]                  
  00014074e228: lea      rdx, [r15 + 0x50]                           
  00014074e22c: mov      word ptr [r15 + 0xa8], cx                   
  00014074e234: mov      r9d, 0x16b000                               
  00014074e23a: mov      dword ptr [r15 + 0xac], 0x16b000            
  00014074e245: mov      r8d, r9d                                    
  00014074e248: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e24c: mov      dword ptr [rsp + 0x28], 4                   
  00014074e254: mov      dword ptr [r15 + 0xb0], eax                 
  00014074e25b: mov      dword ptr [rsp + 0x20], eax                 
  00014074e25f: call     0x140733fa0                                   ; FUN_140733fa0 (103B)
  00014074e264: xor      al, al                                      
  00014074e266: jmp      0x14074e4bf                                 
  00014074e26b: test     cx, cx                                      
  00014074e26e: je       0x14074e287                                 
  00014074e270: xor      edx, edx                                    
  00014074e272: mov      rcx, r15                                    
  00014074e275: call     0x14059c1a0                                   ; FUN_14059c1a0 (122B)
  00014074e27a: xor      r13d, r13d                                  
  00014074e27d: mov      word ptr [r15 + 0xaa], r13w                 
  00014074e285: jmp      0x14074e28a                                 
  00014074e287: xor      r13d, r13d                                  
  00014074e28a: test     bl, bl                                      
  00014074e28c: je       0x14074e2a5                                 
  00014074e28e: mov      rax, qword ptr [rbp - 0x18]                 
  00014074e292: lea      rdx, [r15 + 0x40]                           
  00014074e296: lea      r8, [rbp - 0x18]                            
  00014074e29a: mov      qword ptr [rdi], rax                        
  00014074e29d: mov      rcx, r12                                    
  00014074e2a0: call     0x141ccfa80                                   ; FUN_141ccfa80 (59B)
  00014074e2a5: mov      r8d, dword ptr [rbp - 0x28]                 
  00014074e2a9: cmp      r14d, dword ptr [rbp - 0x2c]                
  00014074e2ad: jne      0x14074e2e3                                 
  00014074e2af: cmp      dword ptr [r15 + 0xac], r8d                 
  00014074e2b6: jne      0x14074e2e3                                 
  00014074e2b8: mov      eax, dword ptr [rbp - 0x20]                 
  00014074e2bb: cmp      dword ptr [r15 + 0xb0], eax                 
  00014074e2c2: jne      0x14074e2e3                                 
  00014074e2c4: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e2c8: lea      rdx, [r15 + 0x50]                           
  00014074e2cc: add      rcx, 0x98                                   
  00014074e2d3: mov      r8d, r13d                                   
  00014074e2d6: call     0x14054d2c0                                   ; FUN_14054d2c0 (85B)
  00014074e2db: test     al, al                                      
  00014074e2dd: jne      0x14074e31e                                 
  00014074e2df: mov      r8d, dword ptr [rbp - 0x28]                 
  00014074e2e3: movzx    eax, word ptr [rbp - 0x2c]                  
  00014074e2e7: lea      rdx, [r15 + 0x50]                           
  00014074e2eb: mov      word ptr [r15 + 0xa8], ax                   
  00014074e2f3: and      esi, 1                                      
  00014074e2f6: mov      eax, dword ptr [rbp - 0x20]                 
  00014074e2f9: or       esi, 4                                      
  00014074e2fc: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e300: mov      r9d, r8d                                    
  00014074e303: mov      dword ptr [rsp + 0x28], esi                 
  00014074e307: mov      dword ptr [rsp + 0x20], eax                 
  00014074e30b: mov      dword ptr [r15 + 0xac], r8d                 
  00014074e312: mov      dword ptr [r15 + 0xb0], eax                 
  00014074e319: call     0x140733fa0                                   ; FUN_140733fa0 (103B)
  00014074e31e: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e322: call     0x140733ed0                                   ; FUN_140733ed0 (208B)
  00014074e327: cmp      eax, 3                                      
  00014074e32a: je       0x14074e4bd                                 
  00014074e330: test     eax, eax                                    
  00014074e332: je       0x14074e4d0                                 
  00014074e338: cmp      eax, 2                                      
  00014074e33b: je       0x14074e737                                 
  00014074e341: cmp      eax, 6                                      
  00014074e344: jne      0x14074e35e                                 
  00014074e346: mov      rdx, qword ptr [r15 + 0x10]                 
  00014074e34a: mov      rcx, qword ptr [rdx + 0x198]                
  00014074e351: test     rcx, rcx                                    
  00014074e354: je       0x14074e35e                                 
  00014074e356: mov      r8, r15                                     
  00014074e359: call     0x141eaeaa0                                   ; FUN_141eaeaa0 (219B)
  00014074e35e: mov      rdx, qword ptr [r15 + 0x10]                 
  00014074e362: mov      eax, dword ptr [rip + 0x3841138]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014074e368: add      rdx, 0x110                                  
  00014074e36f: mov      qword ptr [rbp + 0x58], 0                   
  00014074e377: cmp      eax, 0xf                                    
  00014074e37a: ja       0x14074e44d                                 
  00014074e380: lea      rbx, [rip - 0x74e387]                         ; 0x140000000 
  00014074e387: mov      eax, dword ptr [rbx + rax*4 + 0x74e740]     
  00014074e38e: add      rax, rbx                                    
  00014074e391: jmp      rax                                         
  00014074e393: lea      rcx, [rbp + 0x58]                           
  00014074e397: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014074e44d: lea      rdx, [rbp + 0x48]                           
  00014074e451: lea      rcx, [r15 + 0x50]                           
  00014074e455: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  00014074e45a: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e45e: lea      rdx, [rbp + 0x48]                           
  00014074e462: mov      r14d, dword ptr [rax]                       
  00014074e465: mov      esi, dword ptr [rax + 4]                    
  00014074e468: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014074e46d: lea      rdx, [rbp + 0x50]                           
  00014074e471: lea      rcx, [r15 + 0x50]                           
  00014074e475: mov      edi, dword ptr [rax]                        
  00014074e477: call     0x14054d170                                   ; FUN_14054d170 (121B)
  00014074e47c: sub      esi, dword ptr [rbp + 0x5c]                 
  00014074e47f: sub      r14d, dword ptr [rbp + 0x58]                
  00014074e483: movsxd   rcx, esi                                    
  00014074e486: mov      ebx, dword ptr [rax]                        
  00014074e488: imul     rcx, rcx                                    
  00014074e48c: movsxd   rax, r14d                                   
  00014074e48f: imul     rax, rax                                    
  00014074e493: sar      rcx, 0xc                                    
  00014074e497: sar      rax, 0xc                                    
  00014074e49b: add      ecx, eax                                    
  00014074e49d: call     0x1401d5a10                                 
  00014074e4a2: mov      ecx, 0xfffffe00                             
  00014074e4a7: sub      ecx, edi                                    
  00014074e4a9: sub      ecx, ebx                                    
  00014074e4ab: add      eax, ecx                                    
  00014074e4ad: mov      rcx, qword ptr [rbp - 0x38]                 
  00014074e4b1: cmovs    eax, r13d                                   
  00014074e4b5: mov      dword ptr [rcx + 0x6c], eax                 
  00014074e4b8: or       byte ptr [r15 + 0x1d], 8                    
  00014074e4bd: mov      al, 1                                       
  00014074e4bf: add      rsp, 0x68                                   
  00014074e4c3: pop      r15                                         
  00014074e4c5: pop      r14                                         
  00014074e4c7: pop      r13                                         
  00014074e4c9: pop      r12                                         
  00014074e4cb: pop      rdi                                         
  00014074e4cc: pop      rsi                                         
  00014074e4cd: pop      rbx                                         
  00014074e4ce: pop      rbp                                         
  00014074e4cf: ret                                                  
  00014074e4d0: mov      rax, qword ptr [r15]                        
  00014074e4d3: mov      rcx, r15                                    
  00014074e4d6: call     qword ptr [rax + 0x48]                      
  00014074e4d9: cmp      eax, 1                                      
  00014074e4dc: jle      0x14074e737                                 
  00014074e4e2: lea      rdx, [rbp + 0x60]                           
  00014074e4e6: lea      rcx, [r15 + 0x50]                           
  00014074e4ea: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  00014074e4ef: mov      rdx, qword ptr [r15 + 0x10]                 
  00014074e4f3: lea      rbx, [rip - 0x74e4fa]                         ; 0x140000000 
  00014074e4fa: mov      eax, dword ptr [rip + 0x3840fa0]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014074e500: add      rdx, 0xc0                                   
  00014074e507: mov      qword ptr [rbp + 0x58], 0                   
  00014074e50f: cmp      eax, 0xf                                    
  00014074e512: ja       0x14074e5de                                 
  00014074e518: mov      ecx, dword ptr [rbx + rax*4 + 0x74e780]     
  00014074e51f: add      rcx, rbx                                    
  00014074e522: jmp      rcx                                         
  00014074e524: lea      rcx, [rbp + 0x58]                           
  00014074e528: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014074e5de: mov      ecx, dword ptr [rbp + 0x64]                 
  00014074e5e1: mov      eax, dword ptr [rbp + 0x60]                 
  00014074e5e4: xor      ecx, dword ptr [rbp + 0x5c]                 
  00014074e5e7: xor      eax, dword ptr [rbp + 0x58]                 
  00014074e5ea: or       ecx, eax                                    
  00014074e5ec: je       0x14074e737                                 
  00014074e5f2: mov      rdx, qword ptr [r15 + 0x10]                 
  00014074e5f6: mov      eax, dword ptr [rip + 0x3840ea4]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014074e5fc: add      rdx, 0x110                                  
  00014074e603: mov      qword ptr [rbp + 0x48], 0                   
  00014074e60b: cmp      eax, 0xf                                    
  00014074e60e: ja       0x14074e6da                                 
  00014074e614: mov      ecx, dword ptr [rbx + rax*4 + 0x74e7c0]     
  00014074e61b: add      rcx, rbx                                    
  00014074e61e: jmp      rcx                                         
  00014074e620: lea      rcx, [rbp + 0x48]                           
  00014074e624: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014074e6da: mov      r14d, dword ptr [rbp + 0x58]                
  00014074e6de: lea      rdx, [rbp + 0x48]                           
  00014074e6e2: mov      esi, dword ptr [rbp + 0x5c]                 
  00014074e6e5: mov      rcx, qword ptr [r15 + 0x10]                 
  00014074e6e9: sub      r14d, dword ptr [rbp + 0x48]                
  00014074e6ed: sub      esi, dword ptr [rbp + 0x4c]                 
  00014074e6f0: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014074e6f5: lea      rdx, [rbp + 0x50]                           
  00014074e6f9: lea      rcx, [r15 + 0x50]                           
  00014074e6fd: mov      edi, dword ptr [rax]                        
  00014074e6ff: call     0x14054d170                                   ; FUN_14054d170 (121B)
  00014074e704: movsxd   rcx, r14d                                   
  00014074e707: imul     rcx, rcx                                    
  00014074e70b: mov      ebx, dword ptr [rax]                        
  00014074e70d: movsxd   rax, esi                                    
  00014074e710: imul     rax, rax                                    
  00014074e714: add      rcx, rax                                    
  00014074e717: call     0x1401d7160                                   ; FUN_1401d7160 (345B)
  00014074e71c: mov      ecx, 0xfffffe00                             
  00014074e721: sub      ecx, edi                                    
  00014074e723: sub      ecx, ebx                                    
  00014074e725: add      eax, ecx                                    
  00014074e727: mov      rcx, qword ptr [rbp - 0x38]                 
  00014074e72b: cmovs    eax, r13d                                   
  00014074e72f: mov      dword ptr [rcx + 0x6c], eax                 
  00014074e732: or       byte ptr [r15 + 0x1d], 8                    
  00014074e737: xor      al, al                                      
  00014074e739: jmp      0x14074e4bf                                 
  00014074e73e: nop                                                  
  00014074e740: xchg     ebx, eax                                    
  00014074e741: jrcxz    0x14074e7b7                                 
  00014074e743: add      byte ptr [rcx - 0x50ff8b1d], ah             
  00014074e749: jrcxz    0x14074e7bf                                 
  00014074e74b: add      byte ptr [rbp - 0x34ff8b1d], bh             
  00014074e751: jrcxz    0x14074e7c7                                 
  00014074e753: add      dh, dl                                      
  00014074e755: jrcxz    0x14074e7cb                                 
  00014074e757: add      cl, ah                                      
  00014074e759: jrcxz    0x14074e7cf                                 
  00014074e75b: add      ah, ch                                      
  00014074e75d: jrcxz    0x14074e7d3                                 
  00014074e75f: add      bh, dh                                      
  00014074e761: jrcxz    0x14074e7d7                                 
  00014074e763: add      byte ptr [rdx], al                          
  00014074e765: in       al, 0x74                                    
  00014074e767: add      byte ptr [rip + 0x180074e4], cl               ; 0x158755c51 
  00014074e76d: in       al, 0x74                                    
  00014074e76f: add      byte ptr [rbx], ah                          
  00014074e771: in       al, 0x74                                    
  00014074e773: add      byte ptr [rsi], ch                          
  00014074e775: in       al, 0x74                                    
  00014074e777: add      byte ptr [rcx], bh                          
  00014074e779: in       al, 0x74                                    
  00014074e77b: add      byte ptr [rsp + riz*8 + 0x74], al           
  00014074e77f: add      byte ptr [riz*8 - 0x1acdff8c], ah           
  00014074e786: je       0x14074e788                                 
  00014074e788: in       eax, 0x74                                   
  00014074e78b: add      byte ptr [rsi - 0x1b], cl                   
  00014074e78e: je       0x14074e790                                 
  00014074e790: pop      rsp                                         
  00014074e791: in       eax, 0x74                                   
  00014074e793: add      byte ptr [rdi - 0x1b], ah                   
  00014074e796: je       0x14074e798                                 
  00014074e798: jb       0x14074e77f                                 
  00014074e79a: je       0x14074e79c                                 
  00014074e79c: jge      0x14074e783                                 
  00014074e79e: je       0x14074e7a0                                 
  00014074e7a0: mov      ch, ah                                      
  00014074e7a2: je       0x14074e7a4                                 
  00014074e7a4: xchg     ebx, eax                                    
  00014074e7a5: in       eax, 0x74                                   
  00014074e7a7: add      byte ptr [rsi - 0x56ff8b1b], bl             
  00014074e7ad: in       eax, 0x74                                   
  00014074e7af: add      byte ptr [rbp + riz*8 - 0x1a40ff8c], dh     
  00014074e7b6: je       0x14074e7b8                                 
  00014074e7b8: retf     0x74e5                                      
  00014074e7bb: add      ch, dl                                      
  00014074e7bd: in       eax, 0x74                                   
  00014074e7bf: add      byte ptr [rax], ah                          
  00014074e7c1: out      0x74, al                                    
  00014074e7c3: add      byte ptr [rsi], ch                          
  00014074e7c5: out      0x74, al                                    
  00014074e7c7: add      byte ptr [rsi + riz*8], bh                  
  00014074e7ca: je       0x14074e7cc                                 
  00014074e7cc: out      0x74, al                                    
  00014074e7cf: add      byte ptr [rax - 0x1a], bl                   
  00014074e7d2: je       0x14074e7d4                                 
  00014074e7d4: movsxd   esp, esi                                    
  00014074e7d6: je       0x14074e7d8                                 
  00014074e7d8: outsb    dx, byte ptr [rsi]                          
  00014074e7d9: out      0x74, al                                    
  00014074e7db: add      byte ptr [rcx - 0x1a], bh                   
  00014074e7de: je       0x14074e7e0                                 
  00014074e7e0: test     dh, ah                                      
  00014074e7e2: je       0x14074e7e4                                 

=== FUN_1407c5a20 @ 0x1407c5a20 [0x1407c5a20..0x1407c5acb, total=171B, showing=171B] ===
  0001407c5a20: push     rsi                                         
  0001407c5a22: sub      rsp, 0x60                                   
  0001407c5a26: xor      r8d, r8d                                    
  0001407c5a29: xor      edx, edx                                    
  0001407c5a2b: mov      rsi, rcx                                    
  0001407c5a2e: call     0x1407c63e0                                   ; FUN_1407c63e0 (159B)
  0001407c5a33: mov      rdx, qword ptr [rsi]                        
  0001407c5a36: mov      rcx, rsi                                    
  0001407c5a39: mov      r8, qword ptr [rdx + 0x68]                  
  0001407c5a3d: test     al, al                                      
  0001407c5a3f: jne      0x1407c5a66                                 
  0001407c5a41: call     r8                                          
  0001407c5a44: test     al, al                                      
  0001407c5a46: jne      0x1407c5a51                                 
  0001407c5a48: mov      rcx, qword ptr [rsi + 0x10]                 
  0001407c5a4c: call     0x14073cdf0                                 
  0001407c5a51: mov      rcx, rsi                                    
  0001407c5a54: call     0x1407c6600                                   ; FUN_1407c6600 (265B)
  0001407c5a59: mov      rcx, rsi                                    
  0001407c5a5c: add      rsp, 0x60                                   
  0001407c5a60: pop      rsi                                         
  0001407c5a61: jmp      0x1407be4f0                                   ; FUN_1407be4f0 (124B)
  0001407c5a66: call     r8                                          
  0001407c5a69: test     al, al                                      
  0001407c5a6b: je       0x1407c5ac8                                 
  0001407c5a6d: mov      eax, dword ptr [rsi + 0xb0]                 
  0001407c5a73: lea      r9, [rsi + 0xa8]                            
  0001407c5a7a: mov      r8, qword ptr [rsi + 0x10]                  
  0001407c5a7e: lea      rdx, [rsi + 0x40]                           
  0001407c5a82: mov      byte ptr [rsp + 0x28], 1                    
  0001407c5a87: lea      rcx, [rsp + 0x30]                           
  0001407c5a8c: mov      dword ptr [rsp + 0x20], eax                 
  0001407c5a90: call     0x1407c2540                                   ; FUN_1407c2540 (109B)
  0001407c5a95: mov      rcx, rsi                                    
  0001407c5a98: cmp      dword ptr [rax], 0                          
  0001407c5a9b: jne      0x1407c5a5c                                 
  0001407c5a9d: mov      rax, qword ptr [rsi]                        
  0001407c5aa0: call     qword ptr [rax + 0x68]                      
  0001407c5aa3: test     al, al                                      
  0001407c5aa5: jne      0x1407c5ab0                                 
  0001407c5aa7: mov      rcx, qword ptr [rsi + 0x10]                 
  0001407c5aab: call     0x14073cdf0                                 
  0001407c5ab0: mov      rcx, rsi                                    
  0001407c5ab3: call     0x1407c6600                                   ; FUN_1407c6600 (265B)
  0001407c5ab8: mov      rcx, rsi                                    
  0001407c5abb: call     0x1407c64f0                                   ; FUN_1407c64f0 (97B)
  0001407c5ac0: mov      al, 1                                       
  0001407c5ac2: add      rsp, 0x60                                   
  0001407c5ac6: pop      rsi                                         
  0001407c5ac7: ret                                                  
  0001407c5ac8: mov      rcx, rsi                                    

=== FUN_1407c5620 @ 0x1407c5620 [0x1407c5620..0x1407c576a, total=330B, showing=330B] ===
  0001407c5620: mov      qword ptr [rsp + 0x10], rbx                 
  0001407c5625: mov      qword ptr [rsp + 0x18], rsi                 
  0001407c562a: push     rdi                                         
  0001407c562b: sub      rsp, 0xe0                                   
  0001407c5632: mov      rsi, rcx                                    
  0001407c5635: mov      rbx, r8                                     
  0001407c5638: lea      rcx, [rsp + 0x30]                           
  0001407c563d: mov      rdi, rdx                                    
  0001407c5640: call     0x1404fe6c0                                   ; FUN_1404fe6c0 (142B)
  0001407c5645: xorps    xmm0, xmm0                                  
  0001407c5648: mov      qword ptr [rsp + 0xa8], 0                   
  0001407c5654: mov      rdx, rdi                                    
  0001407c5657: movdqa   xmmword ptr [rsp + 0xb0], xmm0              
  0001407c5660: lea      rcx, [rsp + 0x30]                           
  0001407c5665: movdqa   xmmword ptr [rsp + 0xd0], xmm0              
  0001407c566e: mov      qword ptr [rsp + 0xc0], 0                   
  0001407c567a: mov      word ptr [rsp + 0xc8], 0x1010               
  0001407c5684: mov      byte ptr [rsp + 0xca], 0x3f                 
  0001407c568c: call     0x14023b790                                   ; FUN_14023b790 (228B)
  0001407c5691: mov      rcx, qword ptr [rsi + 0x10]                 
  0001407c5695: lea      r8, [rsi + 0x40]                            
  0001407c5699: mov      rax, qword ptr [rsi + 0x38]                 
  0001407c569d: lea      rdx, [rsi + 0xa8]                           
  0001407c56a4: mov      qword ptr [rsp + 0xa8], rax                 
  0001407c56ac: lea      r9, [rsp + 0x44]                            
  0001407c56b1: mov      qword ptr [rsp + 0xb8], rcx                 
  0001407c56b9: movzx    eax, byte ptr [rcx + 0x44]                  
  0001407c56bd: mov      byte ptr [rsp + 0xc8], al                   
  0001407c56c4: movzx    eax, byte ptr [rsi + 0x82]                  
  0001407c56cb: mov      byte ptr [rsp + 0xc9], al                   
  0001407c56d2: movzx    eax, byte ptr [rbx]                         
  0001407c56d5: mov      byte ptr [rsp + 0xca], al                   
  0001407c56dc: call     0x1407be240                                   ; FUN_1407be240 (119B)
  0001407c56e1: lea      rcx, [rsp + 0x30]                           
  0001407c56e6: call     0x140767bb0                                   ; FUN_140767bb0 (3380B)
  0001407c56eb: mov      rax, qword ptr [rip + 0x37caba6]              ; 0x143f90298 DAT_143f90298 (.bss)
  0001407c56f2: xor      r9d, r9d                                    
  0001407c56f5: movzx    edx, byte ptr [rsi + 0x82]                  
  0001407c56fc: mov      rcx, qword ptr [rax + 0x6f8]                
  0001407c5703: lea      r8d, [r9 + 2]                               
  0001407c5707: lea      rax, [rsp + 0xf0]                           
  0001407c570f: mov      byte ptr [rsp + 0xf0], 3                    
  0001407c5717: mov      qword ptr [rsp + 0x28], rax                 
  0001407c571c: mov      qword ptr [rsp + 0x20], rdi                 
  0001407c5721: call     0x14056e750                                   ; FUN_14056e750 (80B)
  0001407c5726: mov      rcx, qword ptr [rsp + 0x90]                 
  0001407c572e: test     rcx, rcx                                    
  0001407c5731: je       0x1407c5745                                 
  0001407c5733: mov      rax, qword ptr [rcx]                        
  0001407c5736: call     qword ptr [rax + 0x18]                      
  0001407c5739: mov      qword ptr [rsp + 0x90], 0                   
  0001407c5745: mov      rcx, qword ptr [rsp + 0x70]                 
  0001407c574a: test     rcx, rcx                                    
  0001407c574d: je       0x1407c5755                                 
  0001407c574f: mov      rax, qword ptr [rcx]                        
  0001407c5752: call     qword ptr [rax + 0x18]                      
  0001407c5755: lea      r11, [rsp + 0xe0]                           
  0001407c575d: mov      rbx, qword ptr [r11 + 0x18]                 
  0001407c5761: mov      rsi, qword ptr [r11 + 0x20]                 
  0001407c5765: mov      rsp, r11                                    
  0001407c5768: pop      rdi                                         
  0001407c5769: ret                                                  

=== FUN_1407c6600 @ 0x1407c6600 [0x1407c6600..0x1407c6709, total=265B, showing=265B] ===
  0001407c6600: mov      qword ptr [rsp + 0x10], rbx                 
  0001407c6605: mov      qword ptr [rsp + 0x18], rsi                 
  0001407c660a: push     rdi                                         
  0001407c660b: sub      rsp, 0x30                                   
  0001407c660f: mov      rax, qword ptr [rcx]                        
  0001407c6612: lea      rdx, [rsp + 0x40]                           
  0001407c6617: mov      rbx, qword ptr [rcx + 0x38]                 
  0001407c661b: mov      rdi, rcx                                    
  0001407c661e: call     qword ptr [rax + 0x160]                     
  0001407c6624: movsxd   rdx, dword ptr [rdi + 0xbc]                 
  0001407c662b: lea      rsi, [rip - 0x7c6632]                         ; 0x140000000 
  0001407c6632: xor      r9d, r9d                                    
  0001407c6635: mov      qword ptr [rsp + 0x20], rax                 
  0001407c663a: mov      rcx, rbx                                    
  0001407c663d: lea      r8, [rdx + rdx*4]                           
  0001407c6641: lea      rdx, [rsi + 0x443aea0]                      
  0001407c6648: lea      rdx, [rdx + r8*8]                           
  0001407c664c: xor      r8d, r8d                                    
  0001407c664f: call     0x1405a4a80                                   ; FUN_1405a4a80 (244B)
  0001407c6654: mov      rcx, qword ptr [rsp + 0x40]                 
  0001407c6659: test     rcx, rcx                                    
  0001407c665c: je       0x1407c6664                                 
  0001407c665e: mov      rax, qword ptr [rcx]                        
  0001407c6661: call     qword ptr [rax + 0x18]                      
  0001407c6664: mov      rax, qword ptr [rdi]                        
  0001407c6667: lea      rdx, [rsp + 0x40]                           
  0001407c666c: mov      rbx, qword ptr [rdi + 0x38]                 
  0001407c6670: mov      rcx, rdi                                    
  0001407c6673: call     qword ptr [rax + 0x160]                     
  0001407c6679: movsxd   rdx, dword ptr [rdi + 0xbc]                 
  0001407c6680: lea      r8, [rdi + 0x40]                            
  0001407c6684: mov      rcx, rbx                                    
  0001407c6687: mov      qword ptr [rsp + 0x20], rax                 
  0001407c668c: lea      r9, [rdx + rdx*4]                           
  0001407c6690: lea      rdx, [rsi + 0x443afe0]                      
  0001407c6697: lea      rdx, [rdx + r9*8]                           
  0001407c669b: xor      r9d, r9d                                    
  0001407c669e: call     0x1405a4a80                                   ; FUN_1405a4a80 (244B)
  0001407c66a3: mov      rcx, qword ptr [rsp + 0x40]                 
  0001407c66a8: test     rcx, rcx                                    
  0001407c66ab: je       0x1407c66b3                                 
  0001407c66ad: mov      rax, qword ptr [rcx]                        
  0001407c66b0: call     qword ptr [rax + 0x18]                      
  0001407c66b3: cmp      qword ptr [rdi + 0xc8], 0                   
  0001407c66bb: je       0x1407c66f0                                 
  0001407c66bd: movzx    eax, byte ptr [rdi + 0x70]                  
  0001407c66c1: shr      al, 5                                       
  0001407c66c4: test     al, 1                                       
  0001407c66c6: je       0x1407c66f0                                 
  0001407c66c8: movzx    eax, byte ptr [rdi + 0x70]                  
  0001407c66cc: lea      rcx, [rdi + 0x50]                           
  0001407c66d0: shr      al, 6                                       
  0001407c66d3: test     al, 1                                       
  0001407c66d5: je       0x1407c66f0                                 
  0001407c66d7: call     0x14054de10                                   ; FUN_14054de10 (103B)
  0001407c66dc: test     rax, rax                                    
  0001407c66df: je       0x1407c66f0                                 
  0001407c66e1: mov      rdx, qword ptr [rdi + 0xc8]                 
  0001407c66e8: mov      rcx, rax                                    
  0001407c66eb: call     0x14057b9a0                                 
  0001407c66f0: xor      edx, edx                                    
  0001407c66f2: mov      rcx, rdi                                    
  0001407c66f5: mov      rbx, qword ptr [rsp + 0x48]                 
  0001407c66fa: mov      rsi, qword ptr [rsp + 0x50]                 
  0001407c66ff: add      rsp, 0x30                                   
  0001407c6703: pop      rdi                                         
  0001407c6704: jmp      0x1407bc660                                   ; FUN_1407bc660 (52B)
