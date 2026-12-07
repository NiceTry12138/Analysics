
=== FUN_141cd1270 @ 0x141cd1270 [0x141cd1270..0x141cd12b8, total=72B, showing=72B] ===
  000141cd1270: mov      qword ptr [rsp + 8], rbx                    
  000141cd1275: push     rdi                                         
  000141cd1276: sub      rsp, 0x20                                   
  000141cd127a: mov      ebx, edx                                    
  000141cd127c: mov      rdi, rcx                                    
  000141cd127f: call     0x140562c30                                   ; FUN_140562c30 (70B)
  000141cd1284: mov      edx, dword ptr [rdi + 0x2f0]                
  000141cd128a: movd     xmm0, ebx                                   
  000141cd128e: mov      rbx, qword ptr [rsp + 0x30]                 
  000141cd1293: cvtdq2ps xmm0, xmm0                                  
  000141cd1296: mov      dword ptr [rdi + 0x2f4], edx                
  000141cd129c: mov      dword ptr [rdi + 0x2fc], eax                
  000141cd12a2: mulss    xmm0, dword ptr [rip + 0xde42da]              ; 0x142ab5584 .rdata 0x142ab5584 (u32=0x39800000, f32=0.00024414, f64=7.7031e-27)
  000141cd12aa: movss    dword ptr [rdi + 0x2f0], xmm0               
  000141cd12b2: add      rsp, 0x20                                   
  000141cd12b6: pop      rdi                                         
  000141cd12b7: ret                                                  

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

=== FUN_140740fe0 @ 0x140740fe0 [0x140740fe0..0x1407410ef, total=271B, showing=271B] ===
  000140740fe0: mov      qword ptr [rsp + 8], rbx                    
  000140740fe5: push     rdi                                         
  000140740fe6: sub      rsp, 0x40                                   
  000140740fea: inc      dword ptr [rip + 0x3c295f0]                   ; 0x14436a5e0 DAT_14436a5e0 (.bss)
  000140740ff0: mov      rbx, rdx                                    
  000140740ff3: cmp      byte ptr [rcx + 0x4c], 0                    
  000140740ff7: jg       0x140741050                                 
  000140740ff9: test     byte ptr [rcx + 0x34], 1                    
  000140740ffd: jne      0x140741050                                 
  000140740fff: mov      rcx, rdx                                    
  000140741002: call     0x14059c100                                 
  000140741007: mov      rcx, rbx                                    
  00014074100a: call     0x14059c000                                   ; FUN_14059c000 (63B)
  00014074100f: mov      rcx, rbx                                    
  000140741012: call     0x14059bf40                                   ; FUN_14059bf40 (62B)
  000140741017: mov      rax, qword ptr [rip + 0x3c295ca]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  00014074101e: lea      rdx, [rbx + 8]                              
  000140741022: mov      r8, rdx                                     
  000140741025: or       r8, 1                                       
  000140741029: test     rax, rax                                    
  00014074102c: je       0x140741044                                 
  00014074102e: mov      rcx, qword ptr [rax]                        
  000140741031: and      rcx, 0xfffffffffffffffe                     
  000140741035: mov      qword ptr [rdx], rcx                        
  000140741038: mov      rax, qword ptr [rip + 0x3c295a9]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  00014074103f: mov      qword ptr [rax], r8                         
  000140741042: jmp      0x140741096                                 
  000140741044: mov      qword ptr [rip + 0x3c2959d], rdx              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  00014074104b: mov      qword ptr [rdx], r8                         
  00014074104e: jmp      0x140741096                                 
  000140741050: lea      rdi, [rcx + 0x20]                           
  000140741054: mov      rdx, rdi                                    
  000140741057: lea      rcx, [rsp + 0x20]                           
  00014074105c: call     0x14073e200                                   ; FUN_14073e200 (50B)
  000140741061: mov      rax, qword ptr [rdi]                        
  000140741064: lea      rcx, [rbx + 8]                              
  000140741068: mov      rdx, rcx                                    
  00014074106b: or       rdx, 1                                      
  00014074106f: test     rax, rax                                    
  000140741072: je       0x140741086                                 
  000140741074: mov      rax, qword ptr [rax]                        
  000140741077: and      rax, 0xfffffffffffffffe                     
  00014074107b: mov      qword ptr [rcx], rax                        
  00014074107e: mov      rax, qword ptr [rdi]                        
  000140741081: mov      qword ptr [rax], rdx                        
  000140741084: jmp      0x14074108c                                 
  000140741086: mov      qword ptr [rdi], rcx                        
  000140741089: mov      qword ptr [rcx], rdx                        
  00014074108c: lea      rcx, [rsp + 0x20]                           
  000140741091: call     0x14073e3c0                                   ; FUN_14073e3c0 (269B)
  000140741096: add      dword ptr [rip + 0x3c29543], -1               ; 0x14436a5e0 DAT_14436a5e0 (.bss)
  00014074109d: jne      0x1407410e4                                 
  00014074109f: mov      rax, qword ptr [rip + 0x3c29542]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  0001407410a6: xor      edi, edi                                    
  0001407410a8: test     rax, rax                                    
  0001407410ab: je       0x1407410dd                                 
  0001407410ad: mov      rcx, qword ptr [rax]                        
  0001407410b0: and      rcx, 0xfffffffffffffffe                     
  0001407410b4: je       0x1407410dd                                 
  0001407410b6: test     byte ptr [rcx], 1                           
  0001407410b9: mov      rbx, rdi                                    
  0001407410bc: jne      0x1407410c1                                 
  0001407410be: mov      rbx, qword ptr [rcx]                        
  0001407410c1: mov      qword ptr [rcx], rdi                        
  0001407410c4: add      rcx, -8                                     
  0001407410c8: je       0x1407410d5                                 
  0001407410ca: mov      rax, qword ptr [rcx]                        
  0001407410cd: mov      edx, 1                                      
  0001407410d2: call     qword ptr [rax + 0x10]                      
  0001407410d5: mov      rcx, rbx                                    
  0001407410d8: test     rbx, rbx                                    
  0001407410db: jne      0x1407410b6                                 
  0001407410dd: mov      qword ptr [rip + 0x3c29504], rdi              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  0001407410e4: mov      rbx, qword ptr [rsp + 0x50]                 
  0001407410e9: add      rsp, 0x40                                   
  0001407410ed: pop      rdi                                         
  0001407410ee: ret                                                  

