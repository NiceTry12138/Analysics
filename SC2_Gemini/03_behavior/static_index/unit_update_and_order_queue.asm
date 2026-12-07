
=== FUN_14057e190 @ 0x14057e190 [0x14057e190..0x14057e1a1, total=17B, showing=17B] ===
  00014057e190: push     rdi                                         
  00014057e192: sub      rsp, 0x40                                   
  00014057e196: or       byte ptr [rcx + 0x3b], 1                    
  00014057e19a: mov      rdi, rcx                                    
  00014057e19d: test     byte ptr [rcx + 0x35], 0x10                 

=== FUN_1405806f0 @ 0x1405806f0 [0x1405806f0..0x140580b1d, total=1069B, showing=1069B] ===
  0001405806f0: push     rbp                                         
  0001405806f2: push     rbx                                         
  0001405806f3: push     rsi                                         
  0001405806f4: push     rdi                                         
  0001405806f5: push     r12                                         
  0001405806f7: push     r13                                         
  0001405806f9: push     r14                                         
  0001405806fb: push     r15                                         
  0001405806fd: lea      rbp, [rsp - 0x1f]                           
  000140580702: sub      rsp, 0x88                                   
  000140580709: cmp      byte ptr [rcx + 0x38], 0                    
  00014058070d: mov      esi, 8                                      
  000140580712: mov      r14, rcx                                    
  000140580715: lea      r15d, [rsi + 8]                             
  000140580719: jge      0x140580723                                 
  00014058071b: mov      ebx, dword ptr [rcx + 0x100]                
  000140580721: jmp      0x14058074b                                 
  000140580723: test     byte ptr [rcx + 0x32], r15b                 
  000140580727: mov      rax, r15                                    
  00014058072a: cmove    rax, rsi                                    
  00014058072e: mov      rax, qword ptr [rax + rcx]                  
  000140580732: mov      rcx, rax                                    
  000140580735: shr      rcx, 0x3b                                   
  000140580739: shl      rax, 5                                      
  00014058073d: mov      rax, qword ptr [rax + 0x18]                 
  000140580741: mov      rcx, qword ptr [rax + rcx*8]                
  000140580745: mov      ebx, dword ptr [rcx + 0x1c0]                
  00014058074b: lea      rdx, [rbp + 0x67]                           
  00014058074f: lea      rcx, [r14 + 0x208]                          
  000140580756: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  00014058075b: lea      rdx, [rbp + 0x67]                           
  00014058075f: movsxd   rcx, dword ptr [rax]                        
  000140580762: movsxd   rax, ebx                                    
  000140580765: imul     rcx, rax                                    
  000140580769: sar      rcx, 0xc                                    
  00014058076d: mov      qword ptr [rbp + 0x7f], rcx                 
  000140580771: lea      rcx, [r14 + 0x208]                          
  000140580778: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  00014058077d: test     byte ptr [r14 + 0x32], r15b                 
  000140580781: mov      rcx, r15                                    
  000140580784: cmove    rcx, rsi                                    
  000140580788: mov      rcx, qword ptr [rcx + r14]                  
  00014058078c: mov      rdx, rcx                                    
  00014058078f: shl      rcx, 5                                      
  000140580793: shr      rdx, 0x3b                                   
  000140580797: mov      rcx, qword ptr [rcx + 0x18]                 
  00014058079b: mov      rdx, qword ptr [rcx + rdx*8]                
  00014058079f: movsxd   rcx, dword ptr [rax]                        
  0001405807a2: movsxd   rdx, dword ptr [rdx + 0x1d4]                
  0001405807a9: imul     rdx, rcx                                    
  0001405807ad: lea      rcx, [r14 + 0x208]                          
  0001405807b4: sar      rdx, 0xc                                    
  0001405807b8: mov      qword ptr [rbp + 0x6f], rdx                 
  0001405807bc: lea      rdx, [rbp + 0x67]                           
  0001405807c0: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  0001405807c5: test     byte ptr [r14 + 0x32], r15b                 
  0001405807c9: mov      rcx, r15                                    
  0001405807cc: mov      edi, 0x1000                                 
  0001405807d1: cmove    rcx, rsi                                    
  0001405807d5: mov      rcx, qword ptr [rcx + r14]                  
  0001405807d9: mov      rdx, rcx                                    
  0001405807dc: shl      rcx, 5                                      
  0001405807e0: shr      rdx, 0x3b                                   
  0001405807e4: mov      rcx, qword ptr [rcx + 0x18]                 
  0001405807e8: mov      rdx, qword ptr [rcx + rdx*8]                
  0001405807ec: movsxd   rcx, dword ptr [rax]                        
  0001405807ef: mov      eax, edi                                    
  0001405807f1: movsxd   rdx, dword ptr [rdx + 0x1d8]                
  0001405807f8: imul     rdx, rcx                                    
  0001405807fc: mov      dword ptr [rbp - 0x49], 0x21                
  000140580803: sar      rdx, 0xc                                    
  000140580807: test     byte ptr [r14 + 0x127], 1                   
  00014058080f: mov      qword ptr [rbp + 0x77], rdx                 
  000140580813: mov      byte ptr [rbp - 0x45], 0                    
  000140580817: mov      dword ptr [rbp - 0x41], eax                 
  00014058081a: je       0x14058082f                                 
  00014058081c: lea      rdx, [rbp - 0x49]                           
  000140580820: lea      rcx, [r14 + 0x118]                          
  000140580827: call     0x14071bb70                                   ; FUN_14071bb70 (144B)
  00014058082c: mov      eax, dword ptr [rbp - 0x41]                 
  00014058082f: movdqa   xmm1, xmmword ptr [rip + 0x2546319]           ; 0x142ac6b50 .rdata 0x142ac6b50 (u32=0x0, f32=0, f64=8.6917e-311)
  000140580837: xor      r12d, r12d                                  
  00014058083a: test     byte ptr [r14 + 0x125], 0x80                
  000140580842: mov      edx, r12d                                   
  000140580845: xorps    xmm0, xmm0                                  
  000140580848: mov      dword ptr [rbp - 0x2d], edi                 
  00014058084b: mov      ecx, 0xa000                                 
  000140580850: mov      dword ptr [rbp - 0x31], edx                 
  000140580853: mov      r8d, edi                                    
  000140580856: mov      dword ptr [rbp - 0x39], 0x18                
  00014058085d: mov      byte ptr [rbp - 0x35], 0                    
  000140580861: mov      edi, r12d                                   
  000140580864: movdqa   xmmword ptr [rbp - 0x29], xmm0              
  000140580869: mov      esi, r12d                                   
  00014058086c: movdqa   xmmword ptr [rbp - 0x19], xmm1              
  000140580871: mov      dword ptr [rbp - 5], r12d                   
  000140580875: mov      dword ptr [rbp - 1], ecx                    
  000140580878: mov      dword ptr [rbp + 3], r12d                   
  00014058087c: mov      dword ptr [rbp + 7], r12d                   
  000140580880: mov      dword ptr [rbp - 9], eax                    
  000140580883: jne      0x14058088a                                 
  000140580885: xor      r11b, r11b                                  
  000140580888: jmp      0x1405808ad                                 
  00014058088a: lea      rdx, [rbp - 0x39]                           
  00014058088e: lea      rcx, [r14 + 0x118]                          
  000140580895: call     0x14071bb70                                   ; FUN_14071bb70 (144B)
  00014058089a: mov      ecx, dword ptr [rbp - 1]                    
  00014058089d: mov      r11b, 1                                     
  0001405808a0: mov      r8d, dword ptr [rbp - 0x2d]                 
  0001405808a4: mov      edx, dword ptr [rbp - 0x31]                 
  0001405808a7: mov      esi, dword ptr [rbp + 3]                    
  0001405808aa: mov      edi, dword ptr [rbp - 5]                    
  0001405808ad: movzx    r10d, byte ptr [r14 + 0x32]                 
  0001405808b2: mov      rax, r15                                    
  0001405808b5: and      r10b, r15b                                  
  0001405808b8: mov      r13d, 8                                     
  0001405808be: cmove    rax, r13                                    
  0001405808c2: mov      rax, qword ptr [rax + r14]                  
  0001405808c6: mov      r9, rax                                     
  0001405808c9: shl      rax, 5                                      
  0001405808cd: shr      r9, 0x3b                                    
  0001405808d1: mov      rax, qword ptr [rax + 0x18]                 
  0001405808d5: mov      r9, qword ptr [rax + r9*8]                  
  0001405808d9: mov      eax, dword ptr [r9 + 0x1cc]                 
  0001405808e0: mov      r9, r15                                     
  0001405808e3: test     r9b, r10b                                   
  0001405808e6: mov      r15d, 0x1000                                
  0001405808ec: cmove    r9, r13                                     
  0001405808f0: mov      r9, qword ptr [r9 + r14]                    
  0001405808f4: mov      r10, r9                                     
  0001405808f7: shl      r9, 5                                       
  0001405808fb: shr      r10, 0x3b                                   
  0001405808ff: mov      r9, qword ptr [r9 + 0x18]                   
  000140580903: mov      r10, qword ptr [r9 + r10*8]                 
  000140580907: movzx    r9d, byte ptr [r14 + 0x39]                  
  00014058090c: and      r9b, 1                                      
  000140580910: cmove    eax, r15d                                   
  000140580914: test     r9b, 1                                      
  000140580918: movsxd   r9, eax                                     
  00014058091b: mov      r15d, r12d                                  
  00014058091e: cmovne   r15d, dword ptr [r10 + 0x1c8]               
  000140580926: movsxd   rax, dword ptr [rbp + 0x7f]                 
  00014058092a: imul     r9, rax                                     
  00014058092e: mov      dword ptr [rbp + 0x67], r15d                
  000140580932: sar      r9, 0xc                                     
  000140580936: mov      qword ptr [rbp + 0x7f], r9                  
  00014058093a: test     r11b, r11b                                  
  00014058093d: je       0x1405809d2                                 
  000140580943: mov      eax, dword ptr [rbp - 0x25]                 
  000140580946: mov      r10d, dword ptr [rbp - 0x29]                
  00014058094a: add      eax, 0x1000                                 
  00014058094f: movsxd   r15, dword ptr [rbp - 0x15]                 
  000140580953: add      r10d, eax                                   
  000140580956: movsxd   rax, dword ptr [rbp + 0x6f]                 
  00014058095a: movsxd   r13, dword ptr [rbp - 0xd]                  
  00014058095e: mov      r11d, dword ptr [rbp - 0x21]                
  000140580962: imul     r15, rax                                    
  000140580966: movsxd   rax, dword ptr [rbp + 0x77]                 
  00014058096a: imul     r13, rax                                    
  00014058096e: movsxd   rax, r8d                                    
  000140580971: sar      r13, 0xc                                    
  000140580975: add      r13d, dword ptr [rbp - 0x11]                
  000140580979: sar      r15, 0xc                                    
  00014058097d: add      r15d, dword ptr [rbp - 0x19]                
  000140580981: test     r10d, r10d                                  
  000140580984: cmovs    r10d, r12d                                  
  000140580988: movsxd   r9, r10d                                    
  00014058098b: imul     r9, rax                                     
  00014058098f: sar      r9, 0xc                                     
  000140580993: movsxd   r8, r9d                                     
  000140580996: add      r11d, 0x1000                                
  00014058099d: cmovs    r11d, r12d                                  
  0001405809a1: movsxd   rax, r11d                                   
  0001405809a4: imul     r8, rax                                     
  0001405809a8: movsxd   rax, dword ptr [rbp + 0x7f]                 
  0001405809ac: sar      r8, 0xc                                     
  0001405809b0: movsxd   r9, r8d                                     
  0001405809b3: imul     r9, rax                                     
  0001405809b7: sar      r9, 0xc                                     
  0001405809bb: add      r9d, edx                                    
  0001405809be: add      r9d, dword ptr [rbp + 0x67]                 
  0001405809c2: cmp      r9d, esi                                    
  0001405809c5: jl       0x1405809de                                 
  0001405809c7: cmp      r9d, ecx                                    
  0001405809ca: mov      esi, r9d                                    
  0001405809cd: cmovg    esi, ecx                                    
  0001405809d0: jmp      0x1405809de                                 
  0001405809d2: mov      r13d, dword ptr [rbp + 0x77]                
  0001405809d6: lea      esi, [r15 + r9]                             
  0001405809da: mov      r15d, dword ptr [rbp + 0x6f]                
  0001405809de: test     ebx, ebx                                    
  0001405809e0: jne      0x1405809ea                                 
  0001405809e2: test     esi, esi                                    
  0001405809e4: je       0x140580a73                                 
  0001405809ea: lea      rdx, [rbp + 0x67]                           
  0001405809ee: lea      rcx, [r14 + 0x208]                          
  0001405809f5: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  0001405809fa: test     byte ptr [r14 + 0x32], 0x10                 
  0001405809ff: mov      ecx, 8                                      
  000140580a04: mov      edx, 0x10                                   
  000140580a09: cmove    edx, ecx                                    
  000140580a0c: lea      rcx, [r14 + 0x208]                          
  000140580a13: mov      rdx, qword ptr [rdx + r14]                  
  000140580a17: shl      rdx, 5                                      
  000140580a1b: movsxd   rbx, dword ptr [rdx + 0x194]                
  000140580a22: movsxd   rdx, dword ptr [rax]                        
  000140580a25: imul     rbx, rdx                                    
  000140580a29: lea      rdx, [rbp + 0x6f]                           
  000140580a2d: sar      rbx, 0xc                                    
  000140580a31: add      ebx, edi                                    
  000140580a33: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  000140580a38: test     byte ptr [r14 + 0x32], 0x10                 
  000140580a3d: mov      edx, 8                                      
  000140580a42: mov      ecx, 0x10                                   
  000140580a47: cmove    ecx, edx                                    
  000140580a4a: mov      rcx, qword ptr [rcx + r14]                  
  000140580a4e: shl      rcx, 5                                      
  000140580a52: movsxd   rdx, dword ptr [rcx + 0x198]                
  000140580a59: movsxd   rcx, dword ptr [rax]                        
  000140580a5c: imul     rdx, rcx                                    
  000140580a60: sar      rdx, 0xc                                    
  000140580a64: cmp      esi, edx                                    
  000140580a66: jge      0x140580a6c                                 
  000140580a68: mov      esi, edx                                    
  000140580a6a: jmp      0x140580a71                                 
  000140580a6c: cmp      esi, ebx                                    
  000140580a6e: cmovg    esi, ebx                                    
  000140580a71: test     esi, esi                                    
  000140580a73: jns      0x140580a7a                                 
  000140580a75: mov      esi, r12d                                   
  000140580a78: jmp      0x140580a84                                 
  000140580a7a: mov      eax, 0xa000                                 
  000140580a7f: cmp      esi, eax                                    
  000140580a81: cmovg    esi, eax                                    
  000140580a84: mov      eax, 0x3e80                                 
  000140580a89: test     r15d, r15d                                  
  000140580a8c: jns      0x140580a93                                 
  000140580a8e: mov      r15d, r12d                                  
  000140580a91: jmp      0x140580a9a                                 
  000140580a93: cmp      r15d, eax                                   
  000140580a96: cmovg    r15d, eax                                   
  000140580a9a: test     r13d, r13d                                  
  000140580a9d: js       0x140580aa9                                 
  000140580a9f: cmp      r13d, eax                                   
  000140580aa2: mov      r12d, r13d                                  
  000140580aa5: cmovg    r12d, eax                                   
  000140580aa9: mov      eax, dword ptr [r14 + 0x104]                
  000140580ab0: cmp      eax, esi                                    
  000140580ab2: je       0x140580ace                                 
  000140580ab4: mov      r8d, esi                                    
  000140580ab7: lea      rcx, [rbp + 0x67]                           
  000140580abb: sub      r8d, eax                                    
  000140580abe: mov      edx, 0x14                                   
  000140580ac3: mov      eax, dword ptr [r14]                        
  000140580ac6: mov      dword ptr [rbp + 0x67], eax                 
  000140580ac9: call     0x140775df0                                   ; FUN_140775df0 (96B)
  000140580ace: mov      eax, dword ptr [r14 + 0x108]                
  000140580ad5: cmp      eax, r15d                                   
  000140580ad8: je       0x140580af4                                 
  000140580ada: mov      r8d, r15d                                   
  000140580add: lea      rcx, [rbp + 0x67]                           
  000140580ae1: sub      r8d, eax                                    
  000140580ae4: mov      edx, 0x12                                   
  000140580ae9: mov      eax, dword ptr [r14]                        
  000140580aec: mov      dword ptr [rbp + 0x67], eax                 
  000140580aef: call     0x140775df0                                   ; FUN_140775df0 (96B)
  000140580af4: mov      dword ptr [r14 + 0x104], esi                
  000140580afb: mov      dword ptr [r14 + 0x108], r15d               
  000140580b02: mov      dword ptr [r14 + 0x10c], r12d               
  000140580b09: add      rsp, 0x88                                   
  000140580b10: pop      r15                                         
  000140580b12: pop      r14                                         
  000140580b14: pop      r13                                         
  000140580b16: pop      r12                                         
  000140580b18: pop      rdi                                         
  000140580b19: pop      rsi                                         
  000140580b1a: pop      rbx                                         
  000140580b1b: pop      rbp                                         
  000140580b1c: ret                                                  

