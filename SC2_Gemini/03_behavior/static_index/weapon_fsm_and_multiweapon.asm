
=== FUN_1408f30c0 @ 0x1408f30c0 [0x1408f30c0..0x1408f3187, total=199B, showing=199B] ===
  0001408f30c0: mov      qword ptr [rsp + 0x10], rbx                 
  0001408f30c5: push     rdi                                         
  0001408f30c6: sub      rsp, 0x20                                   
  0001408f30ca: test     byte ptr [rcx + 0x4a], 1                    
  0001408f30ce: movzx    edi, dl                                     
  0001408f30d1: mov      rbx, rcx                                    
  0001408f30d4: je       0x1408f30f7                                 
  0001408f30d6: lea      rdx, [rcx + 0x20]                           
  0001408f30da: mov      r8d, 0xc                                    
  0001408f30e0: call     0x1408ee650                                   ; FUN_1408ee650 (214B)
  0001408f30e5: test     al, al                                      
  0001408f30e7: jne      0x1408f30f7                                 
  0001408f30e9: and      dword ptr [rbx + 0x48], 0xfffeffff          
  0001408f30f0: or       dword ptr [rbx + 0x48], 0x40000             
  0001408f30f7: cmp      dword ptr [rbx + 0x98], 0                   
  0001408f30fe: jle      0x1408f310d                                 
  0001408f3100: xor      eax, eax                                    
  0001408f3102: mov      rbx, qword ptr [rsp + 0x38]                 
  0001408f3107: add      rsp, 0x20                                   
  0001408f310b: pop      rdi                                         
  0001408f310c: ret                                                  
  0001408f310d: mov      byte ptr [rbx + 0x4c], 3                    
  0001408f3111: test     byte ptr [rbx + 0x4b], 1                    
  0001408f3115: je       0x1408f3171                                 
  0001408f3117: mov      rax, qword ptr [rbx + 8]                    
  0001408f311b: lea      rcx, [rsp + 0x30]                           
  0001408f3120: mov      edx, 1                                      
  0001408f3125: mov      qword ptr [rsp + 0x30], rax                 
  0001408f312a: call     0x1423873c0                                 
  0001408f312f: mov      rcx, qword ptr [rsp + 0x30]                 
  0001408f3134: test     al, al                                      
  0001408f3136: movabs   rdx, 0x8000000000000000                     
  0001408f3140: cmove    rcx, rdx                                    
  0001408f3144: mov      qword ptr [rsp + 0x30], rcx                 
  0001408f3149: mov      rdx, rcx                                    
  0001408f314c: shl      rcx, 5                                      
  0001408f3150: shr      rdx, 0x3b                                   
  0001408f3154: mov      rax, qword ptr [rcx + 0x18]                 
  0001408f3158: mov      rcx, qword ptr [rax + rdx*8]                
  0001408f315c: mov      eax, dword ptr [rcx + 0x110]                
  0001408f3162: shr      eax, 2                                      
  0001408f3165: test     al, 1                                       
  0001408f3167: je       0x1408f3171                                 
  0001408f3169: mov      rcx, rbx                                    
  0001408f316c: call     0x1408f0c70                                   ; FUN_1408f0c70 (43B)
  0001408f3171: movzx    edx, dil                                    
  0001408f3175: mov      rcx, rbx                                    
  0001408f3178: mov      rbx, qword ptr [rsp + 0x38]                 
  0001408f317d: add      rsp, 0x20                                   
  0001408f3181: pop      rdi                                         
  0001408f3182: jmp      0x1408f31a0                                   ; FUN_1408f31a0 (418B)

