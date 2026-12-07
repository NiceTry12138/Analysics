
=== FUN_1408ec630 @ 0x1408ec630 [0x1408ec630..0x1408ecd23, total=1779B, showing=1779B] ===
  0001408ec630: mov      qword ptr [rsp + 0x20], r9                  
  0001408ec635: mov      qword ptr [rsp + 0x18], r8                  
  0001408ec63a: mov      qword ptr [rsp + 0x10], rdx                 
  0001408ec63f: mov      qword ptr [rsp + 8], rcx                    
  0001408ec644: push     rbp                                         
  0001408ec645: push     rbx                                         
  0001408ec646: push     rsi                                         
  0001408ec647: push     rdi                                         
  0001408ec648: push     r12                                         
  0001408ec64a: push     r13                                         
  0001408ec64c: push     r14                                         
  0001408ec64e: push     r15                                         
  0001408ec650: lea      rbp, [rsp - 0x708]                          
  0001408ec658: sub      rsp, 0x808                                  
  0001408ec65f: xor      r13d, r13d                                  
  0001408ec662: mov      rdi, rdx                                    
  0001408ec665: mov      dword ptr [r8], r13d                        
  0001408ec668: mov      rbx, rcx                                    
  0001408ec66b: mov      dword ptr [r9], 5                           
  0001408ec672: cmp      dword ptr [rdx], 1                          
  0001408ec675: jl       0x1408ee187                                 
  0001408ec67b: mov      eax, dword ptr [rcx + 0x48]                 
  0001408ec67e: shr      eax, 0xa                                    
  0001408ec681: not      al                                          
  0001408ec683: test     al, 1                                       
  0001408ec685: jne      0x1408ee187                                 
  0001408ec68b: cmp      byte ptr [rcx + 0x4d], r13b                 
  0001408ec68f: jg       0x1408ee187                                 
  0001408ec695: lea      rax, [rcx + 0x10]                           
  0001408ec699: mov      rcx, qword ptr [rcx + 0x10]                 
  0001408ec69d: mov      qword ptr [rsp + 0x78], rax                 
  0001408ec6a2: call     0x14057c330                                   ; FUN_14057c330 (103B)
  0001408ec6a7: lea      rdx, [rbp - 0x20]                           
  0001408ec6ab: mov      qword ptr [rsp + 0x48], rax                 
  0001408ec6b0: mov      rcx, rbx                                    
  0001408ec6b3: mov      r12, rax                                    
  0001408ec6b6: call     0x1408ee580                                   ; FUN_1408ee580 (175B)
  0001408ec6bb: mov      rcx, qword ptr [rbx + 8]                    
  0001408ec6bf: lea      r10, [rbx + 8]                              
  0001408ec6c3: mov      r9, qword ptr [rbp - 0x20]                  
  0001408ec6c7: mov      rdx, qword ptr [rbp - 0x18]                 
  0001408ec6cb: shl      rcx, 5                                      
  0001408ec6cf: mov      qword ptr [rbp - 0x58], r10                 
  0001408ec6d3: or       r9, qword ptr [rcx + 0xe0]                  
  0001408ec6da: or       rdx, qword ptr [rcx + 0xe8]                 
  0001408ec6e1: mov      r8, r9                                      
  0001408ec6e4: test     r9, r9                                      
  0001408ec6e7: je       0x1408ec73b                                 
  0001408ec6e9: mov      rcx, rdx                                    
  0001408ec6ec: movzx    eax, r9b                                    
  0001408ec6f0: shr      al, 1                                       
  0001408ec6f2: or       rcx, 0x1c                                   
  0001408ec6f6: and      al, 1                                       
  0001408ec6f8: movzx    eax, r9b                                    
  0001408ec6fc: cmove    rcx, rdx                                    
  0001408ec700: shr      al, 2                                       
  0001408ec703: mov      rdx, rcx                                    
  0001408ec706: or       rdx, 0x1a                                   
  0001408ec70a: and      al, 1                                       
  0001408ec70c: movzx    eax, r9b                                    
  0001408ec710: cmove    rdx, rcx                                    
  0001408ec714: shr      al, 3                                       
  0001408ec717: mov      rcx, rdx                                    
  0001408ec71a: or       rcx, 0x16                                   
  0001408ec71e: and      al, 1                                       
  0001408ec720: cmove    rcx, rdx                                    
  0001408ec724: and      r8, 0xffffffffffffffe1                      
  0001408ec728: mov      rdx, rcx                                    
  0001408ec72b: shr      r9b, 4                                      
  0001408ec72f: or       rdx, 0xe                                    
  0001408ec733: and      r9b, 1                                      
  0001408ec737: cmove    rdx, rcx                                    
  0001408ec73b: or       r8, qword ptr [rdi + 0x1c]                  
  0001408ec73f: or       rdx, qword ptr [rdi + 0x24]                 
  0001408ec743: mov      r9, r8                                      
  0001408ec746: test     r8, r8                                      
  0001408ec749: je       0x1408ec79d                                 
  0001408ec74b: mov      rcx, rdx                                    
  0001408ec74e: movzx    eax, r8b                                    
  0001408ec752: shr      al, 1                                       
  0001408ec754: or       rcx, 0x1c                                   
  0001408ec758: and      al, 1                                       
  0001408ec75a: movzx    eax, r8b                                    
  0001408ec75e: cmove    rcx, rdx                                    
  0001408ec762: shr      al, 2                                       
  0001408ec765: mov      rdx, rcx                                    
  0001408ec768: or       rdx, 0x1a                                   
  0001408ec76c: and      al, 1                                       
  0001408ec76e: movzx    eax, r8b                                    
  0001408ec772: cmove    rdx, rcx                                    
  0001408ec776: shr      al, 3                                       
  0001408ec779: mov      rcx, rdx                                    
  0001408ec77c: or       rcx, 0x16                                   
  0001408ec780: and      al, 1                                       
  0001408ec782: cmove    rcx, rdx                                    
  0001408ec786: and      r9, 0xffffffffffffffe1                      
  0001408ec78a: mov      rdx, rcx                                    
  0001408ec78d: shr      r8b, 4                                      
  0001408ec791: or       rdx, 0xe                                    
  0001408ec795: and      r8b, 1                                      
  0001408ec799: cmove    rdx, rcx                                    
  0001408ec79d: mov      ecx, dword ptr [rdi + 4]                    
  0001408ec7a0: movabs   rax, 0xffffffff7fffffff                     
  0001408ec7aa: and      r9, rax                                     
  0001408ec7ad: and      rdx, rax                                    
  0001408ec7b0: mov      qword ptr [rbp], r9                         
  0001408ec7b4: mov      qword ptr [rbp - 0x20], r9                  
  0001408ec7b8: mov      qword ptr [rbp - 0x18], rdx                 
  0001408ec7bc: test     ecx, ecx                                    
  0001408ec7be: je       0x1408ec7fe                                 
  0001408ec7c0: sub      ecx, 1                                      
  0001408ec7c3: je       0x1408ec7fe                                 
  0001408ec7c5: sub      ecx, 1                                      
  0001408ec7c8: je       0x1408ec7ee                                 
  0001408ec7ca: sub      ecx, 1                                      
  0001408ec7cd: je       0x1408ec7de                                 
  0001408ec7cf: cmp      ecx, 1                                      
  0001408ec7d2: je       0x1408ec7de                                 
  0001408ec7d4: xorps    xmm0, xmm0                                  
  0001408ec7d7: movdqu   xmmword ptr [rbp - 0x70], xmm0              
  0001408ec7dc: jmp      0x1408ec810                                 
  0001408ec7de: mov      rax, qword ptr [r10]                        
  0001408ec7e1: shl      rax, 5                                      
  0001408ec7e5: movups   xmm0, xmmword ptr [rax + 0xf0]              
  0001408ec7ec: jmp      0x1408ec80c                                 
  0001408ec7ee: mov      rax, qword ptr [r10]                        
  0001408ec7f1: shl      rax, 5                                      
  0001408ec7f5: movups   xmm0, xmmword ptr [rax + 0x100]             
  0001408ec7fc: jmp      0x1408ec80c                                 
  0001408ec7fe: mov      rax, qword ptr [r10]                        
  0001408ec801: shl      rax, 5                                      
  0001408ec805: movups   xmm0, xmmword ptr [rax + 0x110]             
  0001408ec80c: movups   xmmword ptr [rbp - 0x70], xmm0              
  0001408ec810: or       rdx, qword ptr [rbp - 0x68]                 
  0001408ec814: mov      rcx, r9                                     
  0001408ec817: or       rcx, qword ptr [rbp - 0x70]                 
  0001408ec81b: mov      qword ptr [rbp + 0x10], rcx                 
  0001408ec81f: mov      qword ptr [rbp + 0x18], rdx                 
  0001408ec823: test     rcx, rcx                                    
  0001408ec826: je       0x1408ec8b6                                 
  0001408ec82c: movzx    r8d, cl                                     
  0001408ec830: shr      r8b, 1                                      
  0001408ec833: and      r8b, 1                                      
  0001408ec837: je       0x1408ec844                                 
  0001408ec839: mov      rax, rdx                                    
  0001408ec83c: or       rax, 0x1c                                   
  0001408ec840: mov      qword ptr [rbp + 0x18], rax                 
  0001408ec844: mov      r9, rdx                                     
  0001408ec847: or       r9, 0x1c                                    
  0001408ec84b: test     r8b, r8b                                    
  0001408ec84e: cmove    r9, rdx                                     
  0001408ec852: movzx    edx, cl                                     
  0001408ec855: shr      dl, 2                                       
  0001408ec858: and      dl, 1                                       
  0001408ec85b: je       0x1408ec868                                 
  0001408ec85d: mov      rax, r9                                     
  0001408ec860: or       rax, 0x1a                                   
  0001408ec864: mov      qword ptr [rbp + 0x18], rax                 
  0001408ec868: mov      r8, r9                                      
  0001408ec86b: or       r8, 0x1a                                    
  0001408ec86f: test     dl, dl                                      
  0001408ec871: cmove    r8, r9                                      
  0001408ec875: movzx    r9d, cl                                     
  0001408ec879: shr      r9b, 3                                      
  0001408ec87d: and      r9b, 1                                      
  0001408ec881: je       0x1408ec88e                                 
  0001408ec883: mov      rax, r8                                     
  0001408ec886: or       rax, 0x16                                   
  0001408ec88a: mov      qword ptr [rbp + 0x18], rax                 
  0001408ec88e: mov      rdx, r8                                     
  0001408ec891: movzx    eax, cl                                     
  0001408ec894: or       rdx, 0x16                                   
  0001408ec898: test     r9b, r9b                                    
  0001408ec89b: cmove    rdx, r8                                     
  0001408ec89f: shr      al, 4                                       
  0001408ec8a2: test     al, 1                                       
  0001408ec8a4: je       0x1408ec8ae                                 
  0001408ec8a6: or       rdx, 0xe                                    
  0001408ec8aa: mov      qword ptr [rbp + 0x18], rdx                 
  0001408ec8ae: and      rcx, 0xffffffffffffffe1                     
  0001408ec8b2: mov      qword ptr [rbp + 0x10], rcx                 
  0001408ec8b6: mov      rcx, rbx                                    
  0001408ec8b9: call     0x1408ec5e0                                 
  0001408ec8be: mov      rdx, qword ptr [rbp + 0x758]                
  0001408ec8c5: mov      r14d, 0x1000                                
  0001408ec8cb: mov      rcx, qword ptr [rbp + 0x750]                
  0001408ec8d2: mov      esi, 0xfffff000                             
  0001408ec8d7: mov      edi, dword ptr [rdi + 0x2c]                 
  0001408ec8da: xor      r8d, r8d                                    
  0001408ec8dd: movzx    r15d, byte ptr [rax + 0x59]                 
  0001408ec8e2: mov      ebx, dword ptr [rdx + 0x30]                 
  0001408ec8e5: lea      rdx, [rsp + 0x70]                           
  0001408ec8ea: mov      byte ptr [rsp + 0x33], r13b                 
  0001408ec8ef: mov      dword ptr [rbp - 0x5c], r14d                
  0001408ec8f3: mov      dword ptr [rsp + 0x38], esi                 
  0001408ec8f7: mov      qword ptr [rbp + 0x38], r13                 
  0001408ec8fb: mov      byte ptr [rsp + 0x30], r13b                 
  0001408ec900: mov      byte ptr [rbp - 0x2c], r13b                 
  0001408ec904: call     0x1408f07f0                                   ; FUN_1408f07f0 (375B)
  0001408ec909: mov      rax, qword ptr [rsp + 0x78]                 
  0001408ec90e: mov      rcx, qword ptr [rax]                        
  0001408ec911: cmp      byte ptr [rcx + 0x46], r13b                 
  0001408ec915: jg       0x1408ec958                                 
  0001408ec917: test     byte ptr [rcx + 0x34], 2                    
  0001408ec91b: jne      0x1408ec958                                 
  0001408ec91d: call     0x140724940                                 
  0001408ec922: test     al, al                                      
  0001408ec924: jne      0x1408ec958                                 
  0001408ec926: mov      r9, qword ptr [rbp - 0x58]                  
  0001408ec92a: mov      rax, qword ptr [r9]                         
  0001408ec92d: mov      rcx, rax                                    
  0001408ec930: shl      rax, 5                                      
  0001408ec934: shr      rcx, 0x3b                                   
  0001408ec938: mov      rax, qword ptr [rax + 0x18]                 
  0001408ec93c: mov      rdx, qword ptr [rax + rcx*8]                
  0001408ec940: lea      rcx, [rsp + 0x70]                           
  0001408ec945: mov      eax, dword ptr [rdx + 0x48]                 
  0001408ec948: add      rdx, 0x48                                   
  0001408ec94c: cmp      dword ptr [rsp + 0x70], eax                 
  0001408ec950: cmovl    rcx, rdx                                    
  0001408ec954: mov      eax, dword ptr [rcx]                        
  0001408ec956: jmp      0x1408ec960                                 
  0001408ec958: mov      eax, dword ptr [rsp + 0x70]                 
  0001408ec95c: mov      r9, qword ptr [rbp - 0x58]                  
  0001408ec960: add      ebx, eax                                    
  0001408ec962: jns      0x1408ec969                                 
  0001408ec964: mov      ebx, r13d                                   
  0001408ec967: jmp      0x1408ec96e                                 
  0001408ec969: cmp      edi, ebx                                    
  0001408ec96b: cmovl    ebx, edi                                    
  0001408ec96e: mov      r8, qword ptr [rbp + 0x758]                 
  0001408ec975: mov      edi, ebx                                    
  0001408ec977: mov      ecx, dword ptr [r8 + 0x34]                  
  0001408ec97b: lea      rdx, [r8 + 0x34]                            
  0001408ec97f: mov      dword ptr [rbp - 0x7c], ebx                 
  0001408ec982: test     ecx, ecx                                    
  0001408ec984: js       0x1408ec997                                 
  0001408ec986: cmp      ebx, ecx                                    
  0001408ec988: lea      rax, [rbp - 0x7c]                           
  0001408ec98c: cmovge   rax, rdx                                    
  0001408ec990: mov      ebx, dword ptr [rax]                        
  0001408ec992: mov      edi, ebx                                    
  0001408ec994: mov      dword ptr [rbp - 0x7c], ebx                 
  0001408ec997: mov      eax, dword ptr [rip + 0x21e162b]              ; 0x142acdfc8 .rdata 0x142acdfc8 (u32=0xffffffff, f32=nan, f64=2.6525e-312)
  0001408ec99d: mov      dword ptr [rbp - 0x30], eax                 
  0001408ec9a0: cmp      dword ptr [r8 + 4], r13d                    
  0001408ec9a4: jne      0x1408ecc6b                                 
  0001408ec9aa: mov      byte ptr [rsp + 0x30], 1                    
  0001408ec9af: test     r15b, r15b                                  
  0001408ec9b2: jle      0x1408ec9e6                                 
  0001408ec9b4: mov      rdx, qword ptr [r9]                         
  0001408ec9b7: xor      sil, sil                                    
  0001408ec9ba: mov      rax, rdx                                    
  0001408ec9bd: mov      byte ptr [rsp + 0x31], sil                  
  0001408ec9c2: shl      rax, 5                                      
  0001408ec9c6: mov      rcx, rdx                                    
  0001408ec9c9: shr      rcx, 0x3b                                   
  0001408ec9cd: mov      rax, qword ptr [rax + 0x18]                 
  0001408ec9d1: mov      rcx, qword ptr [rax + rcx*8]                
  0001408ec9d5: mov      r15d, dword ptr [rcx + 0x10]                
  0001408ec9d9: shr      r15d, 0xa                                   
  0001408ec9dd: not      r15b                                        
  0001408ec9e0: and      r15b, 1                                     
  0001408ec9e4: jmp      0x1408eca47                                 
  0001408ec9e6: mov      rax, qword ptr [rbp + 0x750]                
  0001408ec9ed: movzx    esi, byte ptr [rax + 0x48]                  
  0001408ec9f1: and      sil, 1                                      
  0001408ec9f5: je       0x1408eca02                                 
  0001408ec9f7: cmp      dword ptr [r8], 3                           
  0001408ec9fb: mov      byte ptr [rsp + 0x31], 1                    
  0001408eca00: jge      0x1408eca07                                 
  0001408eca02: mov      byte ptr [rsp + 0x31], r13b                 
  0001408eca07: mov      rdx, qword ptr [r9]                         
  0001408eca0a: mov      rax, rdx                                    
  0001408eca0d: mov      rcx, rdx                                    
  0001408eca10: shr      rcx, 0x3b                                   
  0001408eca14: shl      rax, 5                                      
  0001408eca18: mov      rax, qword ptr [rax + 0x18]                 
  0001408eca1c: mov      rcx, qword ptr [rax + rcx*8]                
  0001408eca20: mov      eax, dword ptr [rcx + 0x10]                 
  0001408eca23: mov      ecx, eax                                    
  0001408eca25: shr      ecx, 5                                      
  0001408eca28: test     cl, 1                                       
  0001408eca2b: je       0x1408eca32                                 
  0001408eca2d: xor      r15b, r15b                                  
  0001408eca30: jmp      0x1408eca47                                 
  0001408eca32: shr      eax, 4                                      
  0001408eca35: test     al, 1                                       
  0001408eca37: je       0x1408eca44                                 
  0001408eca39: cmp      qword ptr [r8 + 0x10], r13                  
  0001408eca3d: jne      0x1408eca44                                 
  0001408eca3f: xor      r15b, r15b                                  
  0001408eca42: jmp      0x1408eca47                                 
  0001408eca44: mov      r15b, 1                                     
  0001408eca47: mov      rcx, rdx                                    
  0001408eca4a: mov      dword ptr [rbp - 0x60], r15d                
  0001408eca4e: shl      rdx, 5                                      
  0001408eca52: shr      rcx, 0x3b                                   
  0001408eca56: mov      rax, qword ptr [rdx + 0x18]                 
  0001408eca5a: mov      rcx, qword ptr [rax + rcx*8]                
  0001408eca5e: mov      eax, dword ptr [rcx + 0x10]                 
  0001408eca61: shr      eax, 9                                      
  0001408eca64: test     al, 1                                       
  0001408eca66: je       0x1408ecbd8                                 
  0001408eca6c: mov      r14, qword ptr [rsp + 0x78]                 
  0001408eca71: mov      rcx, qword ptr [r14]                        
  0001408eca74: call     0x140724940                                 
  0001408eca79: test     al, al                                      
  0001408eca7b: jne      0x1408ecaa9                                 
  0001408eca7d: mov      rdi, qword ptr [r14]                        
  0001408eca80: mov      rcx, rdi                                    
  0001408eca83: call     0x140725010                                 
  0001408eca88: test     rax, rax                                    
  0001408eca8b: je       0x1408ecaa9                                 
  0001408eca8d: mov      rcx, rdi                                    
  0001408eca90: call     0x140725010                                 
  0001408eca95: mov      rcx, rax                                    
  0001408eca98: mov      rdx, qword ptr [rax]                        
  0001408eca9b: call     qword ptr [rdx + 0xa8]                      
  0001408ecaa1: test     al, al                                      
  0001408ecaa3: je       0x1408ecbd8                                 
  0001408ecaa9: mov      rdx, qword ptr [r14]                        
  0001408ecaac: lea      rdi, [rip - 0x8ecab3]                         ; 0x140000000 
  0001408ecab3: mov      eax, dword ptr [rip + 0x36a29e7]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001408ecab9: add      rdx, 0x110                                  
  0001408ecac0: mov      qword ptr [rsp + 0x50], r13                 
  0001408ecac5: cmp      eax, 0xf                                    
  0001408ecac8: ja       0x1408ecba7                                 
  0001408ecace: mov      ecx, dword ptr [rdi + rax*4 + 0x8ee1a0]     
  0001408ecad5: add      rcx, rdi                                    
  0001408ecad8: jmp      rcx                                         
  0001408ecada: lea      rcx, [rsp + 0x50]                           
  0001408ecadf: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001408ecba7: mov      ecx, dword ptr [rsp + 0x54]                 
  0001408ecbab: mov      r8d, dword ptr [rsp + 0x50]                 
  0001408ecbb0: sar      r8d, 0xc                                    
  0001408ecbb4: mov      eax, r8d                                    
  0001408ecbb7: and      r8d, 0x1f                                   
  0001408ecbbb: shr      rax, 5                                      
  0001408ecbbf: sar      ecx, 0xc                                    
  0001408ecbc2: mov      byte ptr [rsp + 0x33], 1                    
  0001408ecbc7: lea      rdx, [rax + rcx*8]                          
  0001408ecbcb: mov      eax, dword ptr [rdi + rdx*4 + 0x41d74c0]    
  0001408ecbd2: bt       eax, r8d                                    
  0001408ecbd6: jb       0x1408ecbdd                                 
  0001408ecbd8: mov      byte ptr [rsp + 0x33], r13b                 
  0001408ecbdd: mov      rdi, qword ptr [rbp - 0x58]                 
  0001408ecbe1: mov      rax, qword ptr [rdi]                        
  0001408ecbe4: mov      rcx, rax                                    
  0001408ecbe7: shl      rax, 5                                      
  0001408ecbeb: shr      rcx, 0x3b                                   
  0001408ecbef: mov      rax, qword ptr [rax + 0x18]                 
  0001408ecbf3: mov      rcx, qword ptr [rax + rcx*8]                
  0001408ecbf7: mov      rax, qword ptr [rcx + 0x40]                 
  0001408ecbfb: mov      qword ptr [rsp + 0x40], rax                 
  0001408ecc00: mov      rax, qword ptr [rbp + 0x758]                
  0001408ecc07: cmp      dword ptr [rax], 1                          
  0001408ecc0a: jne      0x1408ecc45                                 
  0001408ecc0c: mov      rcx, qword ptr [rax + 0x10]                 
  0001408ecc10: test     rcx, rcx                                    
  0001408ecc13: je       0x1408ecc45                                 
  0001408ecc15: test     sil, sil                                    
  0001408ecc18: je       0x1408ecc45                                 
  0001408ecc1a: test     r15b, r15b                                  
  0001408ecc1d: jne      0x1408ecc45                                 
  0001408ecc1f: call     0x1408ef710                                   ; FUN_1408ef710 (79B)
  0001408ecc24: cmp      eax, dword ptr [rip + 0x21e139e]              ; 0x142acdfc8 .rdata 0x142acdfc8 (u32=0xffffffff, f32=nan, f64=2.6525e-312)
  0001408ecc2a: mov      dword ptr [rbp - 0x30], eax                 
  0001408ecc2d: je       0x1408ecc45                                 
  0001408ecc2f: mov      esi, dword ptr [rsp + 0x44]                 
  0001408ecc33: mov      r14d, dword ptr [rsp + 0x40]                
  0001408ecc38: mov      dword ptr [rsp + 0x38], esi                 
  0001408ecc3c: mov      dword ptr [rbp - 0x5c], r14d                
  0001408ecc40: jmp      0x1408ecd0d                                 
  0001408ecc45: cmp      byte ptr [rsp + 0x31], r13b                 
  0001408ecc4a: jne      0x1408ecc55                                 
  0001408ecc4c: test     r15b, r15b                                  
  0001408ecc4f: je       0x1408ee187                                 
  0001408ecc55: mov      esi, dword ptr [rsp + 0x44]                 
  0001408ecc59: mov      r14d, dword ptr [rsp + 0x40]                
  0001408ecc5e: mov      dword ptr [rsp + 0x38], esi                 
  0001408ecc62: mov      dword ptr [rbp - 0x5c], r14d                
  0001408ecc66: jmp      0x1408ecd12                                 
  0001408ecc6b: test     r15b, r15b                                  
  0001408ecc6e: jg       0x1408ee187                                 
  0001408ecc74: cmp      dword ptr [r8], 3                           
  0001408ecc78: jl       0x1408ecd05                                 
  0001408ecc7e: mov      rcx, qword ptr [r8 + 8]                     
  0001408ecc82: test     rcx, rcx                                    
  0001408ecc85: je       0x1408ecd05                                 
  0001408ecc87: mov      rax, qword ptr [rbp + 0x750]                
  0001408ecc8e: movzx    eax, byte ptr [rax + 0x48]                  
  0001408ecc92: not      al                                          
  0001408ecc94: test     al, 1                                       
  0001408ecc96: jne      0x1408ecd05                                 
  0001408ecc98: call     0x14057c330                                   ; FUN_14057c330 (103B)
  0001408ecc9d: mov      r15, rax                                    
  0001408ecca0: test     rax, rax                                    
  0001408ecca3: je       0x1408ecd05                                 
  0001408ecca5: mov      rax, qword ptr [rbp + 0x758]                
  0001408eccac: cmp      dword ptr [rax + 4], 1                      
  0001408eccb0: je       0x1408eccb5                                 
  0001408eccb2: mov      edi, dword ptr [rax + 0x2c]                 
  0001408eccb5: mov      r8, r15                                     
  0001408eccb8: mov      edx, edi                                    
  0001408eccba: mov      rcx, r12                                    
  0001408eccbd: call     0x14057ad80                                   ; FUN_14057ad80 (34B)
  0001408eccc2: test     al, al                                      
  0001408eccc4: je       0x1408ecd05                                 
  0001408eccc6: movabs   rax, 0x3fffffffffffffff                     
  0001408eccd0: lea      r9, [rbp - 0x38]                            
  0001408eccd4: mov      qword ptr [rbp - 0x38], rax                 
  0001408eccd8: lea      rcx, [rbp + 0x10]                           
  0001408eccdc: lea      rax, [rip + 0x32c6f21]                        ; 0x143bb3c04 DAT_143bb3c04 (.data, init=0x3f8000000000000f)
  0001408ecce3: mov      rdx, r15                                    
  0001408ecce6: mov      qword ptr [rsp + 0x20], rax                 
  0001408ecceb: mov      rax, qword ptr [rsp + 0x78]                 
  0001408eccf0: mov      r8, qword ptr [rax]                         
  0001408eccf3: call     0x14054e800                                   ; FUN_14054e800 (34B)
  0001408eccf8: test     al, al                                      
  0001408eccfa: mov      rcx, r13                                    
  0001408eccfd: cmovne   rcx, r15                                    
  0001408ecd01: mov      qword ptr [rbp + 0x38], rcx                 
  0001408ecd05: mov      rdi, qword ptr [rbp - 0x58]                 
  0001408ecd09: mov      byte ptr [rbp - 0x60], r13b                 
  0001408ecd0d: mov      byte ptr [rsp + 0x31], 1                    
  0001408ecd12: mov      rax, qword ptr [rdi]                        
  0001408ecd15: mov      edx, 1                                      
  0001408ecd1a: mov      rdi, qword ptr [rsp + 0x78]                 
  0001408ecd1f: shl      rax, 5                                      

=== 0x600 [no .pdata, showing=256B] ===
  <unmapped>