=== FUN_14073ffce @ 0x14073ffd0 [0x14073ffce..0x14073ffd9, total=11B, showing=9B] ===
  00014073ffd0: jo       0x14073ffe2                                 
  00014073ffd2: mov      rsi, rcx                                    
  00014073ffd5: mov      qword ptr [rax + 0x18], rdi                 

=== FUN_14071ce70 @ 0x14071ce70 [0x14071ce70..0x14071cf4a, total=218B, showing=218B] ===
  00014071ce70: push     rbx                                         
  00014071ce72: sub      rsp, 0x40                                   
  00014071ce76: mov      rax, qword ptr [rcx + 0x18]                 
  00014071ce7a: mov      rbx, rcx                                    
  00014071ce7d: test     rax, rax                                    
  00014071ce80: je       0x14071cf44                                 
  00014071ce86: mov      qword ptr [rsp + 0x20], rcx                 
  00014071ce8b: lea      rcx, [rsp + 0x20]                           
  00014071ce90: mov      rax, qword ptr [rax]                        
  00014071ce93: and      rax, 0xfffffffffffffffe                     
  00014071ce97: mov      byte ptr [rsp + 0x30], 0                    
  00014071ce9c: mov      qword ptr [rsp + 0x28], rax                 
  00014071cea1: call     0x140766aa0                                 
  00014071cea6: mov      rdx, qword ptr [rsp + 0x28]                 
  00014071ceab: test     rdx, rdx                                    
  00014071ceae: je       0x14071ced7                                 
  00014071ceb0: movzx    eax, byte ptr [rsp + 0x30]                  
  00014071ceb5: mov      rcx, qword ptr [rdx + rax*8 + 8]            
  00014071ceba: mov      rax, qword ptr [rcx]                        
  00014071cebd: call     qword ptr [rax + 0xe8]                      
  00014071cec3: lea      rcx, [rsp + 0x20]                           
  00014071cec8: call     0x140766b90                                 
  00014071cecd: mov      rdx, qword ptr [rsp + 0x28]                 
  00014071ced2: test     rdx, rdx                                    
  00014071ced5: jne      0x14071ceb0                                 
  00014071ced7: mov      rcx, qword ptr [rbx + 0x18]                 
  00014071cedb: mov      qword ptr [rsp + 0x20], rbx                 
  00014071cee0: test     rcx, rcx                                    
  00014071cee3: je       0x14071ceec                                 
  00014071cee5: mov      rcx, qword ptr [rcx]                        
  00014071cee8: and      rcx, 0xfffffffffffffffe                     
  00014071ceec: xor      al, al                                      
  00014071ceee: mov      qword ptr [rsp + 0x28], rcx                 
  00014071cef3: mov      word ptr [rsp + 0x30], 0                    
  00014071cefa: test     rcx, rcx                                    
  00014071cefd: je       0x14071cf44                                 
  00014071ceff: nop                                                  
  00014071cf00: movzx    eax, al                                     
  00014071cf03: mov      rbx, qword ptr [rcx + rax*8 + 8]            
  00014071cf08: mov      rcx, rbx                                    
  00014071cf0b: mov      rax, qword ptr [rbx]                        
  00014071cf0e: call     qword ptr [rax + 0x40]                      
  00014071cf11: test     byte ptr [rbx + 0x68], 2                    
  00014071cf15: je       0x14071cf29                                 
  00014071cf17: lea      rcx, [rsp + 0x20]                           
  00014071cf1c: call     0x1407668f0                                   ; FUN_1407668f0 (89B)
  00014071cf21: mov      rcx, rbx                                    
  00014071cf24: call     0x1405b4910                                   ; FUN_1405b4910 (137B)
  00014071cf29: lea      rcx, [rsp + 0x20]                           
  00014071cf2e: call     0x140766b00                                 
  00014071cf33: mov      rcx, qword ptr [rsp + 0x28]                 
  00014071cf38: test     rcx, rcx                                    
  00014071cf3b: je       0x14071cf44                                 
  00014071cf3d: movzx    eax, byte ptr [rsp + 0x30]                  
  00014071cf42: jmp      0x14071cf00                                 
  00014071cf44: add      rsp, 0x40                                   
  00014071cf48: pop      rbx                                         
  00014071cf49: ret                                                  