=== FUN_1408f31a0 @ 0x1408f31a0 [0x1408f31a0..0x1408f3342, total=418B, showing=418B] ===
  0001408f31a0: mov      qword ptr [rsp + 0x10], rbx                 
  0001408f31a5: mov      qword ptr [rsp + 0x18], rbp                 
  0001408f31aa: mov      qword ptr [rsp + 0x20], rsi                 
  0001408f31af: push     rdi                                         
  0001408f31b0: sub      rsp, 0x20                                   
  0001408f31b4: test     byte ptr [rcx + 0x4a], 1                    
  0001408f31b8: movzx    ebp, dl                                     
  0001408f31bb: mov      rsi, rcx                                    
  0001408f31be: je       0x1408f31e1                                 
  0001408f31c0: lea      rdx, [rcx + 0x20]                           
  0001408f31c4: mov      r8d, 0xc                                    
  0001408f31ca: call     0x1408ee650                                   ; FUN_1408ee650 (214B)
  0001408f31cf: test     al, al                                      
  0001408f31d1: jne      0x1408f31e1                                 
  0001408f31d3: and      dword ptr [rsi + 0x48], 0xfffeffff          
  0001408f31da: or       dword ptr [rsi + 0x48], 0x40000             
  0001408f31e1: mov      rcx, rsi                                    
  0001408f31e4: call     0x1408efbd0                                   ; FUN_1408efbd0 (35B)
  0001408f31e9: mov      ebx, 1                                      
  0001408f31ee: movabs   rdi, 0x8000000000000000                     
  0001408f31f8: test     al, al                                      
  0001408f31fa: je       0x1408f3281                                 
  0001408f3200: mov      rax, qword ptr [rsi + 0x10]                 
  0001408f3204: cmp      byte ptr [rax + 0x11c], 0                   
  0001408f320b: jl       0x1408f3281                                 
  0001408f320d: mov      eax, dword ptr [rsi + 0x48]                 
  0001408f3210: shr      eax, 7                                      
  0001408f3213: test     bl, al                                      
  0001408f3215: je       0x1408f321f                                 
  0001408f3217: mov      rcx, rsi                                    
  0001408f321a: call     0x1408f0970                                   ; FUN_1408f0970 (33B)
  0001408f321f: mov      rax, qword ptr [rsi + 8]                    
  0001408f3223: lea      rcx, [rsp + 0x30]                           
  0001408f3228: mov      edx, ebx                                    
  0001408f322a: mov      qword ptr [rsp + 0x30], rax                 
  0001408f322f: call     0x1423873c0                                 
  0001408f3234: mov      rcx, qword ptr [rsp + 0x30]                 
  0001408f3239: test     al, al                                      
  0001408f323b: cmove    rcx, rdi                                    
  0001408f323f: mov      qword ptr [rsp + 0x30], rcx                 
  0001408f3244: mov      rdx, rcx                                    
  0001408f3247: shl      rcx, 5                                      
  0001408f324b: shr      rdx, 0x3b                                   
  0001408f324f: mov      rax, qword ptr [rcx + 0x18]                 
  0001408f3253: mov      rcx, qword ptr [rax + rdx*8]                
  0001408f3257: mov      eax, dword ptr [rcx + 0x110]                
  0001408f325d: shr      eax, 3                                      
  0001408f3260: test     bl, al                                      
  0001408f3262: jne      0x1408f327a                                 
  0001408f3264: lea      rdx, [rsi + 0x20]                           
  0001408f3268: mov      r8d, 0x11                                   
  0001408f326e: mov      rcx, rsi                                    
  0001408f3271: call     0x1408f0490                                   ; FUN_1408f0490 (306B)
  0001408f3276: test     al, al                                      
  0001408f3278: je       0x1408f3281                                 
  0001408f327a: xor      eax, eax                                    
  0001408f327c: jmp      0x1408f332d                                 
  0001408f3281: mov      rcx, rsi                                    
  0001408f3284: call     0x1408f0c70                                   ; FUN_1408f0c70 (43B)
  0001408f3289: mov      rax, qword ptr [rsi + 8]                    
  0001408f328d: lea      rcx, [rsp + 0x30]                           
  0001408f3292: mov      edx, ebx                                    
  0001408f3294: mov      qword ptr [rsp + 0x30], rax                 
  0001408f3299: mov      byte ptr [rsi + 0x4c], 4                    
  0001408f329d: call     0x1423873c0                                 
  0001408f32a2: mov      rcx, qword ptr [rsp + 0x30]                 
  0001408f32a7: test     al, al                                      
  0001408f32a9: cmove    rcx, rdi                                    
  0001408f32ad: mov      qword ptr [rsp + 0x30], rcx                 
  0001408f32b2: mov      rdx, rcx                                    
  0001408f32b5: shl      rcx, 5                                      
  0001408f32b9: shr      rdx, 0x3b                                   
  0001408f32bd: mov      rax, qword ptr [rcx + 0x18]                 
  0001408f32c1: mov      rcx, qword ptr [rax + rdx*8]                
  0001408f32c5: movsxd   rdi, dword ptr [rcx + 0x118]                
  0001408f32cc: test     edi, edi                                    
  0001408f32ce: jle      0x1408f3321                                 
  0001408f32d0: mov      rax, qword ptr [rsi + 8]                    
  0001408f32d4: mov      rcx, rax                                    
  0001408f32d7: shl      rax, 5                                      
  0001408f32db: shr      rcx, 0x3b                                   
  0001408f32df: mov      rax, qword ptr [rax + 0x18]                 
  0001408f32e3: mov      rcx, qword ptr [rax + rcx*8]                
  0001408f32e7: mov      eax, dword ptr [rcx + 0xf0]                 
  0001408f32ed: cmp      eax, ebx                                    
  0001408f32ef: mov      rcx, rsi                                    
  0001408f32f2: cmovge   ebx, eax                                    
  0001408f32f5: call     0x1408ec5e0                                 
  0001408f32fa: movsxd   rcx, dword ptr [rax + 0x80]                 
  0001408f3301: movsxd   rax, ebx                                    
  0001408f3304: imul     rcx, rax                                    
  0001408f3308: mov      rax, rdi                                    
  0001408f330b: sar      rcx, 0xc                                    
  0001408f330f: shl      rax, 0xc                                    
  0001408f3313: movsxd   r8, ecx                                     
  0001408f3316: cqo                                                  
  0001408f3318: idiv     r8                                          
  0001408f331b: mov      dword ptr [rsi + 0x98], eax                 
  0001408f3321: movzx    edx, bpl                                    
  0001408f3325: mov      rcx, rsi                                    
  0001408f3328: call     0x1408f4820                                   ; FUN_1408f4820 (191B)
  0001408f332d: mov      rbx, qword ptr [rsp + 0x38]                 
  0001408f3332: mov      rbp, qword ptr [rsp + 0x40]                 
  0001408f3337: mov      rsi, qword ptr [rsp + 0x48]                 
  0001408f333c: add      rsp, 0x20                                   
  0001408f3340: pop      rdi                                         
  0001408f3341: ret                                                  