=== FUN_14057be80 @ 0x14057be80 [0x14057be80..0x14057bff9, total=377B, showing=377B] ===
  00014057be80: mov      qword ptr [rsp + 0x20], rbp                 
  00014057be85: push     rsi                                         
  00014057be86: sub      rsp, 0x20                                   
  00014057be8a: mov      rsi, rcx                                    
  00014057be8d: mov      rcx, qword ptr [rcx + 0x168]                
  00014057be94: test     rcx, rcx                                    
  00014057be97: jne      0x14057bee4                                 
  00014057be99: mov      rcx, rsi                                    
  00014057be9c: call     0x140734b20                                   ; FUN_140734b20 (77B)
  00014057bea1: lea      rcx, [rsi + 0x208]                          
  00014057bea8: lea      rdx, [rsp + 0x30]                           
  00014057bead: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  00014057beb2: movsxd   rbp, dword ptr [rax]                        
  00014057beb5: shl      rbp, 8                                      
  00014057beb9: sar      rbp, 0xc                                    
  00014057bebd: add      ebp, dword ptr [rsi + 0x20c]                
  00014057bec3: jns      0x14057beca                                 
  00014057bec5: mov      ebp, 0x7fffffff                             
  00014057beca: mov      edx, ebp                                    
  00014057becc: mov      dword ptr [rsi + 0x20c], ebp                
  00014057bed2: mov      rcx, rsi                                    
  00014057bed5: mov      rbp, qword ptr [rsp + 0x48]                 
  00014057beda: add      rsp, 0x20                                   
  00014057bede: pop      rsi                                         
  00014057bedf: jmp      0x1407295a0                                 
  00014057bee4: movzx    eax, byte ptr [rsi + 0x93]                  
  00014057beeb: cmp      al, 9                                       
  00014057beed: je       0x14057bf1c                                 
  00014057beef: test     byte ptr [rsi + 0x31], 0x30                 
  00014057bef3: je       0x14057bf0a                                 
  00014057bef5: cmp      al, 3                                       
  00014057bef7: je       0x14057bf0a                                 
  00014057bef9: mov      rax, qword ptr [rcx]                        
  00014057befc: mov      rbp, qword ptr [rsp + 0x48]                 
  00014057bf01: add      rsp, 0x20                                   
  00014057bf05: pop      rsi                                         
  00014057bf06: jmp      qword ptr [rax + 0x38]                      
  00014057bf0a: mov      rcx, rsi                                    
  00014057bf0d: mov      rbp, qword ptr [rsp + 0x48]                 
  00014057bf12: add      rsp, 0x20                                   
  00014057bf16: pop      rsi                                         
  00014057bf17: jmp      0x140734b20                                   ; FUN_140734b20 (77B)
  00014057bf1c: mov      qword ptr [rsp + 0x38], rbx                 
  00014057bf21: lea      rcx, [rsi + 0x208]                          
  00014057bf28: mov      ebx, dword ptr [rsi + 0x20c]                
  00014057bf2e: lea      rdx, [rsp + 0x30]                           
  00014057bf33: mov      qword ptr [rsp + 0x40], rdi                 
  00014057bf38: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  00014057bf3d: mov      ecx, dword ptr [rsi + 0x20c]                
  00014057bf43: mov      ebp, 0x7fffffff                             
  00014057bf48: movsxd   rdi, dword ptr [rax]                        
  00014057bf4b: shl      rdi, 8                                      
  00014057bf4f: sar      rdi, 0xc                                    
  00014057bf53: add      edi, ebx                                    
  00014057bf55: cmovs    edi, ebp                                    
  00014057bf58: sub      edi, ebx                                    
  00014057bf5a: add      ecx, edi                                    
  00014057bf5c: mov      edx, edi                                    
  00014057bf5e: cmovs    ecx, ebp                                    
  00014057bf61: mov      dword ptr [rsi + 0x20c], ecx                
  00014057bf67: mov      rcx, qword ptr [rsi + 0x168]                
  00014057bf6e: mov      rax, qword ptr [rcx]                        
  00014057bf71: call     qword ptr [rax + 0x60]                      
  00014057bf74: test     byte ptr [rsi + 0x31], 0x30                 
  00014057bf78: je       0x14057bf92                                 
  00014057bf7a: cmp      byte ptr [rsi + 0x93], 3                    
  00014057bf81: je       0x14057bf92                                 
  00014057bf83: mov      rcx, qword ptr [rsi + 0x168]                
  00014057bf8a: mov      rax, qword ptr [rcx]                        
  00014057bf8d: call     qword ptr [rax + 0x38]                      
  00014057bf90: jmp      0x14057bf9a                                 
  00014057bf92: mov      rcx, rsi                                    
  00014057bf95: call     0x140734b20                                   ; FUN_140734b20 (77B)
  00014057bf9a: cmp      byte ptr [rsi + 0x46], 0                    
  00014057bf9e: jg       0x14057bfa6                                 
  00014057bfa0: test     byte ptr [rsi + 0x34], 2                    
  00014057bfa4: je       0x14057bfbe                                 
  00014057bfa6: mov      rcx, qword ptr [rsi + 0x168]                
  00014057bfad: mov      rax, qword ptr [rcx + 0x18]                 
  00014057bfb1: shl      rax, 5                                      
  00014057bfb5: test     byte ptr [rax + 0x8c], 1                    
  00014057bfbc: je       0x14057bfc6                                 
  00014057bfbe: mov      edx, dword ptr [rsi + 0x20c]                
  00014057bfc4: jmp      0x14057bfdd                                 
  00014057bfc6: mov      rax, qword ptr [rcx]                        
  00014057bfc9: mov      edx, edi                                    
  00014057bfcb: call     qword ptr [rax + 0x68]                      
  00014057bfce: test     ebx, ebx                                    
  00014057bfd0: mov      eax, ebx                                    
  00014057bfd2: mov      edx, ebx                                    
  00014057bfd4: cmovs    eax, ebp                                    
  00014057bfd7: mov      dword ptr [rsi + 0x20c], eax                
  00014057bfdd: mov      rcx, rsi                                    
  00014057bfe0: mov      rbx, qword ptr [rsp + 0x38]                 
  00014057bfe5: mov      rdi, qword ptr [rsp + 0x40]                 
  00014057bfea: mov      rbp, qword ptr [rsp + 0x48]                 
  00014057bfef: add      rsp, 0x20                                   
  00014057bff3: pop      rsi                                         
  00014057bff4: jmp      0x1407295a0                                 