=== FUN_14071bb70 @ 0x14071bb70 [0x14071bb70..0x14071bc00, total=144B, showing=144B] ===
  00014071bb70: push     rbx                                         
  00014071bb72: sub      rsp, 0x40                                   
  00014071bb76: mov      rax, qword ptr [rcx + 0x18]                 
  00014071bb7a: mov      rbx, rdx                                    
  00014071bb7d: mov      qword ptr [rsp + 0x20], rcx                 
  00014071bb82: test     rax, rax                                    
  00014071bb85: je       0x14071bb95                                 
  00014071bb87: mov      rax, qword ptr [rax]                        
  00014071bb8a: and      rax, 0xfffffffffffffffe                     
  00014071bb8e: mov      qword ptr [rsp + 0x28], rax                 
  00014071bb93: jmp      0x14071bb9e                                 
  00014071bb95: mov      qword ptr [rsp + 0x28], 0                   
  00014071bb9e: lea      rcx, [rsp + 0x20]                           
  00014071bba3: mov      byte ptr [rsp + 0x30], 0                    
  00014071bba8: call     0x140766aa0                                 
  00014071bbad: mov      r8, qword ptr [rsp + 0x28]                  
  00014071bbb2: test     r8, r8                                      
  00014071bbb5: je       0x14071bbfa                                 
  00014071bbb7: nop      word ptr [rax + rax]                        
  00014071bbc0: mov      edx, dword ptr [rbx]                        
  00014071bbc2: mov      eax, 1                                      
  00014071bbc7: movzx    ecx, byte ptr [rsp + 0x30]                  
  00014071bbcc: shl      al, cl                                      
  00014071bbce: test     byte ptr [rdx + r8 + 0x62], al              
  00014071bbd3: je       0x14071bbe6                                 
  00014071bbd5: mov      rcx, qword ptr [r8 + rcx*8 + 8]             
  00014071bbda: mov      rdx, rbx                                    
  00014071bbdd: mov      rax, qword ptr [rcx]                        
  00014071bbe0: call     qword ptr [rax + 0x128]                     
  00014071bbe6: lea      rcx, [rsp + 0x20]                           
  00014071bbeb: call     0x140766b90                                 
  00014071bbf0: mov      r8, qword ptr [rsp + 0x28]                  
  00014071bbf5: test     r8, r8                                      
  00014071bbf8: jne      0x14071bbc0                                 
  00014071bbfa: add      rsp, 0x40                                   
  00014071bbfe: pop      rbx                                         
  00014071bbff: ret                                                  