=== FUN_1408f4820 @ 0x1408f4820 [0x1408f4820..0x1408f48df, total=191B, showing=191B] ===
  0001408f4820: mov      qword ptr [rsp + 0x10], rbx                 
  0001408f4825: push     rdi                                         
  0001408f4826: sub      rsp, 0x20                                   
  0001408f482a: test     byte ptr [rcx + 0x4a], 1                    
  0001408f482e: movzx    edi, dl                                     
  0001408f4831: mov      rbx, rcx                                    
  0001408f4834: je       0x1408f4857                                 
  0001408f4836: lea      rdx, [rcx + 0x20]                           
  0001408f483a: mov      r8d, 0xc                                    
  0001408f4840: call     0x1408ee650                                   ; FUN_1408ee650 (214B)
  0001408f4845: test     al, al                                      
  0001408f4847: jne      0x1408f4857                                 
  0001408f4849: and      dword ptr [rbx + 0x48], 0xfffeffff          
  0001408f4850: or       dword ptr [rbx + 0x48], 0x40000             
  0001408f4857: cmp      dword ptr [rbx + 0x98], 0                   
  0001408f485e: jle      0x1408f486d                                 
  0001408f4860: xor      eax, eax                                    
  0001408f4862: mov      rbx, qword ptr [rsp + 0x38]                 
  0001408f4867: add      rsp, 0x20                                   
  0001408f486b: pop      rdi                                         
  0001408f486c: ret                                                  
  0001408f486d: mov      rax, qword ptr [rbx + 8]                    
  0001408f4871: lea      rcx, [rsp + 0x30]                           
  0001408f4876: mov      edx, 1                                      
  0001408f487b: mov      qword ptr [rsp + 0x30], rax                 
  0001408f4880: call     0x1423873c0                                 
  0001408f4885: mov      rcx, qword ptr [rsp + 0x30]                 
  0001408f488a: test     al, al                                      
  0001408f488c: movabs   rdx, 0x8000000000000000                     
  0001408f4896: cmove    rcx, rdx                                    
  0001408f489a: mov      qword ptr [rsp + 0x30], rcx                 
  0001408f489f: mov      rdx, rcx                                    
  0001408f48a2: shl      rcx, 5                                      
  0001408f48a6: shr      rdx, 0x3b                                   
  0001408f48aa: mov      rax, qword ptr [rcx + 0x18]                 
  0001408f48ae: mov      rcx, qword ptr [rax + rdx*8]                
  0001408f48b2: cmp      dword ptr [rcx + 0x118], 0                  
  0001408f48b9: jle      0x1408f48c5                                 
  0001408f48bb: mov      dword ptr [rbx + 0x98], 0                   
  0001408f48c5: movzx    edx, dil                                    
  0001408f48c9: mov      byte ptr [rbx + 0x4c], 0                    
  0001408f48cd: mov      rcx, rbx                                    
  0001408f48d0: mov      rbx, qword ptr [rsp + 0x38]                 
  0001408f48d5: add      rsp, 0x20                                   
  0001408f48d9: pop      rdi                                         
  0001408f48da: jmp      0x1408f3820                                   ; FUN_1408f3820 (2459B)