=== 0x1405a2b70 [no .pdata, showing=256B] ===
  0001405a2b70: mov      rcx, qword ptr [rcx + 0x18]                 
  0001405a2b74: jmp      0x14073ea50                                   ; FUN_14073ea50 (17B)
  0001405a2b79: int3                                                 
  0001405a2b7a: int3                                                 
  0001405a2b7b: int3                                                 
  0001405a2b7c: int3                                                 
  0001405a2b7d: int3                                                 
  0001405a2b7e: int3                                                 
  0001405a2b7f: int3                                                 
  0001405a2b80: movzx    ecx, word ptr [rip + 0x35fb5f5]               ; 0x143b9e17c DAT_143b9e17c (.data, init=0x0)
  0001405a2b87: mov      eax, 0x4000                                 
  0001405a2b8c: sub      eax, ecx                                    
  0001405a2b8e: ret                                                  
  0001405a2b8f: int3                                                 
  0001405a2b90: cmp      byte ptr [rcx + 0x5a], 0                    
  0001405a2b94: mov      rax, qword ptr [rcx + 0x18]                 
  0001405a2b98: jle      0x1405a2b9d                                 
  0001405a2b9a: or       dword ptr [rdx], 1                          
  0001405a2b9d: cmp      byte ptr [rcx + 0x59], 0                    
  0001405a2ba1: jle      0x1405a2ba6                                 
  0001405a2ba3: or       dword ptr [rdx], 0x40                       
  0001405a2ba6: test     byte ptr [rax + 0x31], 0x30                 
  0001405a2baa: je       0x1405a2bc0                                 
  0001405a2bac: mov      rax, qword ptr [rcx + 0x20]                 
  0001405a2bb0: shl      rax, 5                                      
  0001405a2bb4: test     byte ptr [rax + 0x100], 1                   
  0001405a2bbb: je       0x1405a2bc0                                 
  0001405a2bbd: or       dword ptr [rdx], 1                          
  0001405a2bc0: ret                                                  
  0001405a2bc1: int3                                                 
  0001405a2bc2: int3                                                 
  0001405a2bc3: int3                                                 
  0001405a2bc4: int3                                                 
  0001405a2bc5: int3                                                 
  0001405a2bc6: int3                                                 
  0001405a2bc7: int3                                                 
  0001405a2bc8: int3                                                 
  0001405a2bc9: int3                                                 
  0001405a2bca: int3                                                 
  0001405a2bcb: int3                                                 
  0001405a2bcc: int3                                                 
  0001405a2bcd: int3                                                 
  0001405a2bce: int3                                                 
  0001405a2bcf: int3                                                 
  0001405a2bd0: mov      qword ptr [rsp + 8], rbx                    
  0001405a2bd5: mov      qword ptr [rsp + 0x10], rbp                 
  0001405a2bda: mov      qword ptr [rsp + 0x18], rsi                 
  0001405a2bdf: push     rdi                                         
  0001405a2be0: sub      rsp, 0x20                                   
  0001405a2be4: mov      rax, qword ptr [rcx]                        
  0001405a2be7: mov      rbx, r8                                     
  0001405a2bea: mov      rsi, qword ptr [rcx + 0x18]                 
  0001405a2bee: mov      rbp, rdx                                    
  0001405a2bf1: mov      rdi, rcx                                    
  0001405a2bf4: call     qword ptr [rax + 0x80]                      
  0001405a2bfa: mov      dword ptr [rbx + 0x28], eax                 
  0001405a2bfd: mov      rcx, rdi                                    
  0001405a2c00: mov      rax, qword ptr [rdi]                        
  0001405a2c03: call     qword ptr [rax + 0x78]                      
  0001405a2c06: mov      dword ptr [rbx + 0x2c], eax                 
  0001405a2c09: cmp      byte ptr [rdi + 0x5a], 0                    
  0001405a2c0d: jle      0x1405a2c12                                 
  0001405a2c0f: or       dword ptr [rbx], 1                          
  0001405a2c12: cmp      byte ptr [rdi + 0x59], 0                    
  0001405a2c16: jle      0x1405a2c1b                                 
  0001405a2c18: or       dword ptr [rbx], 0x40                       
  0001405a2c1b: test     byte ptr [rsi + 0x31], 0x30                 
  0001405a2c1f: je       0x1405a2c35                                 
  0001405a2c21: mov      rax, qword ptr [rdi + 0x20]                 
  0001405a2c25: shl      rax, 5                                      
  0001405a2c29: test     byte ptr [rax + 0x100], 1                   
  0001405a2c30: je       0x1405a2c35                                 
  0001405a2c32: or       dword ptr [rbx], 1                          
  0001405a2c35: mov      rax, qword ptr [rdi]                        
  0001405a2c38: mov      r8, rbx                                     
  0001405a2c3b: mov      rdx, rbp                                    
  0001405a2c3e: mov      rcx, rdi                                    
  0001405a2c41: mov      rbx, qword ptr [rsp + 0x30]                 
  0001405a2c46: mov      rbp, qword ptr [rsp + 0x38]                 
  0001405a2c4b: mov      rsi, qword ptr [rsp + 0x40]                 
  0001405a2c50: add      rsp, 0x20                                   
  0001405a2c54: pop      rdi                                         
  0001405a2c55: jmp      qword ptr [rax + 0xa8]                      
  0001405a2c5c: int3                                                 
  0001405a2c5d: int3                                                 
  0001405a2c5e: int3                                                 
  0001405a2c5f: int3                                                 
  0001405a2c60: push     rbp                                         
  0001405a2c62: push     rsi                                         
  0001405a2c63: push     r12                                         
  0001405a2c65: push     r14                                         
  0001405a2c67: push     r15                                         
  0001405a2c69: sub      rsp, 0x140                                  