=== FUN_1408f0490 @ 0x1408f0490 [0x1408f0490..0x1408f05c2, total=306B, showing=306B] ===
  0001408f0490: mov      qword ptr [rsp + 8], rbx                    
  0001408f0495: mov      qword ptr [rsp + 0x18], rsi                 
  0001408f049a: push     rdi                                         
  0001408f049b: sub      rsp, 0x50                                   
  0001408f049f: mov      rdi, rdx                                    
  0001408f04a2: mov      ebx, r8d                                    
  0001408f04a5: movzx    edx, word ptr [rdx + 0x20]                  
  0001408f04a9: mov      rsi, rcx                                    
  0001408f04ac: movzx    eax, dl                                     
  0001408f04af: shr      al, 5                                       
  0001408f04b2: test     al, 1                                       
  0001408f04b4: je       0x1408f053d                                 
  0001408f04ba: shr      dl, 6                                       
  0001408f04bd: test     dl, 1                                       
  0001408f04c0: je       0x1408f04cf                                 
  0001408f04c2: mov      rcx, rdi                                    
  0001408f04c5: call     0x14054de10                                   ; FUN_14054de10 (103B)
  0001408f04ca: test     rax, rax                                    
  0001408f04cd: jne      0x1408f04d5                                 
  0001408f04cf: cmp      byte ptr [rdi + 0x22], 0                    
  0001408f04d3: jbe      0x1408f04db                                 
  0001408f04d5: movzx    ecx, word ptr [rdi + 0x20]                  
  0001408f04d9: jmp      0x1408f04ed                                 
  0001408f04db: movzx    ecx, word ptr [rdi + 0x20]                  
  0001408f04df: movzx    eax, cl                                     
  0001408f04e2: shr      al, 7                                       
  0001408f04e5: test     al, 1                                       
  0001408f04e7: je       0x1408f05b0                                 
  0001408f04ed: shr      cl, 6                                       
  0001408f04f0: test     cl, 1                                       
  0001408f04f3: je       0x1408f051f                                 
  0001408f04f5: mov      rcx, rdi                                    
  0001408f04f8: call     0x14054de10                                   ; FUN_14054de10 (103B)
  0001408f04fd: test     rax, rax                                    
  0001408f0500: je       0x1408f051f                                 
  0001408f0502: mov      r8d, ebx                                    
  0001408f0505: mov      rdx, rax                                    
  0001408f0508: mov      rcx, rsi                                    
  0001408f050b: mov      rbx, qword ptr [rsp + 0x60]                 
  0001408f0510: mov      rsi, qword ptr [rsp + 0x70]                 
  0001408f0515: add      rsp, 0x50                                   
  0001408f0519: pop      rdi                                         
  0001408f051a: jmp      0x1408ebef0                                   ; FUN_1408ebef0 (206B)
  0001408f051f: lea      rdx, [rdi + 8]                              
  0001408f0523: mov      r8d, ebx                                    
  0001408f0526: mov      rcx, rsi                                    
  0001408f0529: mov      rbx, qword ptr [rsp + 0x60]                 
  0001408f052e: mov      rsi, qword ptr [rsp + 0x70]                 
  0001408f0533: add      rsp, 0x50                                   
  0001408f0537: pop      rdi                                         
  0001408f0538: jmp      0x1408ebe20                                   ; FUN_1408ebe20 (206B)
  0001408f053d: shr      dl, 4                                       
  0001408f0540: test     dl, 1                                       
  0001408f0543: je       0x1408f05b0                                 
  0001408f0545: lea      rdx, [rsp + 0x68]                           
  0001408f054a: mov      rcx, rdi                                    
  0001408f054d: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  0001408f0552: mov      rcx, qword ptr [rsi + 8]                    
  0001408f0556: lea      rdx, [rsp + 0x30]                           
  0001408f055b: mov      r8, rcx                                     
  0001408f055e: mov      byte ptr [rsp + 0x20], 1                    
  0001408f0563: shl      rcx, 5                                      
  0001408f0567: mov      r9, rax                                     
  0001408f056a: shr      r8, 0x3b                                    
  0001408f056e: mov      rdi, rax                                    
  0001408f0571: mov      rcx, qword ptr [rcx + 0x18]                 
  0001408f0575: mov      r8, qword ptr [rcx + r8*8]                  
  0001408f0579: mov      rcx, rsi                                    
  0001408f057c: add      r8, 0xf8                                    
  0001408f0583: call     0x1408f23c0                                   ; FUN_1408f23c0 (65B)
  0001408f0588: cmp      dword ptr [rax], 0                          
  0001408f058b: jne      0x1408f05b0                                 
  0001408f058d: mov      r8d, ebx                                    
  0001408f0590: mov      rdx, rdi                                    
  0001408f0593: mov      rcx, rsi                                    
  0001408f0596: call     0x1408ebfc0                                   ; FUN_1408ebfc0 (206B)
  0001408f059b: test     eax, eax                                    
  0001408f059d: sete     al                                          
  0001408f05a0: mov      rbx, qword ptr [rsp + 0x60]                 
  0001408f05a5: mov      rsi, qword ptr [rsp + 0x70]                 
  0001408f05aa: add      rsp, 0x50                                   
  0001408f05ae: pop      rdi                                         
  0001408f05af: ret                                                  
  0001408f05b0: mov      rbx, qword ptr [rsp + 0x60]                 
  0001408f05b5: xor      al, al                                      
  0001408f05b7: mov      rsi, qword ptr [rsp + 0x70]                 
  0001408f05bc: add      rsp, 0x50                                   
  0001408f05c0: pop      rdi                                         
  0001408f05c1: ret                                                  

=== FUN_140749db0 @ 0x140749db0 [0x140749db0..0x140749fbb, total=523B, showing=523B] ===
  000140749db0: push     rbx                                         
  000140749db2: push     rbp                                         
  000140749db3: push     rsi                                         
  000140749db4: push     rdi                                         
  000140749db5: push     r13                                         
  000140749db7: push     r15                                         
  000140749db9: sub      rsp, 0x38                                   
  000140749dbd: movzx    eax, byte ptr [rcx + 0xd]                   
  000140749dc1: mov      rdi, rcx                                    
  000140749dc4: movzx    esi, byte ptr [rcx + 0x10]                  
  000140749dc8: mov      byte ptr [rsp + 0x80], sil                  
  000140749dd0: cmp      al, 0x40                                    
  000140749dd2: je       0x140749de3                                 
  000140749dd4: mov      ecx, eax                                    
  000140749dd6: mov      rax, qword ptr [rdi]                        
  000140749dd9: bt       rax, rcx                                    
  000140749ddd: jb       0x140749de3                                 
  000140749ddf: mov      byte ptr [rdi + 0xd], 0x40                  
  000140749de3: xor      r13d, r13d                                  
  000140749de6: mov      qword ptr [rsp + 0x30], r12                 
  000140749deb: xor      cl, cl                                      
  000140749ded: mov      qword ptr [rsp + 0x28], r14                 
  000140749df2: xor      bpl, bpl                                    
  000140749df5: mov      byte ptr [rsp + 0x70], cl                   
  000140749df9: mov      ebx, r13d                                   
  000140749dfc: lea      r15d, [r13 + 1]                             
  000140749e00: test     sil, sil                                    
  000140749e03: je       0x140749f32                                 
  000140749e09: nop      dword ptr [rax]                             
  000140749e10: movzx    ecx, bpl                                    
  000140749e14: mov      rsi, r15                                    
  000140749e17: shl      rsi, cl                                     
  000140749e1a: test     qword ptr [rdi], rsi                        
  000140749e1d: je       0x140749f19                                 
  000140749e23: mov      rax, qword ptr [rdi + 0x20]                 
  000140749e27: movzx    ecx, bpl                                    
  000140749e2b: mov      r14, qword ptr [rax + rcx*8]                
  000140749e2f: movzx    eax, byte ptr [rdi + 0xc]                   
  000140749e33: mov      byte ptr [rsp + 0x78], al                   
  000140749e37: mov      r12d, dword ptr [r14 + 0x48]                
  000140749e3b: mov      rax, qword ptr [r14]                        
  000140749e3e: shr      r12d, 7                                     
  000140749e42: mov      r9, qword ptr [rax + 0x68]                  
  000140749e46: and      r12b, r15b                                  
  000140749e49: je       0x140749e5c                                 
  000140749e4b: movzx    eax, byte ptr [rdi + 0xd]                   
  000140749e4f: cmp      al, 0x40                                    
  000140749e51: je       0x140749e5c                                 
  000140749e53: cmp      bpl, al                                     
  000140749e56: je       0x140749e5c                                 
  000140749e58: xor      edx, edx                                    
  000140749e5a: jmp      0x140749e60                                 
  000140749e5c: movzx    edx, r15b                                   
  000140749e60: movzx    r8d, r15b                                   
  000140749e64: mov      rcx, r14                                    
  000140749e67: call     r9                                          
  000140749e6a: movzx    eax, byte ptr [rsp + 0x78]                  
  000140749e6f: cmp      al, byte ptr [rdi + 0xc]                    
  000140749e72: jne      0x140749f80                                 
  000140749e78: mov      rcx, r14                                    
  000140749e7b: call     0x1408f0440                                   ; FUN_1408f0440 (80B)
  000140749e80: mov      rcx, qword ptr [rdi]                        
  000140749e83: test     al, al                                      
  000140749e85: je       0x140749e8c                                 
  000140749e87: or       rcx, rsi                                    
  000140749e8a: jmp      0x140749e92                                 
  000140749e8c: not      rsi                                         
  000140749e8f: and      rcx, rsi                                    
  000140749e92: mov      qword ptr [rdi], rcx                        
  000140749e95: cmp      bpl, byte ptr [rdi + 0xd]                   
  000140749e99: jne      0x140749eb6                                 
  000140749e9b: test     r12b, r12b                                  
  000140749e9e: je       0x140749eb0                                 
  000140749ea0: mov      rax, qword ptr [r14]                        
  000140749ea3: mov      rcx, r14                                    
  000140749ea6: call     qword ptr [rax + 0x88]                      
  000140749eac: test     al, al                                      
  000140749eae: jne      0x140749eb6                                 
  000140749eb0: mov      byte ptr [rdi + 0xd], 0x40                  
  000140749eb4: jmp      0x140749ed5                                 
  000140749eb6: cmp      byte ptr [rdi + 0xd], 0x40                  
  000140749eba: jne      0x140749ed5                                 
  000140749ebc: test     r12b, r12b                                  
  000140749ebf: je       0x140749ed5                                 
  000140749ec1: mov      rax, qword ptr [r14]                        
  000140749ec4: mov      rcx, r14                                    
  000140749ec7: call     qword ptr [rax + 0x88]                      
  000140749ecd: test     al, al                                      
  000140749ecf: je       0x140749ed5                                 
  000140749ed1: mov      byte ptr [rdi + 0xd], bpl                   
  000140749ed5: mov      eax, dword ptr [r14 + 0x48]                 
  000140749ed9: shr      eax, 2                                      
  000140749edc: test     r15b, al                                    
  000140749edf: je       0x140749f19                                 
  000140749ee1: lea      rdx, [rsp + 0x88]                           
  000140749ee9: mov      rcx, r14                                    
  000140749eec: call     0x1408eef70                                 
  000140749ef1: cmp      ebx, dword ptr [rsp + 0x88]                 
  000140749ef8: mov      rcx, r14                                    
  000140749efb: mov      rax, qword ptr [r14]                        
  000140749efe: cmovl    ebx, dword ptr [rsp + 0x88]                 
  000140749f06: call     qword ptr [rax + 0x88]                      
  000140749f0c: movzx    ecx, byte ptr [rsp + 0x70]                  
  000140749f11: or       cl, al                                      
  000140749f13: mov      byte ptr [rsp + 0x70], cl                   
  000140749f17: jmp      0x140749f1e                                 
  000140749f19: movzx    ecx, byte ptr [rsp + 0x70]                  
  000140749f1e: movzx    esi, byte ptr [rsp + 0x80]                  
  000140749f26: inc      bpl                                         
  000140749f29: cmp      bpl, sil                                    
  000140749f2c: jb       0x140749e10                                 
  000140749f32: cmp      sil, r15b                                   
  000140749f35: jbe      0x140749fa2                                 
  000140749f37: movzx    ebp, sil                                    
  000140749f3b: nop      dword ptr [rax + rax]                       
  000140749f40: mov      rax, qword ptr [rdi + 0x20]                 
  000140749f44: mov      rsi, qword ptr [rax + r13]                  
  000140749f48: mov      edx, dword ptr [rsi + 0x48]                 
  000140749f4b: mov      eax, edx                                    
  000140749f4d: shr      eax, 0xa                                    
  000140749f50: not      al                                          
  000140749f52: test     al, 1                                       
  000140749f54: jne      0x140749f90                                 
  000140749f56: shr      edx, 2                                      
  000140749f59: test     dl, 1                                       
  000140749f5c: je       0x140749f90                                 
  000140749f5e: movzx    r8d, cl                                     
  000140749f62: mov      edx, ebx                                    
  000140749f64: mov      rcx, rsi                                    
  000140749f67: call     0x1408f0b40                                 
  000140749f6c: mov      rcx, rsi                                    
  000140749f6f: call     0x1408f0440                                   ; FUN_1408f0440 (80B)
  000140749f74: mov      rcx, qword ptr [rdi]                        
  000140749f77: test     al, al                                      
  000140749f79: je       0x140749f84                                 
  000140749f7b: or       rcx, r15                                    
  000140749f7e: jmp      0x140749f8d                                 
  000140749f80: xor      al, al                                      
  000140749f82: jmp      0x140749fa4                                 
  000140749f84: mov      rax, r15                                    
  000140749f87: not      rax                                         
  000140749f8a: and      rcx, rax                                    
  000140749f8d: mov      qword ptr [rdi], rcx                        
  000140749f90: movzx    ecx, byte ptr [rsp + 0x70]                  
  000140749f95: add      r13, 8                                      
  000140749f99: rol      r15, 1                                      
  000140749f9c: sub      rbp, 1                                      
  000140749fa0: jne      0x140749f40                                 
  000140749fa2: mov      al, 1                                       
  000140749fa4: mov      r14, qword ptr [rsp + 0x28]                 
  000140749fa9: mov      r12, qword ptr [rsp + 0x30]                 
  000140749fae: add      rsp, 0x38                                   
  000140749fb2: pop      r15                                         
  000140749fb4: pop      r13                                         
  000140749fb6: pop      rdi                                         
  000140749fb7: pop      rsi                                         
  000140749fb8: pop      rbp                                         
  000140749fb9: pop      rbx                                         
  000140749fba: ret                                                  