=== FUN_14059c310 @ 0x14059c310 [0x14059c310..0x14059c489, total=377B, showing=377B] ===
  00014059c310: mov      qword ptr [rsp + 0x10], rbx                 
  00014059c315: mov      qword ptr [rsp + 0x18], rbp                 
  00014059c31a: mov      qword ptr [rsp + 0x20], rsi                 
  00014059c31f: push     rdi                                         
  00014059c320: push     r12                                         
  00014059c322: push     r14                                         
  00014059c324: sub      rsp, 0xf0                                   
  00014059c32b: mov      eax, dword ptr [rip + 0x3c3d1ef]              ; 0x1441d9520 DAT_1441d9520 (.bss)
  00014059c331: mov      rbp, rdx                                    
  00014059c334: add      eax, 1                                      
  00014059c337: mov      r12d, 1                                     
  00014059c33d: mov      r14, r9                                     
  00014059c340: mov      rdi, r8                                     
  00014059c343: cmove    eax, r12d                                   
  00014059c347: mov      rsi, rcx                                    
  00014059c34a: mov      dword ptr [rip + 0x3c3d1d0], eax              ; 0x1441d9520 DAT_1441d9520 (.bss)
  00014059c350: mov      qword ptr [rcx + 0x38], rdx                 
  00014059c354: lea      rdx, [rsp + 0x20]                           
  00014059c359: mov      dword ptr [rcx + 0x18], eax                 
  00014059c35c: call     0x14059bcf0                                   ; FUN_14059bcf0 (221B)
  00014059c361: mov      rdx, rdi                                    
  00014059c364: lea      rcx, [rsi + 0x40]                           
  00014059c368: call     0x14238ec20                                   ; FUN_14238ec20 (247B)
  00014059c36d: lea      rcx, [rsi + 0x40]                           
  00014059c371: call     0x14238ed80                                   ; FUN_14238ed80 (29B)
  00014059c376: movzx    eax, byte ptr [rsi + 0x70]                  
  00014059c37a: mov      rbx, qword ptr [rsp + 0x20]                 
  00014059c37f: shr      al, 5                                       
  00014059c382: test     r12b, al                                    
  00014059c385: je       0x14059c3d8                                 
  00014059c387: movzx    eax, byte ptr [rsi + 0x70]                  
  00014059c38b: lea      rcx, [rsi + 0x50]                           
  00014059c38f: shr      al, 6                                       
  00014059c392: test     r12b, al                                    
  00014059c395: je       0x14059c3d8                                 
  00014059c397: call     0x14054de10                                   ; FUN_14054de10 (103B)
  00014059c39c: mov      rdi, rax                                    
  00014059c39f: test     rax, rax                                    
  00014059c3a2: je       0x14059c3d8                                 
  00014059c3a4: test     rbx, rbx                                    
  00014059c3a7: jne      0x14059c3c1                                 
  00014059c3a9: mov      rcx, qword ptr [rsi + 0x10]                 
  00014059c3ad: lea      rdx, [rsi + 0x88]                           
  00014059c3b4: call     0x140784010                                 
  00014059c3b9: mov      rbx, rax                                    
  00014059c3bc: test     rax, rax                                    
  00014059c3bf: je       0x14059c3d8                                 
  00014059c3c1: lea      rcx, [rsi + 0x28]                           
  00014059c3c5: mov      rdx, rbx                                    
  00014059c3c8: call     0x140781420                                   ; FUN_140781420 (84B)
  00014059c3cd: mov      rdx, rbx                                    
  00014059c3d0: mov      rcx, rdi                                    
  00014059c3d3: call     0x14057b8b0                                   ; FUN_14057b8b0 (77B)
  00014059c3d8: xor      edx, edx                                    
  00014059c3da: lea      rcx, [rsp + 0x20]                           
  00014059c3df: call     0x140781420                                   ; FUN_140781420 (84B)
  00014059c3e4: or       dword ptr [rsi + 0x78], 0x2000              
  00014059c3eb: movzx    eax, byte ptr [r14]                         
  00014059c3ef: mov      byte ptr [rsi + 0x22], al                   
  00014059c3f2: or       byte ptr [rsi + 0x1c], r12b                 
  00014059c3f6: cmp      byte ptr [rip + 0x3d07613], 0                 ; 0x1442a3a10 DAT_1442a3a10 (.bss)
  00014059c3fd: je       0x14059c5c6                                 
  00014059c403: mov      rax, qword ptr [rbp + 0x20]                 
  00014059c407: mov      rcx, rax                                    
  00014059c40a: shl      rax, 5                                      
  00014059c40e: shr      rcx, 0x3b                                   
  00014059c412: mov      rax, qword ptr [rax + 0x18]                 
  00014059c416: mov      rcx, qword ptr [rax + rcx*8]                
  00014059c41a: cmp      byte ptr [rcx], 0                           
  00014059c41d: je       0x14059c5c6                                 
  00014059c423: or       byte ptr [rsi + 0x1d], r12b                 
  00014059c427: cmp      byte ptr [rip + 0x3d075e2], 0                 ; 0x1442a3a10 DAT_1442a3a10 (.bss)
  00014059c42e: je       0x14059c5c6                                 
  00014059c434: mov      rax, qword ptr [rsi + 0x38]                 
  00014059c438: mov      rax, qword ptr [rax + 0x20]                 
  00014059c43c: mov      rcx, rax                                    
  00014059c43f: shl      rax, 5                                      
  00014059c443: shr      rcx, 0x3b                                   
  00014059c447: mov      rax, qword ptr [rax + 0x18]                 
  00014059c44b: mov      rcx, qword ptr [rax + rcx*8]                
  00014059c44f: cmp      byte ptr [rcx], 0                           
  00014059c452: je       0x14059c5c6                                 
  00014059c458: call     0x1405fc330                                 
  00014059c45d: mov      r14, rax                                    
  00014059c460: test     rax, rax                                    
  00014059c463: je       0x14059c5c6                                 
  00014059c469: xor      ecx, ecx                                    
  00014059c46b: call     0x1405fc3a0                                   ; FUN_1405fc3a0 (35B)
  00014059c470: cmp      dword ptr [r14 + 0x30], 0                   
  00014059c475: ja       0x14059c5a0                                 
  00014059c47b: mov      rcx, qword ptr [rsi + 0x38]                 
  00014059c47f: lea      rbx, [rip + 0x252b8ba]                        ; 0x142ac7d40 "Order Initializing: "
  00014059c486: mov      rax, qword ptr [rsi]                        