=== FUN_1407493d0 @ 0x1407493d0 [0x1407493d0..0x14074965f, total=655B, showing=655B] ===
  0001407493d0: mov      qword ptr [rsp + 0x10], rdx                 
  0001407493d5: mov      qword ptr [rsp + 8], rcx                    
  0001407493da: push     rbp                                         
  0001407493db: push     rbx                                         
  0001407493dc: push     rsi                                         
  0001407493dd: push     rdi                                         
  0001407493de: push     r12                                         
  0001407493e0: push     r13                                         
  0001407493e2: push     r14                                         
  0001407493e4: push     r15                                         
  0001407493e6: sub      rsp, 0x48                                   
  0001407493ea: lea      rbp, [rsp + 0x40]                           
  0001407493ef: movzx    ecx, byte ptr [rcx + 0x10]                  
  0001407493f3: mov      r13d, ecx                                   
  0001407493f6: mov      qword ptr [rbp + 0x68], rcx                 
  0001407493fa: lea      rax, [rcx*2]                                
  000140749402: add      rax, rcx                                    
  000140749405: shl      rax, 4                                      
  000140749409: lea      r8, [rax + 0xf]                             
  00014074940d: cmp      r8, rax                                     
  000140749410: ja       0x14074941c                                 
  000140749412: movabs   r8, 0xffffffffffffff0                       
  00014074941c: and      r8, 0xfffffffffffffff0                      
  000140749420: mov      rax, r8                                     
  000140749423: call     0x141bba710                                   ; FUN_141bba710 (78B)
  000140749428: sub      rsp, r8                                     
  00014074942b: lea      r14, [rsp + 0x40]                           
  000140749430: mov      qword ptr [rbp + 0x60], r14                 
  000140749434: test     cl, cl                                      
  000140749436: je       0x14074964e                                 
  00014074943c: lea      rbx, [r14 + 0x1c]                           
  000140749440: mov      rdi, r13                                    
  000140749443: xor      r12d, r12d                                  
  000140749446: movabs   rsi, 0x8000000000000000                     
  000140749450: mov      dword ptr [rbx - 0x1c], r12d                
  000140749454: lea      rcx, [rbx - 0xc]                            
  000140749458: mov      qword ptr [rbx - 0x14], rsi                 
  00014074945c: call     0x14054bfe0                                   ; FUN_14054bfe0 (512B)
  000140749461: mov      word ptr [rbx], r12w                        
  000140749465: mov      dword ptr [rbx + 2], 0xf0010                
  00014074946c: mov      word ptr [rbx + 6], r12w                    
  000140749471: mov      dword ptr [rbx + 0xc], r12d                 
  000140749475: lea      rbx, [rbx + 0x30]                           
  000140749479: sub      rdi, 1                                      
  00014074947d: jne      0x140749450                                 
  00014074947f: mov      r15, qword ptr [rbp + 0x50]                 
  000140749483: lea      rbx, [r14 + 0x18]                           
  000140749487: mov      rdi, r12                                    
  00014074948a: mov      rsi, r13                                    
  00014074948d: nop      dword ptr [rax]                             
  000140749490: mov      rax, qword ptr [r15 + 0x20]                 
  000140749494: mov      rcx, qword ptr [rdi + rax]                  
  000140749498: mov      eax, dword ptr [rcx + 0x48]                 
  00014074949b: shr      eax, 0xa                                    
  00014074949e: not      al                                          
  0001407494a0: test     al, 1                                       
  0001407494a2: jne      0x140749508                                 
  0001407494a4: mov      rcx, qword ptr [rcx + 0x18]                 
  0001407494a8: test     rcx, rcx                                    
  0001407494ab: je       0x140749508                                 
  0001407494ad: lea      rdx, [rcx + 0x10]                           
  0001407494b1: lea      r8, [rbx - 0x18]                            
  0001407494b5: cmp      rdx, r8                                     
  0001407494b8: je       0x1407494f6                                 
  0001407494ba: mov      eax, dword ptr [rdx]                        
  0001407494bc: mov      dword ptr [r8], eax                         
  0001407494bf: mov      rax, qword ptr [rdx + 8]                    
  0001407494c3: mov      qword ptr [rbx - 0x10], rax                 
  0001407494c7: mov      eax, dword ptr [rdx + 0x10]                 
  0001407494ca: mov      dword ptr [rbx - 8], eax                    
  0001407494cd: mov      eax, dword ptr [rdx + 0x14]                 
  0001407494d0: mov      dword ptr [rbx - 4], eax                    
  0001407494d3: mov      eax, dword ptr [rdx + 0x18]                 
  0001407494d6: mov      dword ptr [rbx], eax                        
  0001407494d8: movzx    eax, word ptr [rdx + 0x1c]                  
  0001407494dc: mov      word ptr [rbx + 4], ax                      
  0001407494e0: movzx    eax, byte ptr [rdx + 0x1e]                  
  0001407494e4: mov      byte ptr [rbx + 6], al                      
  0001407494e7: movzx    eax, word ptr [rdx + 0x20]                  
  0001407494eb: mov      word ptr [rbx + 8], ax                      
  0001407494ef: movzx    eax, byte ptr [rdx + 0x22]                  
  0001407494f3: mov      byte ptr [rbx + 0xa], al                    
  0001407494f6: xor      edx, edx                                    
  0001407494f8: mov      dword ptr [rbx + 0x10], 1                   
  0001407494ff: lea      r8d, [rdx + 1]                              
  000140749503: call     0x1408185a0                                   ; FUN_1408185a0 (40B)
  000140749508: add      rdi, 8                                      
  00014074950c: add      rbx, 0x30                                   
  000140749510: sub      rsi, 1                                      
  000140749514: jne      0x140749490                                 
  00014074951a: mov      rax, qword ptr [rbp + 0x58]                 
  00014074951e: mov      rsi, r12                                    
  000140749521: test     rax, rax                                    
  000140749524: mov      r12, r13                                    
  000140749527: mov      r13, rsi                                    
  00014074952a: lea      r14, [rax + 0x50]                           
  00014074952e: cmove    r14, rsi                                    
  000140749532: nop      dword ptr [rax]                             
  000140749536: nop      word ptr [rax + rax]                        
  000140749540: mov      rax, qword ptr [r15 + 0x20]                 
  000140749544: mov      rbx, qword ptr [rsi + rax]                  
  000140749548: mov      eax, dword ptr [rbx + 0x48]                 
  00014074954b: shr      eax, 4                                      
  00014074954e: test     al, 1                                       
  000140749550: je       0x1407495bb                                 
  000140749552: test     byte ptr [rbx + 0x40], 0x30                 
  000140749556: je       0x1407495b7                                 
  000140749558: mov      rdi, qword ptr [rbx + 0x18]                 
  00014074955c: test     rdi, rdi                                    
  00014074955f: je       0x1407495b7                                 
  000140749561: test     byte ptr [rdi + 0x30], 0x30                 
  000140749565: je       0x14074957f                                 
  000140749567: test     r14, r14                                    
  00014074956a: je       0x1407495b7                                 
  00014074956c: mov      r8d, r13d                                   
  00014074956f: lea      rdx, [rbx + 0x20]                           
  000140749573: mov      rcx, r14                                    
  000140749576: call     0x14054d2c0                                   ; FUN_14054d2c0 (85B)
  00014074957b: test     al, al                                      
  00014074957d: je       0x1407495b7                                 
  00014074957f: mov      rax, qword ptr [rbx]                        
  000140749582: mov      rcx, rbx                                    
  000140749585: call     qword ptr [rax + 0xa0]                      
  00014074958b: lea      rcx, [rbp + 0x58]                           
  00014074958f: mov      dword ptr [rsp + 0x30], 1                   
  000140749597: mov      byte ptr [rsp + 0x28], r13b                 
  00014074959c: lea      r8, [rbx + 0x20]                            
  0001407495a0: mov      qword ptr [rsp + 0x20], rcx                 
  0001407495a5: movzx    r9d, al                                     
  0001407495a9: mov      rcx, rdi                                    
  0001407495ac: mov      qword ptr [rbp + 0x58], r13                 
  0001407495b0: xor      edx, edx                                    
  0001407495b2: call     0x140818ca0                                   ; FUN_140818ca0 (45B)
  0001407495b7: mov      r15, qword ptr [rbp + 0x50]                 
  0001407495bb: add      rsi, 8                                      
  0001407495bf: sub      r12, 1                                      
  0001407495c3: jne      0x140749540                                 
  0001407495c9: mov      r14, qword ptr [rbp + 0x60]                 
  0001407495cd: mov      r15, r13                                    
  0001407495d0: mov      r13, qword ptr [rbp + 0x68]                 
  0001407495d4: nop      dword ptr [rax]                             
  0001407495d8: nop      dword ptr [rax + rax]                       
  0001407495e0: mov      rax, qword ptr [rbp + 0x50]                 
  0001407495e4: mov      rax, qword ptr [rax + 0x20]                 
  0001407495e8: mov      rcx, qword ptr [r15 + rax]                  
  0001407495ec: mov      rdi, qword ptr [rcx + 0x18]                 
  0001407495f0: test     rdi, rdi                                    
  0001407495f3: je       0x140749640                                 
  0001407495f5: movzx    esi, word ptr [rdi + 0x30]                  
  0001407495f9: lea      rdx, [rdi + 0x10]                           
  0001407495fd: movzx    ebx, word ptr [r14 + 0x20]                  
  000140749602: xor      r8d, r8d                                    
  000140749605: mov      rcx, r14                                    
  000140749608: and      si, 0x30                                    
  00014074960c: call     0x14054d2c0                                   ; FUN_14054d2c0 (85B)
  000140749611: movzx    r12d, al                                    
  000140749615: test     bl, 0x30                                    
  000140749618: je       0x14074962e                                 
  00014074961a: test     si, si                                      
  00014074961d: je       0x140749623                                 
  00014074961f: test     al, al                                      
  000140749621: jne      0x140749640                                 
  000140749623: mov      rdx, r14                                    
  000140749626: mov      rcx, rdi                                    
  000140749629: call     0x140818bc0                                   ; FUN_140818bc0 (103B)
  00014074962e: test     si, si                                      
  000140749631: je       0x140749640                                 
  000140749633: test     r12b, r12b                                  
  000140749636: jne      0x140749640                                 
  000140749638: mov      rcx, rdi                                    
  00014074963b: call     0x140818c30                                   ; FUN_140818c30 (101B)
  000140749640: add      r15, 8                                      
  000140749644: add      r14, 0x30                                   
  000140749648: sub      r13, 1                                      
  00014074964c: jne      0x1407495e0                                 
  00014074964e: lea      rsp, [rbp + 8]                              
  000140749652: pop      r15                                         
  000140749654: pop      r14                                         
  000140749656: pop      r13                                         
  000140749658: pop      r12                                         
  00014074965a: pop      rdi                                         
  00014074965b: pop      rsi                                         
  00014074965c: pop      rbx                                         
  00014074965d: pop      rbp                                         
  00014074965e: ret                                                  
