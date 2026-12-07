
=== FUN_140739990 @ 0x140739990 [0x140739990..0x14073af10, total=5504B, showing=5504B] ===
  000140739990: push     rbp                                         
  000140739992: push     rbx                                         
  000140739993: push     rsi                                         
  000140739994: push     rdi                                         
  000140739995: push     r12                                         
  000140739997: push     r13                                         
  000140739999: push     r14                                         
  00014073999b: push     r15                                         
  00014073999d: mov      eax, 0x20138                                
  0001407399a2: call     0x141bba710                                   ; FUN_141bba710 (78B)
  0001407399a7: sub      rsp, rax                                    
  0001407399aa: lea      rbp, [rsp + 0x30]                           
  0001407399af: mov      rcx, qword ptr [rip + 0x3a9fb82]              ; 0x1441d9538 DAT_1441d9538 (.bss)
  0001407399b6: call     0x1407a1410                                   ; FUN_1407a1410 (25B)
  0001407399bb: mov      r8d, dword ptr [rip + 0x385947e]              ; 0x143f92e40 DAT_143f92e40 (.bss)
  0001407399c2: xor      r12d, r12d                                  
  0001407399c5: add      r8d, 0xf                                    
  0001407399c9: mov      dword ptr [rbp + 0x100], r12d               
  0001407399d0: shr      r8, 4                                       
  0001407399d4: mov      r14d, r12d                                  
  0001407399d7: shl      r8, 3                                       
  0001407399db: lea      rax, [r8 + 0xf]                             
  0001407399df: cmp      rax, r8                                     
  0001407399e2: ja       0x1407399ee                                 
  0001407399e4: movabs   rax, 0xffffffffffffff0                      
  0001407399ee: and      rax, 0xfffffffffffffff0                     
  0001407399f2: call     0x141bba710                                   ; FUN_141bba710 (78B)
  0001407399f7: sub      rsp, rax                                    
  0001407399fa: xor      edx, edx                                    
  0001407399fc: lea      r15, [rsp + 0x30]                           
  000140739a01: mov      rcx, r15                                    
  000140739a04: mov      qword ptr [rbp + 0x80], r15                 
  000140739a0b: call     0x141bc2b40                                   ; FUN_141bc2b40 (400B)
  000140739a10: movzx    eax, word ptr [rip + 0x3464229]               ; 0x143b9dc40 DAT_143b9dc40 (.data, init=0xffffffffffffffff)
  000140739a17: lea      r13, [rip - 0x739a1e]                         ; 0x140000000 
  000140739a1e: mov      ecx, 0xffff                                 
  000140739a23: lea      rbx, [rip + 0x3859416]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  000140739a2a: cmp      ax, cx                                      
  000140739a2d: je       0x14073a4a7                                 
  000140739a33: mov      edx, eax                                    
  000140739a35: mov      rcx, rbx                                    
  000140739a38: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  000140739a3d: mov      rbx, rax                                    
  000140739a40: test     rax, rax                                    
  000140739a43: je       0x14073a4a0                                 
  000140739a49: movabs   rax, 0x7ffffffffffffff                      
  000140739a53: mov      esi, 8                                      
  000140739a58: test     byte ptr [rbx + 0x37], 0x40                 
  000140739a5c: je       0x140739ac7                                 
  000140739a5e: or       byte ptr [rbx + 0x3b], 2                    
  000140739a62: movsxd   rsi, dword ptr [rbx + 0x104]                
  000140739a69: movsxd   rax, dword ptr [rbx + 0x7c]                 
  000140739a6d: movsxd   rcx, dword ptr [rbx + 0x80]                 
  000140739a74: imul     rax, rax                                    
  000140739a78: imul     rcx, rcx                                    
  000140739a7c: add      rcx, rax                                    
  000140739a7f: mov      rax, rsi                                    
  000140739a82: imul     rax, rsi                                    
  000140739a86: cmp      rax, rcx                                    
  000140739a89: jae      0x140739ab8                                 
  000140739a8b: lea      rcx, [rbx + 0x7c]                           
  000140739a8f: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  000140739a94: movsxd   rax, dword ptr [rbx + 0x7c]                 
  000140739a98: imul     rax, rsi                                    
  000140739a9c: sar      rax, 0xc                                    
  000140739aa0: mov      dword ptr [rbx + 0x7c], eax                 
  000140739aa3: movsxd   rax, dword ptr [rbx + 0x80]                 
  000140739aaa: imul     rax, rsi                                    
  000140739aae: sar      rax, 0xc                                    
  000140739ab2: mov      dword ptr [rbx + 0x80], eax                 
  000140739ab8: mov      esi, 8                                      
  000140739abd: movabs   rax, 0x7ffffffffffffff                      
  000140739ac7: mov      rcx, qword ptr [rbx + 0x168]                
  000140739ace: test     rcx, rcx                                    
  000140739ad1: je       0x140739ae7                                 
  000140739ad3: test     qword ptr [rbx + 0x170], rax                
  000140739ada: je       0x140739ae7                                 
  000140739adc: mov      rax, qword ptr [rcx]                        
  000140739adf: call     qword ptr [rax + 0x48]                      
  000140739ae2: jmp      0x140739d47                                 
  000140739ae7: cmp      qword ptr [rbx + 0x150], r12                
  000140739aee: je       0x140739b5d                                 
  000140739af0: lea      rdx, [rbp + 0x38]                           
  000140739af4: mov      qword ptr [rbp + 0x38], r12                 
  000140739af8: mov      rcx, rbx                                    
  000140739afb: mov      qword ptr [rbp + 0x40], r12                 
  000140739aff: mov      qword ptr [rbp + 0x48], r12                 
  000140739b03: mov      dword ptr [rbp + 0x50], 0x1000              
  000140739b0a: call     0x140575920                                   ; FUN_140575920 (396B)
  000140739b0f: lea      rax, [rbp + 0x38]                           
  000140739b13: lea      rdx, [rbp + 0x20158]                        
  000140739b1a: mov      qword ptr [rbp + 0x20158], rax              
  000140739b21: lea      rcx, [rbx + 0x150]                          
  000140739b28: call     0x14071de00                                   ; FUN_14071de00 (64B)
  000140739b2d: movzx    ecx, byte ptr [rbx + 0x33]                  
  000140739b31: lea      rdx, [rbp + 0x38]                           
  000140739b35: test     eax, eax                                    
  000140739b37: je       0x140739b4c                                 
  000140739b39: and      cl, 0xe3                                    
  000140739b3c: mov      byte ptr [rbx + 0x33], cl                   
  000140739b3f: mov      rcx, rbx                                    
  000140739b42: call     0x14057b9e0                                   ; FUN_14057b9e0 (568B)
  000140739b47: jmp      0x140739d47                                 
  000140739b4c: and      cl, 0xf3                                    
  000140739b4f: or       cl, 0x10                                    
  000140739b52: mov      byte ptr [rbx + 0x33], cl                   
  000140739b55: mov      rcx, rbx                                    
  000140739b58: call     0x14057b9e0                                   ; FUN_14057b9e0 (568B)
  000140739b5d: cmp      byte ptr [rbx + 0x45], r12b                 
  000140739b61: jg       0x140739d47                                 
  000140739b67: cmp      byte ptr [rbx + 0x34], r12b                 
  000140739b6b: jl       0x140739d47                                 
  000140739b71: test     byte ptr [rbx + 0x3a], 2                    
  000140739b75: jne      0x140739d47                                 
  000140739b7b: test     byte ptr [rbx + 0x31], 0x40                 
  000140739b7f: jne      0x140739d47                                 
  000140739b85: cmp      byte ptr [rbx + 0x93], 3                    
  000140739b8c: jb       0x140739ba1                                 
  000140739b8e: mov      eax, dword ptr [rbx + 0x80]                 
  000140739b94: or       eax, dword ptr [rbx + 0x7c]                 
  000140739b97: je       0x140739ba1                                 
  000140739b99: mov      rcx, rbx                                    
  000140739b9c: call     0x14073d770                                   ; FUN_14073d770 (56B)
  000140739ba1: movzx    r8d, byte ptr [rbx + 0x32]                  
  000140739ba6: mov      eax, 0x10                                   
  000140739bab: and      r8b, 4                                      
  000140739baf: cmove    rax, rsi                                    
  000140739bb3: mov      rax, qword ptr [rax + rbx]                  
  000140739bb7: mov      rcx, rax                                    
  000140739bba: shl      rax, 5                                      
  000140739bbe: shr      rcx, 0x3b                                   
  000140739bc2: mov      rax, qword ptr [rax + 0x18]                 
  000140739bc6: mov      rcx, qword ptr [rax + rcx*8]                
  000140739bca: movzx    eax, word ptr [rcx + 0x48]                  
  000140739bce: test     eax, eax                                    
  000140739bd0: jne      0x140739c31                                 
  000140739bd2: movsxd   rsi, dword ptr [rbx + 0x104]                
  000140739bd9: movsxd   rax, dword ptr [rbx + 0x7c]                 
  000140739bdd: movsxd   rcx, dword ptr [rbx + 0x80]                 
  000140739be4: imul     rax, rax                                    
  000140739be8: imul     rcx, rcx                                    
  000140739bec: add      rcx, rax                                    
  000140739bef: mov      rax, rsi                                    
  000140739bf2: imul     rax, rsi                                    
  000140739bf6: cmp      rax, rcx                                    
  000140739bf9: jae      0x140739d47                                 
  000140739bff: lea      rcx, [rbx + 0x7c]                           
  000140739c03: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  000140739c08: movsxd   rax, dword ptr [rbx + 0x7c]                 
  000140739c0c: imul     rax, rsi                                    
  000140739c10: sar      rax, 0xc                                    
  000140739c14: mov      dword ptr [rbx + 0x7c], eax                 
  000140739c17: movsxd   rax, dword ptr [rbx + 0x80]                 
  000140739c1e: imul     rax, rsi                                    
  000140739c22: sar      rax, 0xc                                    
  000140739c26: mov      dword ptr [rbx + 0x80], eax                 
  000140739c2c: jmp      0x140739d47                                 
  000140739c31: movzx    edx, byte ptr [rbx + 0x31]                  
  000140739c35: test     dl, 2                                       
  000140739c38: jne      0x140739d32                                 
  000140739c3e: cmp      byte ptr [rbx + 0x46], r12b                 
  000140739c42: jg       0x140739c4a                                 
  000140739c44: test     byte ptr [rbx + 0x34], 2                    
  000140739c48: je       0x140739c6b                                 
  000140739c4a: lea      rax, [rbx + 0x10]                           
  000140739c4e: test     r8b, r8b                                    
  000140739c51: jne      0x140739c57                                 
  000140739c53: lea      rax, [rbx + 8]                              
  000140739c57: mov      rax, qword ptr [rax]                        
  000140739c5a: shl      rax, 5                                      
  000140739c5e: test     byte ptr [rax + 0xee], 0x40                 
  000140739c65: je       0x140739d32                                 
  000140739c6b: mov      eax, r14d                                   
  000140739c6e: lea      rcx, [rbp + 0x108]                          
  000140739c75: cmp      r14d, 0x3fff                                
  000140739c7c: lea      rcx, [rcx + rax*8]                          
  000140739c80: lea      eax, [r14 + 1]                              
  000140739c84: mov      dword ptr [rbp + 0x100], eax                
  000140739c8a: mov      rax, r12                                    
  000140739c8d: cmovb    rax, rcx                                    
  000140739c91: movzx    ecx, byte ptr [rbx + 0x38]                  
  000140739c95: shr      dl, 3                                       
  000140739c98: and      dl, 1                                       
  000140739c9b: mov      qword ptr [rax], rbx                        
  000140739c9e: movzx    eax, cl                                     
  000140739ca1: shr      al, 1                                       
  000140739ca3: and      al, 1                                       
  000140739ca5: cmp      dl, al                                      
  000140739ca7: je       0x140739ce7                                 
  000140739ca9: and      cl, 0xfd                                    
  000140739cac: mov      byte ptr [rbx + 0x38], cl                   
  000140739caf: test     dl, dl                                      
  000140739cb1: je       0x140739ce7                                 
  000140739cb3: mov      eax, dword ptr [rbx + 0x80]                 
  000140739cb9: or       eax, dword ptr [rbx + 0x7c]                 
  000140739cbc: jne      0x140739ce7                                 
  000140739cbe: cmp      byte ptr [rbx + 0x93], 3                    
  000140739cc5: ja       0x140739ce7                                 
  000140739cc7: movzx    edx, byte ptr [rbx + 0x33]                  
  000140739ccb: movzx    eax, dl                                     
  000140739cce: shr      al, 2                                       
  000140739cd1: not      al                                          
  000140739cd3: test     al, 1                                       
  000140739cd5: je       0x140739ce7                                 
  000140739cd7: shr      dl, 3                                       
  000140739cda: not      dl                                          
  000140739cdc: test     dl, 1                                       
  000140739cdf: je       0x140739ce7                                 
  000140739ce1: or       cl, 2                                       
  000140739ce4: mov      byte ptr [rbx + 0x38], cl                   
  000140739ce7: mov      eax, dword ptr [rbx + 0x80]                 
  000140739ced: or       eax, dword ptr [rbx + 0x7c]                 
  000140739cf0: jne      0x140739d1e                                 
  000140739cf2: test     byte ptr [rbx + 0x33], 0xc                  
  000140739cf6: jne      0x140739d1e                                 
  000140739cf8: lea      rax, [rbx + 0x10]                           
  000140739cfc: test     r8b, r8b                                    
  000140739cff: jne      0x140739d05                                 
  000140739d01: lea      rax, [rbx + 8]                              
  000140739d05: mov      rax, qword ptr [rax]                        
  000140739d08: shl      rax, 5                                      
  000140739d0c: test     byte ptr [rax + 0xee], 0x40                 
  000140739d13: jne      0x140739d1e                                 
  000140739d15: mov      r14d, dword ptr [rbp + 0x100]               
  000140739d1c: jmp      0x140739d47                                 
  000140739d1e: movzx    eax, byte ptr [rbx + 0x33]                  
  000140739d22: mov      r14d, dword ptr [rbp + 0x100]               
  000140739d29: and      al, 0xf3                                    
  000140739d2b: or       al, 0x10                                    
  000140739d2d: mov      byte ptr [rbx + 0x33], al                   
  000140739d30: jmp      0x140739d47                                 
  000140739d32: movzx    eax, byte ptr [rbx + 0x33]                  
  000140739d36: test     al, 0x10                                    
  000140739d38: je       0x140739d47                                 
  000140739d3a: and      al, 0xef                                    
  000140739d3c: mov      rcx, rbx                                    
  000140739d3f: mov      byte ptr [rbx + 0x33], al                   
  000140739d42: call     0x140732350                                   ; FUN_140732350 (37B)
  000140739d47: movzx    eax, word ptr [rbx + 4]                     
  000140739d4b: mov      ecx, 0xffff                                 
  000140739d50: cmp      ax, cx                                      
  000140739d53: je       0x140739eb6                                 
  000140739d59: mov      ebx, eax                                    
  000140739d5b: shr      rax, 4                                      
  000140739d5f: mov      rcx, qword ptr [r15 + rax*8]                
  000140739d63: lea      rdi, [r15 + rax*8]                          
  000140739d67: and      ebx, 0xf                                    
  000140739d6a: test     rcx, rcx                                    
  000140739d6d: jne      0x140739e98                                 
  000140739d73: lea      rcx, [rip + 0x38590c6]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  000140739d7a: lea      rcx, [rcx + 0x78]                           
  000140739d7e: lea      rdx, [rcx + rax*8]                          
  000140739d82: mov      eax, dword ptr [rip + 0x3855718]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140739d88: cmp      eax, 0xf                                    
  000140739d8b: ja       0x140739e8e                                 
  000140739d91: mov      ecx, dword ptr [r13 + rax*4 + 0x73ad50]     
  000140739d99: add      rcx, r13                                    
  000140739d9c: jmp      rcx                                         
  000140739d9e: lea      rcx, [rbp + 0x20150]                        
  000140739da5: call     0x1401b43d0                                   ; FUN_1401b43d0 (161B)
  000140739daa: jmp      0x140739e8e                                 
  000140739daf: lea      rcx, [rbp + 0x20150]                        
  000140739db6: call     0x1401b4480                                   ; FUN_1401b4480 (166B)
  000140739dbb: jmp      0x140739e8e                                 
  000140739dc0: lea      rcx, [rbp + 0x20150]                        
  000140739dc7: call     0x1401b4530                                   ; FUN_1401b4530 (173B)
  000140739dcc: jmp      0x140739e8e                                 
  000140739dd1: lea      rcx, [rbp + 0x20150]                        
  000140739dd8: call     0x1401b45e0                                   ; FUN_1401b45e0 (175B)
  000140739ddd: jmp      0x140739e8e                                 
  000140739de2: lea      rcx, [rbp + 0x20150]                        
  000140739de9: call     0x1401b4690                                   ; FUN_1401b4690 (165B)
  000140739dee: jmp      0x140739e8e                                 
  000140739df3: lea      rcx, [rbp + 0x20150]                        
  000140739dfa: call     0x1401b4740                                   ; FUN_1401b4740 (169B)
  000140739dff: jmp      0x140739e8e                                 
  000140739e04: lea      rcx, [rbp + 0x20150]                        
  000140739e0b: call     0x1401b47f0                                   ; FUN_1401b47f0 (161B)
  000140739e10: jmp      0x140739e8e                                 
  000140739e12: lea      rcx, [rbp + 0x20150]                        
  000140739e19: call     0x1401b48a0                                   ; FUN_1401b48a0 (161B)
  000140739e1e: jmp      0x140739e8e                                 
  000140739e20: lea      rcx, [rbp + 0x20150]                        
  000140739e27: call     0x1401b4950                                   ; FUN_1401b4950 (171B)
  000140739e2c: jmp      0x140739e8e                                 
  000140739e2e: lea      rcx, [rbp + 0x20150]                        
  000140739e35: call     0x1401b4a00                                   ; FUN_1401b4a00 (166B)
  000140739e3a: jmp      0x140739e8e                                 
  000140739e3c: lea      rcx, [rbp + 0x20150]                        
  000140739e43: call     0x1401b4ab0                                   ; FUN_1401b4ab0 (166B)
  000140739e48: jmp      0x140739e8e                                 
  000140739e4a: lea      rcx, [rbp + 0x20150]                        
  000140739e51: call     0x1401b4b60                                   ; FUN_1401b4b60 (169B)
  000140739e56: jmp      0x140739e8e                                 
  000140739e58: lea      rcx, [rbp + 0x20150]                        
  000140739e5f: call     0x1401b4c10                                   ; FUN_1401b4c10 (166B)
  000140739e64: jmp      0x140739e8e                                 
  000140739e66: lea      rcx, [rbp + 0x20150]                        
  000140739e6d: call     0x1401b4cc0                                   ; FUN_1401b4cc0 (170B)
  000140739e72: jmp      0x140739e8e                                 
  000140739e74: lea      rcx, [rbp + 0x20150]                        
  000140739e7b: call     0x1401b4d70                                   ; FUN_1401b4d70 (175B)
  000140739e80: jmp      0x140739e8e                                 
  000140739e82: lea      rcx, [rbp + 0x20150]                        
  000140739e89: call     0x1401b4e20                                   ; FUN_1401b4e20 (168B)
  000140739e8e: mov      rcx, qword ptr [rbp + 0x20150]              
  000140739e95: mov      qword ptr [rdi], rcx                        
  000140739e98: imul     ebx, ebx, 0x268                             
  000140739e9e: movabs   rax, 0x7ffffffffffffff                      
  000140739ea8: mov      esi, 8                                      
  000140739ead: add      rbx, rcx                                    
  000140739eb0: jne      0x140739a58                                 
  000140739eb6: test     r14d, r14d                                  
  000140739eb9: je       0x14073a4a0                                 
  000140739ebf: lea      rbx, [rbp + 0x108]                          
  000140739ec6: mov      r15d, r14d                                  
  000140739ec9: mov      edi, r14d                                   
  000140739ecc: nop      dword ptr [rax]                             
  000140739ed0: mov      rcx, qword ptr [rbx]                        
  000140739ed3: test     byte ptr [rcx + 0x33], 0x10                 
  000140739ed7: je       0x140739ede                                 
  000140739ed9: call     0x14073afc0                                   ; FUN_14073afc0 (337B)
  000140739ede: add      rbx, 8                                      
  000140739ee2: sub      rdi, 1                                      
  000140739ee6: jne      0x140739ed0                                 
  000140739ee8: lea      rbx, [rbp + 0x108]                          
  000140739eef: mov      rdi, r15                                    
  000140739ef2: mov      rcx, qword ptr [rbx]                        
  000140739ef5: test     byte ptr [rcx + 0x33], 0xc                  
  000140739ef9: je       0x140739f00                                 
  000140739efb: call     0x14073afc0                                   ; FUN_14073afc0 (337B)
  000140739f00: add      rbx, 8                                      
  000140739f04: sub      rdi, 1                                      
  000140739f08: jne      0x140739ef2                                 
  000140739f0a: lea      rbx, [rbp + 0x108]                          
  000140739f11: mov      rdi, r15                                    
  000140739f14: nop      dword ptr [rax]                             
  000140739f18: nop      dword ptr [rax + rax]                       
  000140739f20: mov      rcx, qword ptr [rbx]                        
  000140739f23: movzx    eax, byte ptr [rcx + 0x33]                  
  000140739f27: shr      al, 4                                       
  000140739f2a: not      al                                          
  000140739f2c: test     al, 1                                       
  000140739f2e: jne      0x140739f49                                 
  000140739f30: cmp      byte ptr [rcx + 0x93], 5                    
  000140739f37: jae      0x140739f49                                 
  000140739f39: mov      eax, dword ptr [rcx + 0x80]                 
  000140739f3f: or       eax, dword ptr [rcx + 0x7c]                 
  000140739f42: jne      0x140739f49                                 
  000140739f44: call     0x14073afc0                                   ; FUN_14073afc0 (337B)
  000140739f49: add      rbx, 8                                      
  000140739f4d: sub      rdi, 1                                      
  000140739f51: jne      0x140739f20                                 
  000140739f53: lea      rbx, [rbp + 0x108]                          
  000140739f5a: mov      rdi, r15                                    
  000140739f5d: nop      dword ptr [rax]                             
  000140739f60: mov      rcx, qword ptr [rbx]                        
  000140739f63: movzx    eax, byte ptr [rcx + 0x33]                  
  000140739f67: shr      al, 4                                       
  000140739f6a: not      al                                          
  000140739f6c: test     al, 1                                       
  000140739f6e: jne      0x140739f89                                 
  000140739f70: cmp      byte ptr [rcx + 0x93], 5                    
  000140739f77: jae      0x140739f89                                 
  000140739f79: mov      eax, dword ptr [rcx + 0x80]                 
  000140739f7f: or       eax, dword ptr [rcx + 0x7c]                 
  000140739f82: jne      0x140739f89                                 
  000140739f84: call     0x14073afc0                                   ; FUN_14073afc0 (337B)
  000140739f89: add      rbx, 8                                      
  000140739f8d: sub      rdi, 1                                      
  000140739f91: jne      0x140739f60                                 
  000140739f93: lea      r14, [rbp + 0x108]                          
  000140739f9a: nop      word ptr [rax + rax]                        
  000140739fa0: mov      rbx, qword ptr [r14]                        
  000140739fa3: movzx    eax, byte ptr [rbx + 0x33]                  
  000140739fa7: and      al, 0xef                                    
  000140739fa9: mov      byte ptr [rbx + 0x33], al                   
  000140739fac: movzx    ecx, al                                     
  000140739faf: cmp      qword ptr [rbx + 0x168], r12                
  000140739fb6: jne      0x14073a48c                                 
  000140739fbc: cmp      qword ptr [rbx + 0x150], r12                
  000140739fc3: jne      0x14073a48c                                 
  000140739fc9: cmp      byte ptr [rbx + 0x93], 1                    
  000140739fd0: ja       0x14073a3fd                                 
  000140739fd6: mov      rcx, rbx                                    
  000140739fd9: call     0x140724940                                 
  000140739fde: test     al, al                                      
  000140739fe0: jne      0x140739fec                                 
  000140739fe2: cmp      qword ptr [rbx + 0x20], r12                 
  000140739fe6: jne      0x14073a3fd                                 
  000140739fec: test     byte ptr [rbx + 0x37], 0x40                 
  000140739ff0: je       0x14073a039                                 
  000140739ff2: mov      dword ptr [rbx + 0xf4], r12d                
  000140739ff9: mov      ecx, r12d                                   
  000140739ffc: mov      eax, dword ptr [rbx + 0x80]                 
  00014073a002: or       eax, dword ptr [rbx + 0x7c]                 
  00014073a005: jne      0x14073a3f6                                 
  00014073a00b: lea      eax, [rcx + 0x1000]                         
  00014073a011: mov      r8d, 8                                      
  00014073a017: lea      rcx, [rbx + 0xc0]                           
  00014073a01e: mov      dword ptr [rbx + 0xf4], eax                 
  00014073a024: lea      rdx, [rbx + 0x110]                          
  00014073a02b: call     0x14012fb50                                 
  00014073a030: or       byte ptr [rbx + 0x33], 0x10                 
  00014073a034: jmp      0x14073a3fd                                 
  00014073a039: mov      ecx, dword ptr [rbx + 0xf4]                 
  00014073a03f: cmp      ecx, 0x8000                                 
  00014073a045: jl       0x140739ffc                                 
  00014073a047: mov      eax, dword ptr [rip + 0x3855453]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073a04d: lea      rdx, [rbx + 0x110]                          
  00014073a054: mov      qword ptr [rbp + 0x20168], r12              
  00014073a05b: cmp      eax, 0xf                                    
  00014073a05e: ja       0x14073a161                                 
  00014073a064: mov      ecx, dword ptr [r13 + rax*4 + 0x73ad90]     
  00014073a06c: add      rcx, r13                                    
  00014073a06f: jmp      rcx                                         
  00014073a071: lea      rcx, [rbp + 0x20168]                        
  00014073a078: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073a161: mov      eax, dword ptr [rip + 0x3855339]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073a167: lea      rdx, [rbx + 0xc0]                           
  00014073a16e: mov      qword ptr [rbp + 0x20160], r12              
  00014073a175: cmp      eax, 0xf                                    
  00014073a178: ja       0x14073a27b                                 
  00014073a17e: mov      ecx, dword ptr [r13 + rax*4 + 0x73add0]     
  00014073a186: add      rcx, r13                                    
  00014073a189: jmp      rcx                                         
  00014073a18b: lea      rcx, [rbp + 0x20160]                        
  00014073a192: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073a27b: mov      eax, dword ptr [rbp + 0x20164]              
  00014073a281: mov      r10d, eax                                   
  00014073a284: mov      r8d, dword ptr [rbp + 0x20168]              
  00014073a28b: mov      r9d, r8d                                    
  00014073a28e: mov      edx, dword ptr [rbp + 0x2016c]              
  00014073a294: xor      r10d, edx                                   
  00014073a297: mov      ecx, dword ptr [rbp + 0x20160]              
  00014073a29d: xor      r9d, ecx                                    
  00014073a2a0: or       r10d, r9d                                   
  00014073a2a3: je       0x14073a3fd                                 
  00014073a2a9: sub      eax, edx                                    
  00014073a2ab: sub      ecx, r8d                                    
  00014073a2ae: movsxd   rdi, ecx                                    
  00014073a2b1: mov      rcx, rbx                                    
  00014073a2b4: movsxd   rdx, eax                                    
  00014073a2b7: imul     rdx, rdx                                    
  00014073a2bb: imul     rdi, rdi                                    
  00014073a2bf: add      rdi, rdx                                    
  00014073a2c2: lea      rdx, [rbp + 0x20158]                        
  00014073a2c9: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073a2ce: mov      eax, dword ptr [rax]                        
  00014073a2d0: add      eax, eax                                    
  00014073a2d2: movsxd   rcx, eax                                    
  00014073a2d5: imul     rcx, rcx                                    
  00014073a2d9: cmp      rdi, rcx                                    
  00014073a2dc: jbe      0x14073a3fd                                 
  00014073a2e2: add      dword ptr [rbx + 0xf4], 0x1000              
  00014073a2ec: cmp      dword ptr [rbx + 0xf4], 0x20000             
  00014073a2f6: jg       0x14073a30f                                 
  00014073a2f8: lea      eax, [rax*4]                                
  00014073a2ff: movsxd   rcx, eax                                    
  00014073a302: imul     rcx, rcx                                    
  00014073a306: cmp      rdi, rcx                                    
  00014073a309: jbe      0x14073a3fd                                 
  00014073a30f: mov      rdx, qword ptr [rbx + 0x68]                 
  00014073a313: and      rdx, 0xfffffffffffffffc                     
  00014073a317: jne      0x14073a31e                                 
  00014073a319: mov      rdi, r12                                    
  00014073a31c: jmp      0x14073a365                                 
  00014073a31e: movzx    r8d, byte ptr [rdx + 0x32]                  
  00014073a323: cmp      r8b, byte ptr [rdx + 0x33]                  
  00014073a327: jb       0x14073a32e                                 
  00014073a329: mov      rdi, r12                                    
  00014073a32c: jmp      0x14073a365                                 
  00014073a32e: mov      eax, dword ptr [rdx + 0x20]                 
  00014073a331: bt       eax, r8d                                    
  00014073a335: jb       0x14073a33c                                 
  00014073a337: mov      rdi, r12                                    
  00014073a33a: jmp      0x14073a365                                 
  00014073a33c: mov      eax, dword ptr [rdx + r8*8 + 0x38]          
  00014073a341: lea      rcx, [rdx + r8*8]                           
  00014073a345: not      eax                                         
  00014073a347: add      eax, dword ptr [rip + 0x3772fb7]              ; 0x143ead304 DAT_143ead304 (.bss)
  00014073a34d: mov      dword ptr [rbp + 0x10], eax                 
  00014073a350: mov      eax, dword ptr [rcx + 0x3c]                 
  00014073a353: sub      eax, dword ptr [rip + 0x37714c7]              ; 0x143eab820 DAT_143eab820 (.bss)
  00014073a359: sub      eax, 0x316af845                             
  00014073a35e: mov      dword ptr [rbp + 0x14], eax                 
  00014073a361: mov      rdi, qword ptr [rbp + 0x10]                 
  00014073a365: test     rdi, rdi                                    
  00014073a368: je       0x14073a3fd                                 
  00014073a36e: lea      rcx, [rbp + 0x90]                           
  00014073a375: call     0x14238eb80                                   ; FUN_14238eb80 (153B)
  00014073a37a: movzx    r8d, byte ptr [rbx + 0x44]                  
  00014073a37f: lea      r9, [rbp + 0x20160]                         
  00014073a386: lea      rdx, [rbp + 0x90]                           
  00014073a38d: mov      dword ptr [rsp + 0x20], 1                   
  00014073a395: mov      rcx, rdi                                    
  00014073a398: call     0x140763800                                   ; FUN_140763800 (102B)
  00014073a39d: or       dword ptr [rbp + 0xc8], 4                   
  00014073a3a4: lea      r8, [rbp + 0x90]                            
  00014073a3ab: lea      rdx, [rbp + 0x38]                           
  00014073a3af: mov      rcx, rdi                                    
  00014073a3b2: call     0x140761070                                   ; FUN_140761070 (76B)
  00014073a3b7: cmp      dword ptr [rbp + 0x38], r12d                
  00014073a3bb: jne      0x14073a3e2                                 
  00014073a3bd: lea      r9, [rbp + 0x20150]                         
  00014073a3c4: mov      dword ptr [rbp + 0x20150], r12d             
  00014073a3cb: mov      r8d, r12d                                   
  00014073a3ce: mov      dword ptr [rsp + 0x20], r12d                
  00014073a3d3: lea      rdx, [rbp + 0x90]                           
  00014073a3da: mov      rcx, rdi                                    
  00014073a3dd: call     0x140762ce0                                   ; FUN_140762ce0 (518B)
  00014073a3e2: mov      rcx, qword ptr [rbp + 0xe8]                 
  00014073a3e9: test     rcx, rcx                                    
  00014073a3ec: je       0x14073a3fd                                 
  00014073a3ee: mov      rax, qword ptr [rcx]                        
  00014073a3f1: call     qword ptr [rax + 0x18]                      
  00014073a3f4: jmp      0x14073a3fd                                 
  00014073a3f6: mov      dword ptr [rbx + 0xf4], r12d                
  00014073a3fd: movsxd   r8, dword ptr [rbx + 0x7c]                  
  00014073a401: movsxd   rdx, dword ptr [rbx + 0x80]                 
  00014073a408: mov      eax, r8d                                    
  00014073a40b: or       eax, edx                                    
  00014073a40d: jne      0x14073a429                                 
  00014073a40f: movzx    ecx, byte ptr [rbx + 0x33]                  
  00014073a413: movzx    eax, cl                                     
  00014073a416: shr      al, 2                                       
  00014073a419: not      al                                          
  00014073a41b: test     al, 1                                       
  00014073a41d: je       0x14073a429                                 
  00014073a41f: shr      cl, 3                                       
  00014073a422: not      cl                                          
  00014073a424: test     cl, 1                                       
  00014073a427: jne      0x14073a492                                 
  00014073a429: movsxd   rsi, dword ptr [rbx + 0x104]                
  00014073a430: mov      rax, rdx                                    
  00014073a433: imul     rax, rax                                    
  00014073a437: mov      rcx, r8                                     
  00014073a43a: imul     rcx, rcx                                    
  00014073a43e: add      rcx, rax                                    
  00014073a441: mov      rax, rsi                                    
  00014073a444: imul     rax, rsi                                    
  00014073a448: cmp      rax, rcx                                    
  00014073a44b: jae      0x14073a47a                                 
  00014073a44d: lea      rcx, [rbx + 0x7c]                           
  00014073a451: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  00014073a456: movsxd   rax, dword ptr [rbx + 0x7c]                 
  00014073a45a: imul     rax, rsi                                    
  00014073a45e: sar      rax, 0xc                                    
  00014073a462: mov      dword ptr [rbx + 0x7c], eax                 
  00014073a465: movsxd   rax, dword ptr [rbx + 0x80]                 
  00014073a46c: imul     rax, rsi                                    
  00014073a470: sar      rax, 0xc                                    
  00014073a474: mov      dword ptr [rbx + 0x80], eax                 
  00014073a47a: lea      rdx, [rbp + 8]                              
  00014073a47e: mov      qword ptr [rbp + 8], r12                    
  00014073a482: mov      rcx, rbx                                    
  00014073a485: call     0x14073c070                                   ; FUN_14073c070 (1704B)
  00014073a48a: jmp      0x14073a492                                 
  00014073a48c: or       cl, 0x10                                    
  00014073a48f: mov      byte ptr [rbx + 0x33], cl                   
  00014073a492: add      r14, 8                                      
  00014073a496: sub      r15, 1                                      
  00014073a49a: jne      0x140739fa0                                 
  00014073a4a0: lea      rbx, [rip + 0x3858999]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  00014073a4a7: call     0x14073ce20                                   ; FUN_14073ce20 (39B)
  00014073a4ac: mov      cl, 0x10                                    
  00014073a4ae: call     0x14055cf60                                 
  00014073a4b3: movups   xmm0, xmmword ptr [rax]                     
  00014073a4b6: movq     r15, xmm0                                   
  00014073a4bb: psrldq   xmm0, 8                                     
  00014073a4c0: movq     rax, xmm0                                   
  00014073a4c5: mov      r14, r15                                    
  00014073a4c8: mov      r13, rax                                    
  00014073a4cb: shr      r14, 0x20                                   
  00014073a4cf: shl      eax, 0xc                                    
  00014073a4d2: shr      r13, 0x20                                   
  00014073a4d6: shl      r13d, 0xc                                   
  00014073a4da: dec      r13d                                        
  00014073a4dd: shl      r14d, 0xc                                   
  00014073a4e1: lea      r12d, [rax - 1]                             
  00014073a4e5: shl      r15d, 0xc                                   
  00014073a4e9: call     0x14055cf30                                 
  00014073a4ee: movups   xmm0, xmmword ptr [rax]                     
  00014073a4f1: mov      dword ptr [rbp + 0x20], 1                   
  00014073a4f8: mov      dword ptr [rbp + 0x24], 0x40                
  00014073a4ff: movq     rax, xmm0                                   
  00014073a504: psrldq   xmm0, 8                                     
  00014073a509: mov      rsi, rax                                    
  00014073a50c: shl      eax, 0xc                                    
  00014073a50f: mov      qword ptr [rbp + 0x70], rax                 
  00014073a513: movq     rax, xmm0                                   
  00014073a518: mov      rcx, rax                                    
  00014073a51b: shr      rsi, 0x20                                   
  00014073a51f: shr      rcx, 0x20                                   
  00014073a523: shl      eax, 0xc                                    
  00014073a526: shl      ecx, 0xc                                    
  00014073a529: mov      qword ptr [rbp + 0x78], rcx                 
  00014073a52d: shl      esi, 0xc                                    
  00014073a530: lea      edx, [rax - 1]                              
  00014073a533: mov      qword ptr [rbp + 0x68], rsi                 
  00014073a537: lea      eax, [rcx - 1]                              
  00014073a53a: mov      dword ptr [rbp + 0x20150], edx              
  00014073a540: xor      ecx, ecx                                    
  00014073a542: mov      dword ptr [rbp + 0x20158], eax              
  00014073a548: lea      rax, [rbp + 0x30]                           
  00014073a54c: mov      dword ptr [rbp + 0x18], ecx                 
  00014073a54f: mov      qword ptr [rbp + 0x28], rax                 
  00014073a553: mov      ecx, 0xffff                                 
  00014073a558: movzx    eax, word ptr [rip + 0x34636e1]               ; 0x143b9dc40 DAT_143b9dc40 (.data, init=0xffffffffffffffff)
  00014073a55f: cmp      ax, cx                                      
  00014073a562: je       0x14073acf4                                 
  00014073a568: mov      edx, eax                                    
  00014073a56a: mov      rcx, rbx                                    
  00014073a56d: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  00014073a572: mov      rdi, rax                                    
  00014073a575: test     rax, rax                                    
  00014073a578: je       0x14073acf4                                 
  00014073a57e: nop                                                  
  00014073a580: mov      ecx, dword ptr [rdi + 0x18]                 
  00014073a583: inc      ecx                                         
  00014073a585: test     ecx, 0xfffffffe                             
  00014073a58b: jne      0x14073abbf                                 
  00014073a591: cmp      byte ptr [rdi + 0x45], 0                    
  00014073a595: jg       0x14073abbf                                 
  00014073a59b: movzx    ebx, byte ptr [rdi + 0x34]                  
  00014073a59f: test     bl, bl                                      
  00014073a5a1: js       0x14073abbf                                 
  00014073a5a7: test     byte ptr [rdi + 0x3a], 2                    
  00014073a5ab: jne      0x14073abbf                                 
  00014073a5b1: mov      rcx, rdi                                    
  00014073a5b4: call     0x140732330                                 
  00014073a5b9: test     al, al                                      
  00014073a5bb: je       0x14073a5c9                                 
  00014073a5bd: xor      ecx, ecx                                    
  00014073a5bf: mov      qword ptr [rbp + 0x58], rcx                 
  00014073a5c3: mov      eax, ecx                                    
  00014073a5c5: mov      qword ptr [rdi + 0x7c], rcx                 
  00014073a5c9: mov      eax, dword ptr [rdi + 0x80]                 
  00014073a5cf: or       eax, dword ptr [rdi + 0x7c]                 
  00014073a5d2: je       0x14073a9c0                                 
  00014073a5d8: test     bl, 1                                       
  00014073a5db: jne      0x14073a9c0                                 
  00014073a5e1: mov      eax, dword ptr [rip + 0x3854eb9]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073a5e7: lea      rbx, [rdi + 0x110]                          
  00014073a5ee: mov      qword ptr [rbp], 0                          
  00014073a5f6: cmp      eax, 0xf                                    
  00014073a5f9: ja       0x14073a702                                 
  00014073a5ff: lea      rdx, [rip - 0x73a606]                         ; 0x140000000 
  00014073a606: mov      ecx, dword ptr [rdx + rax*4 + 0x73ae10]     
  00014073a60d: add      rcx, rdx                                    
  00014073a610: jmp      rcx                                         
  00014073a612: mov      rdx, rbx                                    
  00014073a615: lea      rcx, [rbp]                                  
  00014073a619: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073a623: mov      rdx, rbx                                    
  00014073a626: lea      rcx, [rbp]                                  
  00014073a62a: ... [16-way coord transform switch -> 0x1401adf20] ...
  00014073a634: mov      rdx, rbx                                    
  00014073a637: lea      rcx, [rbp]                                  
  00014073a63b: ... [16-way coord transform switch -> 0x1401adfd0] ...
  00014073a645: mov      rdx, rbx                                    
  00014073a648: lea      rcx, [rbp]                                  
  00014073a64c: ... [16-way coord transform switch -> 0x1401ae090] ...
  00014073a656: mov      rdx, rbx                                    
  00014073a659: lea      rcx, [rbp]                                  
  00014073a65d: ... [16-way coord transform switch -> 0x1401ae140] ...
  00014073a667: mov      rdx, rbx                                    
  00014073a66a: lea      rcx, [rbp]                                  
  00014073a66e: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  00014073a678: mov      rdx, rbx                                    
  00014073a67b: lea      rcx, [rbp]                                  
  00014073a67f: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  00014073a686: mov      rdx, rbx                                    
  00014073a689: lea      rcx, [rbp]                                  
  00014073a68d: ... [16-way coord transform switch -> 0x1401ae360] ...
  00014073a694: mov      rdx, rbx                                    
  00014073a697: lea      rcx, [rbp]                                  
  00014073a69b: ... [16-way coord transform switch -> 0x1401ae420] ...
  00014073a6a2: mov      rdx, rbx                                    
  00014073a6a5: lea      rcx, [rbp]                                  
  00014073a6a9: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  00014073a6b0: mov      rdx, rbx                                    
  00014073a6b3: lea      rcx, [rbp]                                  
  00014073a6b7: ... [16-way coord transform switch -> 0x1401ae590] ...
  00014073a6be: mov      rdx, rbx                                    
  00014073a6c1: lea      rcx, [rbp]                                  
  00014073a6c5: ... [16-way coord transform switch -> 0x1401ae630] ...
  00014073a6cc: mov      rdx, rbx                                    
  00014073a6cf: lea      rcx, [rbp]                                  
  00014073a6d3: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  00014073a6da: mov      rdx, rbx                                    
  00014073a6dd: lea      rcx, [rbp]                                  
  00014073a6e1: ... [16-way coord transform switch -> 0x1401ae780] ...
  00014073a6e8: mov      rdx, rbx                                    
  00014073a6eb: lea      rcx, [rbp]                                  
  00014073a6ef: ... [16-way coord transform switch -> 0x1401ae830] ...
  00014073a6f6: mov      rdx, rbx                                    
  00014073a6f9: lea      rcx, [rbp]                                  
  00014073a6fd: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  00014073a702: mov      r9d, dword ptr [rbp]                        
  00014073a706: mov      r8d, dword ptr [rbp + 4]                    
  00014073a70a: cmp      r9d, r15d                                   
  00014073a70d: jl       0x14073a782                                 
  00014073a70f: cmp      r9d, r12d                                   
  00014073a712: jg       0x14073a782                                 
  00014073a714: cmp      r8d, r14d                                   
  00014073a717: jl       0x14073a782                                 
  00014073a719: cmp      r8d, r13d                                   
  00014073a71c: jg       0x14073a782                                 
  00014073a71e: mov      edx, r9d                                    
  00014073a721: mov      ecx, r12d                                   
  00014073a724: sub      edx, r15d                                   
  00014073a727: sub      ecx, r15d                                   
  00014073a72a: add      edx, dword ptr [rdi + 0x7c]                 
  00014073a72d: movsxd   rax, edx                                    
  00014073a730: shr      rax, 0x20                                   
  00014073a734: and      eax, edx                                    
  00014073a736: sub      edx, eax                                    
  00014073a738: sub      edx, ecx                                    
  00014073a73a: mov      ecx, r13d                                   
  00014073a73d: movsxd   rax, edx                                    
  00014073a740: sub      ecx, r14d                                   
  00014073a743: shr      rax, 0x20                                   
  00014073a747: and      eax, edx                                    
  00014073a749: mov      edx, dword ptr [rdi + 0x80]                 
  00014073a74f: add      eax, r12d                                   
  00014073a752: sub      edx, r14d                                   
  00014073a755: mov      dword ptr [rbp], eax                        
  00014073a758: add      edx, r8d                                    
  00014073a75b: sub      eax, r9d                                    
  00014073a75e: mov      dword ptr [rdi + 0x7c], eax                 
  00014073a761: movsxd   rax, edx                                    
  00014073a764: shr      rax, 0x20                                   
  00014073a768: and      eax, edx                                    
  00014073a76a: sub      edx, eax                                    
  00014073a76c: sub      edx, ecx                                    
  00014073a76e: movsxd   rax, edx                                    
  00014073a771: shr      rax, 0x20                                   
  00014073a775: and      eax, edx                                    
  00014073a777: add      eax, r13d                                   
  00014073a77a: mov      dword ptr [rbp + 4], eax                    
  00014073a77d: sub      eax, r8d                                    
  00014073a780: jmp      0x14073a7f4                                 
  00014073a782: mov      rax, qword ptr [rbp + 0x70]                 
  00014073a786: mov      edx, r9d                                    
  00014073a789: mov      ecx, dword ptr [rbp + 0x20150]              
  00014073a78f: sub      edx, eax                                    
  00014073a791: add      edx, dword ptr [rdi + 0x7c]                 
  00014073a794: sub      ecx, eax                                    
  00014073a796: movsxd   rax, edx                                    
  00014073a799: shr      rax, 0x20                                   
  00014073a79d: and      eax, edx                                    
  00014073a79f: sub      edx, eax                                    
  00014073a7a1: sub      edx, ecx                                    
  00014073a7a3: mov      ecx, dword ptr [rbp + 0x20158]              
  00014073a7a9: movsxd   rax, edx                                    
  00014073a7ac: sub      ecx, esi                                    
  00014073a7ae: shr      rax, 0x20                                   
  00014073a7b2: and      eax, edx                                    
  00014073a7b4: mov      edx, dword ptr [rdi + 0x80]                 
  00014073a7ba: add      eax, dword ptr [rbp + 0x20150]              
  00014073a7c0: sub      edx, esi                                    
  00014073a7c2: mov      dword ptr [rbp], eax                        
  00014073a7c5: add      edx, r8d                                    
  00014073a7c8: sub      eax, r9d                                    
  00014073a7cb: mov      dword ptr [rdi + 0x7c], eax                 
  00014073a7ce: movsxd   rax, edx                                    
  00014073a7d1: shr      rax, 0x20                                   
  00014073a7d5: and      eax, edx                                    
  00014073a7d7: sub      edx, eax                                    
  00014073a7d9: sub      edx, ecx                                    
  00014073a7db: mov      rcx, qword ptr [rbp + 0x78]                 
  00014073a7df: dec      ecx                                         
  00014073a7e1: movsxd   rax, edx                                    
  00014073a7e4: shr      rax, 0x20                                   
  00014073a7e8: and      eax, edx                                    
  00014073a7ea: add      ecx, eax                                    
  00014073a7ec: mov      dword ptr [rbp + 4], ecx                    
  00014073a7ef: sub      ecx, r8d                                    
  00014073a7f2: mov      eax, ecx                                    
  00014073a7f4: mov      dword ptr [rdi + 0x80], eax                 
  00014073a7fa: lea      rsi, [rip - 0x73a801]                         ; 0x140000000 
  00014073a801: mov      eax, dword ptr [rip + 0x3854c99]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073a807: cmp      eax, 0xf                                    
  00014073a80a: ja       0x14073a90c                                 
  00014073a810: mov      edx, dword ptr [rsi + rax*4 + 0x73ae50]     
  00014073a817: add      rdx, rsi                                    
  00014073a81a: jmp      rdx                                         
  00014073a81c: lea      rdx, [rbp]                                  
  00014073a820: mov      rcx, rbx                                    
  00014073a823: ... [16-way coord transform switch -> 0x1401b0dd0] ...
  00014073a82d: lea      rdx, [rbp]                                  
  00014073a831: mov      rcx, rbx                                    
  00014073a834: ... [16-way coord transform switch -> 0x1401b0e40] ...
  00014073a83e: lea      rdx, [rbp]                                  
  00014073a842: mov      rcx, rbx                                    
  00014073a845: ... [16-way coord transform switch -> 0x1401b0eb0] ...
  00014073a84f: lea      rdx, [rbp]                                  
  00014073a853: mov      rcx, rbx                                    
  00014073a856: ... [16-way coord transform switch -> 0x1401b0f30] ...
  00014073a860: lea      rdx, [rbp]                                  
  00014073a864: mov      rcx, rbx                                    
  00014073a867: ... [16-way coord transform switch -> 0x1401b0fa0] ...
  00014073a871: lea      rdx, [rbp]                                  
  00014073a875: mov      rcx, rbx                                    
  00014073a878: ... [16-way coord transform switch -> 0x1401b1010] ...
  00014073a882: lea      rdx, [rbp]                                  
  00014073a886: mov      rcx, rbx                                    
  00014073a889: ... [16-way coord transform switch -> 0x1401b1090] ...
  00014073a890: lea      rdx, [rbp]                                  
  00014073a894: mov      rcx, rbx                                    
  00014073a897: ... [16-way coord transform switch -> 0x1401b1100] ...
  00014073a89e: lea      rdx, [rbp]                                  
  00014073a8a2: mov      rcx, rbx                                    
  00014073a8a5: ... [16-way coord transform switch -> 0x1401b1170] ...
  00014073a8ac: lea      rdx, [rbp]                                  
  00014073a8b0: mov      rcx, rbx                                    
  00014073a8b3: ... [16-way coord transform switch -> 0x1401b11e0] ...
  00014073a8ba: lea      rdx, [rbp]                                  
  00014073a8be: mov      rcx, rbx                                    
  00014073a8c1: ... [16-way coord transform switch -> 0x1401b1250] ...
  00014073a8c8: lea      rdx, [rbp]                                  
  00014073a8cc: mov      rcx, rbx                                    
  00014073a8cf: ... [16-way coord transform switch -> 0x1401b12b0] ...
  00014073a8d6: lea      rdx, [rbp]                                  
  00014073a8da: mov      rcx, rbx                                    
  00014073a8dd: ... [16-way coord transform switch -> 0x1401b1320] ...
  00014073a8e4: lea      rdx, [rbp]                                  
  00014073a8e8: mov      rcx, rbx                                    
  00014073a8eb: ... [16-way coord transform switch -> 0x1401b1380] ...
  00014073a8f2: lea      rdx, [rbp]                                  
  00014073a8f6: mov      rcx, rbx                                    
  00014073a8f9: ... [16-way coord transform switch -> 0x1401b13f0] ...
  00014073a900: lea      rdx, [rbp]                                  
  00014073a904: mov      rcx, rbx                                    
  00014073a907: ... [16-way coord transform switch -> 0x1401b1460] ...
  00014073a90c: xor      r9d, r9d                                    
  00014073a90f: lea      r8, [rbp]                                   
  00014073a913: lea      rdx, [rbp + 0x20168]                        
  00014073a91a: mov      rcx, rdi                                    
  00014073a91d: call     0x1405814b0                                   ; FUN_1405814b0 (82B)
  00014073a922: mov      ecx, dword ptr [rax]                        
  00014073a924: mov      dword ptr [rdi + 0x70], ecx                 
  00014073a927: mov      edx, dword ptr [rip + 0x3b6db13]              ; 0x1442a8440 DAT_1442a8440 (.bss)
  00014073a92d: mov      eax, edx                                    
  00014073a92f: mov      r8d, dword ptr [rip + 0x3b6db0e]              ; 0x1442a8444 DAT_1442a8444 (.bss)
  00014073a936: mov      ecx, edx                                    
  00014073a938: shr      eax, 0xc                                    
  00014073a93b: sub      ecx, eax                                    
  00014073a93d: not      ecx                                         
  00014073a93f: mov      eax, ecx                                    
  00014073a941: and      eax, 0xfff                                  
  00014073a946: sub      r8d, dword ptr [rsi + rax*4 + 0x3eab1f0]    
  00014073a94e: not      r8d                                         
  00014073a951: mov      eax, r8d                                    
  00014073a954: shr      eax, 0xc                                    
  00014073a957: lea      ecx, [r8 - 0x6499df0]                       
  00014073a95e: xor      eax, ecx                                    
  00014073a960: and      eax, 0xfff                                  
  00014073a965: sub      edx, dword ptr [rsi + rax*4 + 0x3eab1f0]    
  00014073a96c: mov      eax, r8d                                    
  00014073a96f: not      edx                                         
  00014073a971: xor      eax, edx                                    
  00014073a973: and      eax, 0x55555555                             
  00014073a978: xor      eax, edx                                    
  00014073a97a: mov      dword ptr [rbp + 0x60], eax                 
  00014073a97d: mov      eax, r8d                                    
  00014073a980: xor      eax, edx                                    
  00014073a982: lea      rdx, [rbp + 0x20160]                        
  00014073a989: and      eax, 0x55555555                             
  00014073a98e: xor      eax, r8d                                    
  00014073a991: mov      dword ptr [rbp + 0x64], eax                 
  00014073a994: mov      eax, dword ptr [rdi]                        
  00014073a996: mov      rcx, qword ptr [rbp + 0x60]                 
  00014073a99a: mov      dword ptr [rbp + 0x20160], eax              
  00014073a9a0: call     0x140647860                                   ; FUN_140647860 (24B)
  00014073a9a5: or       byte ptr [rdi + 0x33], 0x10                 
  00014073a9a9: or       byte ptr [rdi + 0x31], 0x80                 
  00014073a9ad: cmp      byte ptr [rdi + 0x93], 3                    
  00014073a9b4: jae      0x14073a9c7                                 
  00014073a9b6: mov      rcx, rdi                                    
  00014073a9b9: call     0x14073d770                                   ; FUN_14073d770 (56B)
  00014073a9be: jmp      0x14073a9c7                                 
  00014073a9c0: lea      rsi, [rip - 0x73a9c7]                         ; 0x140000000 
  00014073a9c7: movzx    ecx, byte ptr [rdi + 0x37]                  
  00014073a9cb: movzx    eax, cl                                     
  00014073a9ce: movzx    edx, cl                                     
  00014073a9d1: and      al, 0x7f                                    
  00014073a9d3: or       cl, 0x80                                    
  00014073a9d6: and      dl, 0x40                                    
  00014073a9d9: movzx    r8d, cl                                     
  00014073a9dd: movzx    eax, al                                     
  00014073a9e0: cmove    r8d, eax                                    
  00014073a9e4: mov      byte ptr [rdi + 0x37], r8b                  
  00014073a9e8: test     dl, 0x40                                    
  00014073a9eb: je       0x14073a9f5                                 
  00014073a9ed: and      r8b, 0xbf                                   
  00014073a9f1: mov      byte ptr [rdi + 0x37], r8b                  
  00014073a9f5: test     byte ptr [rdi + 0x3b], 2                    
  00014073a9f9: je       0x14073aafc                                 
  00014073a9ff: mov      eax, dword ptr [rip + 0x3854a9b]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073aa05: lea      rdx, [rdi + 0x110]                          
  00014073aa0c: xor      ecx, ecx                                    
  00014073aa0e: mov      qword ptr [rbp + 8], rcx                    
  00014073aa12: cmp      eax, 0xf                                    
  00014073aa15: ja       0x14073aae1                                 
  00014073aa1b: mov      ecx, dword ptr [rsi + rax*4 + 0x73ae90]     
  00014073aa22: add      rcx, rsi                                    
  00014073aa25: jmp      rcx                                         
  00014073aa27: lea      rcx, [rbp + 8]                              
  00014073aa2b: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073aae1: lea      rdx, [rbp + 8]                              
  00014073aae5: mov      rcx, rdi                                    
  00014073aae8: call     0x140741a70                                   ; FUN_140741a70 (23B)
  00014073aaed: mov      eax, dword ptr [rdi + 0x80]                 
  00014073aaf3: or       eax, dword ptr [rdi + 0x7c]                 
  00014073aaf6: jne      0x14073aafc                                 
  00014073aaf8: and      byte ptr [rdi + 0x3b], 0xfd                 
  00014073aafc: movzx    esi, byte ptr [rdi + 0x35]                  
  00014073ab00: mov      rcx, rdi                                    
  00014073ab03: shr      sil, 2                                      
  00014073ab07: not      sil                                         
  00014073ab0a: and      sil, 1                                      
  00014073ab0e: call     0x140579a80                                   ; FUN_140579a80 (91B)
  00014073ab13: test     al, al                                      
  00014073ab15: je       0x14073ab9c                                 
  00014073ab1b: mov      rcx, rdi                                    
  00014073ab1e: call     0x140733ed0                                   ; FUN_140733ed0 (208B)
  00014073ab23: cmp      eax, 1                                      
  00014073ab26: je       0x14073ab35                                 
  00014073ab28: mov      rcx, rdi                                    
  00014073ab2b: call     0x140733ed0                                   ; FUN_140733ed0 (208B)
  00014073ab30: cmp      eax, 2                                      
  00014073ab33: jne      0x14073ab9c                                 
  00014073ab35: and      byte ptr [rdi + 0x35], 0xfb                 
  00014073ab39: lea      rax, [rdi + 0x10]                           
  00014073ab3d: test     byte ptr [rdi + 0x32], 0x20                 
  00014073ab41: jne      0x14073ab47                                 
  00014073ab43: lea      rax, [rdi + 8]                              
  00014073ab47: mov      rax, qword ptr [rax]                        
  00014073ab4a: mov      dl, 1                                       
  00014073ab4c: shl      rax, 5                                      
  00014073ab50: test     byte ptr [rax + 0xe8], 8                    
  00014073ab57: je       0x14073aba2                                 
  00014073ab59: test     byte ptr [rdi + 0x118], 8                   
  00014073ab60: jne      0x14073aba2                                 
  00014073ab62: mov      eax, dword ptr [rbp + 0x18]                 
  00014073ab65: mov      ebx, dword ptr [rdi]                        
  00014073ab67: cmp      eax, dword ptr [rbp + 0x20]                 
  00014073ab6a: jae      0x14073ab7d                                 
  00014073ab6c: inc      eax                                         
  00014073ab6e: mov      dword ptr [rbp + 0x18], eax                 
  00014073ab71: mov      ecx, eax                                    
  00014073ab73: mov      rax, qword ptr [rbp + 0x28]                 
  00014073ab77: mov      dword ptr [rax + rcx*4 - 4], ebx            
  00014073ab7b: jmp      0x14073aba2                                 
  00014073ab7d: mov      edx, 1                                      
  00014073ab82: lea      rcx, [rbp + 0x18]                           
  00014073ab86: call     0x1405bfd10                                   ; FUN_1405bfd10 (40B)
  00014073ab8b: mov      eax, dword ptr [rbp + 0x18]                 
  00014073ab8e: mov      dl, 1                                       
  00014073ab90: mov      ecx, eax                                    
  00014073ab92: mov      rax, qword ptr [rbp + 0x28]                 
  00014073ab96: mov      dword ptr [rax + rcx*4 - 4], ebx            
  00014073ab9a: jmp      0x14073aba2                                 
  00014073ab9c: or       byte ptr [rdi + 0x35], 4                    
  00014073aba0: xor      dl, dl                                      
  00014073aba2: cmp      dl, sil                                     
  00014073aba5: je       0x14073abbb                                 
  00014073aba7: mov      eax, dword ptr [rdi]                        
  00014073aba9: lea      rcx, [rbp + 0x20160]                        
  00014073abb0: mov      dword ptr [rbp + 0x20160], eax              
  00014073abb6: call     0x1407755a0                                   ; FUN_1407755a0 (75B)
  00014073abbb: mov      rsi, qword ptr [rbp + 0x68]                 
  00014073abbf: movzx    eax, word ptr [rdi + 4]                     
  00014073abc3: mov      ecx, 0xffff                                 
  00014073abc8: cmp      ax, cx                                      
  00014073abcb: je       0x14073acf4                                 
  00014073abd1: mov      rcx, qword ptr [rbp + 0x80]                 
  00014073abd8: mov      ebx, eax                                    
  00014073abda: shr      rax, 4                                      
  00014073abde: and      ebx, 0xf                                    
  00014073abe1: lea      rdi, [rcx + rax*8]                          
  00014073abe5: mov      rcx, qword ptr [rcx + rax*8]                
  00014073abe9: test     rcx, rcx                                    
  00014073abec: jne      0x14073ace5                                 
  00014073abf2: lea      rcx, [rip + 0x3858247]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  00014073abf9: lea      rcx, [rcx + 0x78]                           
  00014073abfd: lea      rdx, [rcx + rax*8]                          
  00014073ac01: mov      eax, dword ptr [rip + 0x3854899]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073ac07: cmp      eax, 0xf                                    
  00014073ac0a: ja       0x14073acde                                 
  00014073ac10: lea      r8, [rip - 0x73ac17]                          ; 0x140000000 
  00014073ac17: mov      ecx, dword ptr [r8 + rax*4 + 0x73aed0]      
  00014073ac1f: add      rcx, r8                                     
  00014073ac22: jmp      rcx                                         
  00014073ac24: lea      rcx, [rbp + 0x10]                           
  00014073ac28: call     0x1401b43d0                                   ; FUN_1401b43d0 (161B)
  00014073ac2d: jmp      0x14073acde                                 
  00014073ac32: lea      rcx, [rbp + 0x10]                           
  00014073ac36: call     0x1401b4480                                   ; FUN_1401b4480 (166B)
  00014073ac3b: jmp      0x14073acde                                 
  00014073ac40: lea      rcx, [rbp + 0x10]                           
  00014073ac44: call     0x1401b4530                                   ; FUN_1401b4530 (173B)
  00014073ac49: jmp      0x14073acde                                 
  00014073ac4e: lea      rcx, [rbp + 0x10]                           
  00014073ac52: call     0x1401b45e0                                   ; FUN_1401b45e0 (175B)
  00014073ac57: jmp      0x14073acde                                 
  00014073ac5c: lea      rcx, [rbp + 0x10]                           
  00014073ac60: call     0x1401b4690                                   ; FUN_1401b4690 (165B)
  00014073ac65: jmp      0x14073acde                                 
  00014073ac67: lea      rcx, [rbp + 0x10]                           
  00014073ac6b: call     0x1401b4740                                   ; FUN_1401b4740 (169B)
  00014073ac70: jmp      0x14073acde                                 
  00014073ac72: lea      rcx, [rbp + 0x10]                           
  00014073ac76: call     0x1401b47f0                                   ; FUN_1401b47f0 (161B)
  00014073ac7b: jmp      0x14073acde                                 
  00014073ac7d: lea      rcx, [rbp + 0x10]                           
  00014073ac81: call     0x1401b48a0                                   ; FUN_1401b48a0 (161B)
  00014073ac86: jmp      0x14073acde                                 
  00014073ac88: lea      rcx, [rbp + 0x10]                           
  00014073ac8c: call     0x1401b4950                                   ; FUN_1401b4950 (171B)
  00014073ac91: jmp      0x14073acde                                 
  00014073ac93: lea      rcx, [rbp + 0x10]                           
  00014073ac97: call     0x1401b4a00                                   ; FUN_1401b4a00 (166B)
  00014073ac9c: jmp      0x14073acde                                 
  00014073ac9e: lea      rcx, [rbp + 0x10]                           
  00014073aca2: call     0x1401b4ab0                                   ; FUN_1401b4ab0 (166B)
  00014073aca7: jmp      0x14073acde                                 
  00014073aca9: lea      rcx, [rbp + 0x10]                           
  00014073acad: call     0x1401b4b60                                   ; FUN_1401b4b60 (169B)
  00014073acb2: jmp      0x14073acde                                 
  00014073acb4: lea      rcx, [rbp + 0x10]                           
  00014073acb8: call     0x1401b4c10                                   ; FUN_1401b4c10 (166B)
  00014073acbd: jmp      0x14073acde                                 
  00014073acbf: lea      rcx, [rbp + 0x10]                           
  00014073acc3: call     0x1401b4cc0                                   ; FUN_1401b4cc0 (170B)
  00014073acc8: jmp      0x14073acde                                 
  00014073acca: lea      rcx, [rbp + 0x10]                           
  00014073acce: call     0x1401b4d70                                   ; FUN_1401b4d70 (175B)
  00014073acd3: jmp      0x14073acde                                 
  00014073acd5: lea      rcx, [rbp + 0x10]                           
  00014073acd9: call     0x1401b4e20                                   ; FUN_1401b4e20 (168B)
  00014073acde: mov      rcx, qword ptr [rbp + 0x10]                 
  00014073ace2: mov      qword ptr [rdi], rcx                        
  00014073ace5: imul     edi, ebx, 0x268                             
  00014073aceb: add      rdi, rcx                                    
  00014073acee: jne      0x14073a580                                 
  00014073acf4: lea      rcx, [rbp + 0x18]                           
  00014073acf8: call     0x140986370                                 
  00014073acfd: mov      rcx, qword ptr [rbp + 0x28]                 
  00014073ad01: test     rcx, rcx                                    
  00014073ad04: je       0x14073ad3c                                 
  00014073ad06: lea      rax, [rbp + 0x30]                           
  00014073ad0a: cmp      rcx, rax                                    
  00014073ad0d: je       0x14073ad3c                                 
  00014073ad0f: test     dword ptr [rbp + 0x24], 0x80000000          
  00014073ad16: jne      0x14073ad35                                 
  00014073ad18: mov      r8d, dword ptr [rbp + 0x20]                 
  00014073ad1c: mov      rdx, rcx                                    
  00014073ad1f: lea      rcx, [rip + 0x3458fea]                        ; 0x143b93d10 DAT_143b93d10 (.data, init=0x0)
  00014073ad26: lea      r8d, [r8*4]                                 
  00014073ad2e: call     0x14010d460                                 
  00014073ad33: jmp      0x14073ad3c                                 
  00014073ad35: xor      edx, edx                                    
  00014073ad37: call     0x140133800                                   ; FUN_140133800 (39B)
  00014073ad3c: lea      rsp, [rbp + 0x20108]                        
  00014073ad43: pop      r15                                         
  00014073ad45: pop      r14                                         
  00014073ad47: pop      r13                                         
  00014073ad49: pop      r12                                         
  00014073ad4b: pop      rdi                                         
  00014073ad4c: pop      rsi                                         
  00014073ad4d: pop      rbx                                         
  00014073ad4e: pop      rbp                                         
  00014073ad4f: ret                                                  
  00014073ad50: sahf                                                 
  00014073ad51: popfq                                                
  00014073ad52: jae      0x14073ad54                                 
  00014073ad54: scasd    eax, dword ptr [rdi]                        
  00014073ad55: popfq                                                
  00014073ad56: jae      0x14073ad58                                 
  00014073ad58: rcr      byte ptr [rbp - 0x622eff8d], 0x73           
  00014073ad5f: add      dl, ah                                      
  00014073ad61: popfq                                                
  00014073ad62: jae      0x14073ad64                                 
  00014073ad64: popfq                                                
  00014073ad66: jae      0x14073ad68                                 
  00014073ad68: add      al, 0x9e                                    
  00014073ad6a: jae      0x14073ad6c                                 
  00014073ad6c: adc      bl, byte ptr [rsi - 0x61dfff8d]             
  00014073ad72: jae      0x14073ad74                                 
  00014073ad74: sahf                                                 
  00014073ad76: jae      0x14073ad78                                 
  00014073ad78: cmp      al, 0x9e                                    
  00014073ad7a: jae      0x14073ad7c                                 
  00014073ad7c: sahf                                                 
  00014073ad7e: jae      0x14073ad80                                 
  00014073ad80: pop      rax                                         
  00014073ad81: sahf                                                 
  00014073ad82: jae      0x14073ad84                                 
  00014073ad84: sahf                                                 
  00014073ad86: jae      0x14073ad88                                 
  00014073ad88: je       0x14073ad28                                 
  00014073ad8a: jae      0x14073ad8c                                 

=== FUN_14073c070 @ 0x14073c070 [0x14073c070..0x14073c718, total=1704B, showing=1704B] ===
  00014073c070: push     rbp                                         
  00014073c072: push     rbx                                         
  00014073c073: push     rsi                                         
  00014073c074: push     rdi                                         
  00014073c075: push     r12                                         
  00014073c077: push     r14                                         
  00014073c079: push     r15                                         
  00014073c07b: lea      rbp, [rsp - 0xe0]                           
  00014073c083: sub      rsp, 0x1e0                                  
  00014073c08a: mov      rsi, rdx                                    
  00014073c08d: mov      rdi, rcx                                    
  00014073c090: mov      rdx, rcx                                    
  00014073c093: xor      r15d, r15d                                  
  00014073c096: lea      rcx, [rbp + 0x138]                          
  00014073c09d: mov      qword ptr [rbp + 0x138], r15                
  00014073c0a4: call     0x140905bf0                                   ; FUN_140905bf0 (149B)
  00014073c0a9: mov      r8d, dword ptr [rbp + 0x13c]                
  00014073c0b0: lea      rdx, [rsp + 0x70]                           
  00014073c0b5: mov      rcx, qword ptr [rip + 0x3a9d47c]              ; 0x1441d9538 DAT_1441d9538 (.bss)
  00014073c0bc: call     0x140791890                                 
  00014073c0c1: test     byte ptr [rdi + 0x11e], 4                   
  00014073c0c8: lea      r12, [rip - 0x73c0cf]                         ; 0x140000000 
  00014073c0cf: jne      0x14073c0e9                                 
  00014073c0d1: movzx    eax, byte ptr [rdi + 0x44]                  
  00014073c0d5: lea      rcx, [rsp + 0x70]                           
  00014073c0da: mov      edx, dword ptr [r12 + rax*4 + 0x4046ba0]    
  00014073c0e2: not      edx                                         
  00014073c0e4: call     0x1407a08c0                                   ; FUN_1407a08c0 (86B)
  00014073c0e9: lea      rcx, [rsp + 0x70]                           
  00014073c0ee: call     0x1407928d0                                   ; FUN_1407928d0 (29B)
  00014073c0f3: movzx    ecx, byte ptr [rdi + 0x32]                  
  00014073c0f7: mov      r14d, eax                                   
  00014073c0fa: mov      eax, 0x10                                   
  00014073c0ff: and      cl, 4                                       
  00014073c102: test     byte ptr [rdi + 0x31], 0x30                 
  00014073c106: lea      edx, [rax - 8]                              
  00014073c109: je       0x14073c130                                 
  00014073c10b: test     cl, cl                                      
  00014073c10d: cmove    eax, edx                                    
  00014073c110: mov      rax, qword ptr [rax + rdi]                  
  00014073c114: mov      rcx, rax                                    
  00014073c117: shl      rax, 5                                      
  00014073c11b: shr      rcx, 0x3b                                   
  00014073c11f: mov      rax, qword ptr [rax + 0x18]                 
  00014073c123: mov      rdx, qword ptr [rax + rcx*8]                
  00014073c127: add      rdx, 0x25c                                  
  00014073c12e: jmp      0x14073c154                                 
  00014073c130: test     cl, cl                                      
  00014073c132: cmove    rax, rdx                                    
  00014073c136: mov      rax, qword ptr [rax + rdi]                  
  00014073c13a: mov      rcx, rax                                    
  00014073c13d: shl      rax, 5                                      
  00014073c141: shr      rcx, 0x3b                                   
  00014073c145: mov      rax, qword ptr [rax + 0x18]                 
  00014073c149: mov      rdx, qword ptr [rax + rcx*8]                
  00014073c14d: add      rdx, 0x258                                  
  00014073c154: mov      ebx, dword ptr [rdx]                        
  00014073c156: lea      rdx, [rdi + 0x110]                          
  00014073c15d: mov      eax, dword ptr [rip + 0x385333d]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073c163: mov      qword ptr [rbp + 0x128], r15                
  00014073c16a: cmp      eax, 0xf                                    
  00014073c16d: ja       0x14073c270                                 
  00014073c173: mov      ecx, dword ptr [r12 + rax*4 + 0x73c698]     
  00014073c17b: add      rcx, r12                                    
  00014073c17e: jmp      rcx                                         
  00014073c180: lea      rcx, [rbp + 0x128]                          
  00014073c187: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073c270: mov      eax, dword ptr [rip + 0x385322a]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073c276: lea      rdx, [rdi + 0xc0]                           
  00014073c27d: mov      qword ptr [rbp + 0x130], r15                
  00014073c284: cmp      eax, 0xf                                    
  00014073c287: ja       0x14073c38a                                 
  00014073c28d: mov      ecx, dword ptr [r12 + rax*4 + 0x73c6d8]     
  00014073c295: add      rcx, r12                                    
  00014073c298: jmp      rcx                                         
  00014073c29a: lea      rcx, [rbp + 0x130]                          
  00014073c2a1: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073c38a: mov      ecx, dword ptr [rdi + 0x7c]                 
  00014073c38d: mov      edx, r14d                                   
  00014073c390: add      ecx, dword ptr [rbp + 0x128]                
  00014073c396: mov      dword ptr [rbp + 0x120], ecx                
  00014073c39c: mov      ecx, dword ptr [rdi + 0x80]                 
  00014073c3a2: add      ecx, dword ptr [rbp + 0x12c]                
  00014073c3a8: mov      dword ptr [rbp + 0x124], ecx                
  00014073c3ae: lea      rcx, [rsp + 0x48]                           
  00014073c3b3: mov      rax, qword ptr [rbp + 0x120]                
  00014073c3ba: mov      qword ptr [rsi], rax                        
  00014073c3bd: call     0x14078d210                                 
  00014073c3c2: test     ebx, ebx                                    
  00014073c3c4: jg       0x14073c4da                                 
  00014073c3ca: mov      r8, rsi                                     
  00014073c3cd: lea      rdx, [rbp + 0x128]                          
  00014073c3d4: lea      rcx, [rsp + 0x48]                           
  00014073c3d9: call     0x1407909b0                                   ; FUN_1407909b0 (83B)
  00014073c3de: test     al, al                                      
  00014073c3e0: jne      0x14073c65e                                 
  00014073c3e6: mov      rax, r15                                    
  00014073c3e9: mov      qword ptr [rbp + 0x120], r15                
  00014073c3f0: mov      qword ptr [rdi + 0x7c], rax                 
  00014073c3f4: mov      edx, dword ptr [rdi + 0xc8]                 
  00014073c3fa: mov      ecx, edx                                    
  00014073c3fc: mov      r8d, dword ptr [rdi + 0xcc]                 
  00014073c403: shr      ecx, 0xc                                    
  00014073c406: add      ecx, edx                                    
  00014073c408: and      ecx, 0xfff                                  
  00014073c40e: xor      r8d, dword ptr [r12 + rcx*4 + 0x3eab1f0]    
  00014073c416: mov      eax, r8d                                    
  00014073c419: mov      ecx, r8d                                    
  00014073c41c: shr      eax, 0xc                                    
  00014073c41f: sub      ecx, eax                                    
  00014073c421: not      ecx                                         
  00014073c423: mov      eax, ecx                                    
  00014073c425: and      eax, 0xfff                                  
  00014073c42a: mov      ecx, dword ptr [r12 + rax*4 + 0x3eab1f0]    
  00014073c432: mov      eax, r8d                                    
  00014073c435: add      ecx, edx                                    
  00014073c437: xor      eax, ecx                                    
  00014073c439: and      eax, 0x55555555                             
  00014073c43e: xor      eax, dword ptr [rbp + 0x134]                
  00014073c444: xor      eax, r8d                                    
  00014073c447: xor      r8d, ecx                                    
  00014073c44a: and      r8d, 0x55555555                             
  00014073c451: xor      r8d, dword ptr [rbp + 0x130]                
  00014073c458: xor      r8d, ecx                                    
  00014073c45b: or       eax, r8d                                    
  00014073c45e: jne      0x14073c4d1                                 
  00014073c460: lea      r8, [rbp + 0x130]                           
  00014073c467: lea      rdx, [rbp + 0x128]                          
  00014073c46e: lea      rcx, [rsp + 0x48]                           
  00014073c473: call     0x1407909b0                                   ; FUN_1407909b0 (83B)
  00014073c478: test     al, al                                      
  00014073c47a: jne      0x14073c4d1                                 
  00014073c47c: lea      r8, [rbp + 0x130]                           
  00014073c483: lea      rdx, [rbp + 0x128]                          
  00014073c48a: lea      rcx, [rsp + 0x48]                           
  00014073c48f: call     0x14078ece0                                   ; FUN_14078ece0 (99B)
  00014073c494: test     al, al                                      
  00014073c496: je       0x14073c4d1                                 
  00014073c498: mov      eax, dword ptr [rbp + 0x134]                
  00014073c49e: sub      eax, dword ptr [rbp + 0x12c]                
  00014073c4a4: movsxd   rdx, eax                                    
  00014073c4a7: mov      eax, dword ptr [rbp + 0x130]                
  00014073c4ad: sub      eax, dword ptr [rbp + 0x128]                
  00014073c4b3: movsxd   rcx, eax                                    
  00014073c4b6: imul     rcx, rcx                                    
  00014073c4ba: imul     rdx, rdx                                    
  00014073c4be: add      rcx, rdx                                    
  00014073c4c1: call     0x1401d7160                                   ; FUN_1401d7160 (345B)
  00014073c4c6: add      eax, 0x1000                                 
  00014073c4cb: add      dword ptr [rdi + 0xf8], eax                 
  00014073c4d1: or       byte ptr [rdi + 0x33], 8                    
  00014073c4d5: jmp      0x14073c65e                                 
  00014073c4da: mov      edx, r14d                                   
  00014073c4dd: lea      rcx, [rsp + 0x38]                           
  00014073c4e2: call     0x14078d210                                 
  00014073c4e7: mov      edx, r14d                                   
  00014073c4ea: lea      rcx, [rsp + 0x58]                           
  00014073c4ef: call     0x14078d2c0                                 
  00014073c4f4: mov      eax, dword ptr [rsi]                        
  00014073c4f6: lea      r8, [rbp + 0x128]                           
  00014073c4fd: mov      dword ptr [rbp + 0x120], eax                
  00014073c503: lea      rdx, [rsp + 0x58]                           
  00014073c508: mov      eax, dword ptr [rbp + 0x12c]                
  00014073c50e: lea      rcx, [rsp + 0x38]                           
  00014073c513: mov      dword ptr [rbp + 0x124], eax                
  00014073c519: mov      r9, rsi                                     
  00014073c51c: mov      eax, dword ptr [rbp + 0x128]                
  00014073c522: mov      dword ptr [rsp + 0x30], eax                 
  00014073c526: mov      eax, dword ptr [rsi + 4]                    
  00014073c529: mov      dword ptr [rsp + 0x34], eax                 
  00014073c52d: mov      dword ptr [rsp + 0x20], ebx                 
  00014073c531: call     0x140733180                                   ; FUN_140733180 (201B)
  00014073c536: movzx    r14d, al                                    
  00014073c53a: test     al, al                                      
  00014073c53c: je       0x14073c5c4                                 
  00014073c542: mov      edx, dword ptr [rbp + 0x12c]                
  00014073c548: mov      ecx, dword ptr [rbp + 0x128]                
  00014073c54e: xor      edx, dword ptr [rsi + 4]                    
  00014073c551: xor      ecx, dword ptr [rsi]                        
  00014073c553: or       edx, ecx                                    
  00014073c555: jne      0x14073c5c4                                 
  00014073c557: lea      r9, [rbp + 0x120]                           
  00014073c55e: mov      dword ptr [rsp + 0x20], ebx                 
  00014073c562: lea      r8, [rbp + 0x128]                           
  00014073c569: lea      rdx, [rsp + 0x58]                           
  00014073c56e: lea      rcx, [rsp + 0x38]                           
  00014073c573: call     0x140733180                                   ; FUN_140733180 (201B)
  00014073c578: mov      ecx, dword ptr [rbp + 0x124]                
  00014073c57e: mov      eax, dword ptr [rbp + 0x120]                
  00014073c584: xor      ecx, dword ptr [rbp + 0x12c]                
  00014073c58a: xor      eax, dword ptr [rbp + 0x128]                
  00014073c590: or       ecx, eax                                    
  00014073c592: je       0x14073c59d                                 
  00014073c594: mov      rax, qword ptr [rbp + 0x120]                
  00014073c59b: jmp      0x14073c5c1                                 
  00014073c59d: lea      r9, [rsp + 0x30]                            
  00014073c5a2: mov      dword ptr [rsp + 0x20], ebx                 
  00014073c5a6: lea      r8, [rbp + 0x128]                           
  00014073c5ad: lea      rdx, [rsp + 0x58]                           
  00014073c5b2: lea      rcx, [rsp + 0x38]                           
  00014073c5b7: call     0x140733180                                   ; FUN_140733180 (201B)
  00014073c5bc: mov      rax, qword ptr [rsp + 0x30]                 
  00014073c5c1: mov      qword ptr [rsi], rax                        
  00014073c5c4: mov      r8, rsi                                     
  00014073c5c7: lea      rdx, [rbp + 0x128]                          
  00014073c5ce: lea      rcx, [rsp + 0x38]                           
  00014073c5d3: call     0x1407909b0                                   ; FUN_1407909b0 (83B)
  00014073c5d8: test     al, al                                      
  00014073c5da: je       0x14073c5fb                                 
  00014073c5dc: mov      r8, rsi                                     
  00014073c5df: lea      rdx, [rbp + 0x128]                          
  00014073c5e6: lea      rcx, [rsp + 0x38]                           
  00014073c5eb: call     0x140797120                                   ; FUN_140797120 (163B)
  00014073c5f0: test     al, al                                      
  00014073c5f2: je       0x14073c5fb                                 
  00014073c5f4: test     r14b, r14b                                  
  00014073c5f7: je       0x14073c609                                 
  00014073c5f9: jmp      0x14073c605                                 
  00014073c5fb: mov      rax, qword ptr [rbp + 0x128]                
  00014073c602: mov      qword ptr [rsi], rax                        
  00014073c605: or       byte ptr [rdi + 0x33], 8                    
  00014073c609: mov      edx, dword ptr [rsi + 4]                    
  00014073c60c: mov      eax, dword ptr [rsi]                        
  00014073c60e: mov      ecx, dword ptr [rbp + 0x128]                
  00014073c614: sub      eax, ecx                                    
  00014073c616: mov      dword ptr [rbp + 0x120], eax                
  00014073c61c: mov      eax, dword ptr [rbp + 0x12c]                
  00014073c622: sub      edx, eax                                    
  00014073c624: mov      dword ptr [rbp + 0x124], edx                
  00014073c62a: mov      rdx, qword ptr [rbp + 0x120]                
  00014073c631: mov      qword ptr [rdi + 0x7c], rdx                 
  00014073c635: xor      eax, dword ptr [rsi + 4]                    
  00014073c638: xor      ecx, dword ptr [rsi]                        
  00014073c63a: or       eax, ecx                                    
  00014073c63c: jne      0x14073c65e                                 
  00014073c63e: cmp      byte ptr [rdi + 0x93], 0xb                  
  00014073c645: jne      0x14073c65e                                 
  00014073c647: lea      rdx, [rbp + 0x120]                          
  00014073c64e: mov      rcx, rdi                                    
  00014073c651: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073c656: mov      eax, dword ptr [rax]                        
  00014073c658: add      dword ptr [rdi + 0xf8], eax                 
  00014073c65e: mov      edi, 0xb                                    
  00014073c663: lea      rbx, [rbp + 0xf0]                           
  00014073c66a: nop      word ptr [rax + rax]                        
  00014073c670: sub      rbx, 0x20                                   
  00014073c674: xor      r8d, r8d                                    
  00014073c677: xor      edx, edx                                    
  00014073c679: mov      rcx, rbx                                    
  00014073c67c: call     qword ptr [rbx - 8]                         
  00014073c67f: sub      rdi, 1                                      
  00014073c683: jne      0x14073c670                                 
  00014073c685: add      rsp, 0x1e0                                  
  00014073c68c: pop      r15                                         
  00014073c68e: pop      r14                                         
  00014073c690: pop      r12                                         
  00014073c692: pop      rdi                                         
  00014073c693: pop      rsi                                         
  00014073c694: pop      rbx                                         
  00014073c695: pop      rbp                                         
  00014073c696: ret                                                  
  00014073c697: nop                                                  
  00014073c698: add      cl, 0x73                                    
  00014073c69b: add      byte ptr [rcx - 0x5dff8c3f], dl             
  00014073c6a1: sal      dword ptr [rbx], 0xb3                       
  00014073c6a5: sal      dword ptr [rbx], 0xc4                       
  00014073c6a9: sal      dword ptr [rbx], 0xd5                       
  00014073c6ad: sal      dword ptr [rbx], 0xe6                       
  00014073c6b1: sal      dword ptr [rbx], 0xf4                       
  00014073c6b5: sal      dword ptr [rbx], 2                          
  00014073c6b9: ret      0x73                                        
  00014073c6bc: adc      dl, al                                      
  00014073c6be: jae      0x14073c6c0                                 

=== FUN_14072fbc0 @ 0x14072fbc0 [0x14072fbc0..0x140730c37, total=4215B, showing=4215B] ===
  00014072fbc0: mov      qword ptr [rsp + 0x21c0], rbx               
  00014072fbc8: lea      rax, [rbp - 0x2c]                           
  00014072fbcc: xor      ebx, ebx                                    
  00014072fbce: mov      qword ptr [rsp + 0x21b8], r15               
  00014072fbd6: movsxd   r15, dword ptr [r13 + 0x104]                
  00014072fbdd: mov      ecx, 4                                      
  00014072fbe2: mov      dword ptr [rbp - 0x30], ebx                 
  00014072fbe5: nop      word ptr [rax + rax]                        
  00014072fbf0: mov      qword ptr [rax], rbx                        
  00014072fbf3: lea      rax, [rax + 8]                              
  00014072fbf7: sub      rcx, 1                                      
  00014072fbfb: jne      0x14072fbf0                                 
  00014072fbfd: mov      rdx, r13                                    
  00014072fc00: mov      qword ptr [rbp - 0x78], rbx                 
  00014072fc04: lea      rcx, [rbp - 0x78]                           
  00014072fc08: call     0x140905bf0                                   ; FUN_140905bf0 (149B)
  00014072fc0d: mov      edx, dword ptr [rbp - 0x74]                 
  00014072fc10: lea      rcx, [rbp + 0x90]                           
  00014072fc17: call     0x14078d300                                 
  00014072fc1c: mov      eax, dword ptr [rip + 0x385f87e]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014072fc22: lea      rdx, [r13 + 0x110]                          
  00014072fc29: mov      dword ptr [rbp - 0x38], ebx                 
  00014072fc2c: lea      r8, [rip - 0x72fc33]                          ; 0x140000000 
  00014072fc33: mov      qword ptr [rsp + 0x38], rbx                 
  00014072fc38: mov      qword ptr [rsp + 0x48], rdx                 
  00014072fc3d: cmp      eax, 0xf                                    
  00014072fc40: ja       0x14072fd20                                 
  00014072fc46: mov      ecx, dword ptr [r8 + rax*4 + 0x730c4c]      
  00014072fc4e: add      rcx, r8                                     
  00014072fc51: jmp      rcx                                         
  00014072fc53: lea      rcx, [rsp + 0x38]                           
  00014072fc58: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014072fd20: lea      rdx, [rsp + 0x50]                           
  00014072fd25: mov      rcx, r13                                    
  00014072fd28: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014072fd2d: lea      rdx, [rsp + 0x58]                           
  00014072fd32: mov      eax, dword ptr [rax]                        
  00014072fd34: add      eax, eax                                    
  00014072fd36: movsxd   rcx, eax                                    
  00014072fd39: lea      r8d, [rax + r15]                            
  00014072fd3d: movsxd   rax, dword ptr [rsp + 0x70]                 
  00014072fd42: imul     rax, rcx                                    
  00014072fd46: sar      rax, 0xc                                    
  00014072fd4a: add      eax, dword ptr [rsp + 0x38]                 
  00014072fd4e: mov      dword ptr [rsp + 0x58], eax                 
  00014072fd52: movsxd   rax, dword ptr [rsp + 0x74]                 
  00014072fd57: imul     rax, rcx                                    
  00014072fd5b: lea      rcx, [rbp + 0x30]                           
  00014072fd5f: sar      rax, 0xc                                    
  00014072fd63: add      eax, dword ptr [rsp + 0x3c]                 
  00014072fd67: mov      dword ptr [rsp + 0x5c], eax                 
  00014072fd6b: call     0x1405934a0                                   ; FUN_1405934a0 (205B)
  00014072fd70: mov      rdx, r13                                    
  00014072fd73: lea      rcx, [rbp + 0x30]                           
  00014072fd77: call     0x140593cc0                                 
  00014072fd7c: test     rdi, rdi                                    
  00014072fd7f: je       0x14072fd8d                                 
  00014072fd81: mov      rdx, rdi                                    
  00014072fd84: lea      rcx, [rbp + 0x30]                           
  00014072fd88: call     0x140593c40                                 
  00014072fd8d: or       dword ptr [rbp + 0x5c], 0x70000000          
  00014072fd94: lea      rcx, [rbp + 0x30]                           
  00014072fd98: and      dword ptr [rbp + 0x60], 0x8fffffff          
  00014072fd9f: mov      rax, rbx                                    
  00014072fda2: mov      qword ptr [r14], rbx                        
  00014072fda5: mov      eax, 0x10                                   
  00014072fdaa: test     byte ptr [r13 + 0x32], 4                    
  00014072fdaf: mov      byte ptr [rbp + 0x74], 1                    
  00014072fdb3: cmove    rax, r12                                    
  00014072fdb7: mov      dword ptr [rsp + 0x78], 3                   
  00014072fdbf: xor      edx, edx                                    
  00014072fdc1: mov      qword ptr [rsp + 0x58], rbx                 
  00014072fdc6: mov      rax, qword ptr [rax + r13]                  
  00014072fdca: shl      rax, 5                                      
  00014072fdce: mov      r12d, dword ptr [rax + 0x10c]               
  00014072fdd5: call     0x140594bd0                                   ; FUN_140594bd0 (28B)
  00014072fdda: nop      word ptr [rax + rax]                        
  00014072fde0: lea      rcx, [rbp + 0x30]                           
  00014072fde4: call     0x1405941e0                                   ; FUN_1405941e0 (112B)
  00014072fde9: test     al, al                                      
  00014072fdeb: je       0x140730288                                 
  00014072fdf1: lea      rcx, [rbp + 0x30]                           
  00014072fdf5: call     0x140594db0                                 
  00014072fdfa: mov      r13, rax                                    
  00014072fdfd: test     rax, rax                                    
  00014072fe00: je       0x14073027d                                 
  00014072fe06: cmp      byte ptr [rax + 0x45], 0                    
  00014072fe0a: jg       0x14073027d                                 
  00014072fe10: cmp      byte ptr [rax + 0x34], 0                    
  00014072fe14: jl       0x14073027d                                 
  00014072fe1a: test     byte ptr [rax + 0x3a], 2                    
  00014072fe1e: jne      0x14073027d                                 
  00014072fe24: test     byte ptr [rax + 0x32], 4                    
  00014072fe28: je       0x14072fe30                                 
  00014072fe2a: add      rax, 0x10                                   
  00014072fe2e: jmp      0x14072fe34                                 
  00014072fe30: add      rax, 8                                      
  00014072fe34: mov      rax, qword ptr [rax]                        
  00014072fe37: mov      rcx, rax                                    
  00014072fe3a: shl      rax, 5                                      
  00014072fe3e: shr      rcx, 0x3b                                   
  00014072fe42: mov      rax, qword ptr [rax + 0x18]                 
  00014072fe46: mov      rcx, qword ptr [rax + rcx*8]                
  00014072fe4a: test     dword ptr [rcx + 0x48], esi                 
  00014072fe4d: je       0x14073027d                                 
  00014072fe53: test     byte ptr [r13 + 0x31], 2                    
  00014072fe58: jne      0x14073027d                                 
  00014072fe5e: mov      r14, qword ptr [rbp + 0x2100]               
  00014072fe65: mov      rcx, r14                                    
  00014072fe68: call     0x140794410                                   ; FUN_140794410 (67B)
  00014072fe6d: cmp      eax, 1                                      
  00014072fe70: jne      0x14072fe8f                                 
  00014072fe72: movzx    edx, byte ptr [r14 + 0x44]                  
  00014072fe77: lea      r8, [rip + 0x3471cbe]                         ; 0x143ba1b3c DAT_143ba1b3c (.data, init=0x3f8000000000000f)
  00014072fe7e: mov      rcx, r13                                    
  00014072fe81: call     0x140587cd0                                   ; FUN_140587cd0 (54B)
  00014072fe86: cmp      eax, 4                                      
  00014072fe89: jne      0x14073027d                                 
  00014072fe8f: mov      eax, dword ptr [rip + 0x385f60b]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014072fe95: lea      rdx, [r13 + 0x110]                          
  00014072fe9c: mov      qword ptr [rsp + 0x30], 0                   
  00014072fea5: cmp      eax, 0xf                                    
  00014072fea8: ja       0x14072ff8e                                 
  00014072feae: lea      rdi, [rip - 0x72feb5]                         ; 0x140000000 
  00014072feb5: mov      ecx, dword ptr [rdi + rax*4 + 0x730c8c]     
  00014072febc: add      rcx, rdi                                    
  00014072febf: jmp      rcx                                         
  00014072fec1: lea      rcx, [rsp + 0x30]                           
  00014072fec6: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014072ff8e: mov      esi, dword ptr [rsp + 0x34]                 
  00014072ff92: sub      esi, dword ptr [rsp + 0x3c]                 
  00014072ff96: mov      ebx, dword ptr [rsp + 0x30]                 
  00014072ff9a: sub      ebx, dword ptr [rsp + 0x38]                 
  00014072ff9e: movsxd   rcx, dword ptr [r14 + 0x80]                 
  00014072ffa5: movsxd   rax, esi                                    
  00014072ffa8: imul     rcx, rax                                    
  00014072ffac: movsxd   rax, dword ptr [r14 + 0x7c]                 
  00014072ffb0: movsxd   rdx, ebx                                    
  00014072ffb3: imul     rax, rdx                                    
  00014072ffb7: sar      rcx, 0xc                                    
  00014072ffbb: sar      rax, 0xc                                    
  00014072ffbf: add      ecx, eax                                    
  00014072ffc1: mov      qword ptr [rbp - 0x68], rdx                 
  00014072ffc5: js       0x140730275                                 
  00014072ffcb: test     byte ptr [r14 + 0x33], 1                    
  00014072ffd0: jne      0x14072fffb                                 
  00014072ffd2: test     byte ptr [r14 + 0x11d], 4                   
  00014072ffda: jne      0x14072fffb                                 
  00014072ffdc: mov      rdi, qword ptr [r14 + 0x198]                
  00014072ffe3: test     rdi, rdi                                    
  00014072ffe6: je       0x14073001e                                 
  00014072ffe8: lea      rcx, [rbp - 8]                              
  00014072ffec: call     0x141e64e60                                 
  00014072fff1: mov      ecx, dword ptr [rax]                        
  00014072fff3: cmp      dword ptr [rdi + 0x174], ecx                
  00014072fff9: jle      0x14073001e                                 
  00014072fffb: test     byte ptr [r13 + 0x32], 4                    
  000140730000: lea      rax, [r13 + 0x10]                           
  000140730004: jne      0x14073000a                                 
  000140730006: lea      rax, [r13 + 8]                              
  00014073000a: mov      rax, qword ptr [rax]                        
  00014073000d: shl      rax, 5                                      
  000140730011: test     byte ptr [rax + 0xee], 0x40                 
  000140730018: je       0x140730275                                 
  00014073001e: test     byte ptr [r13 + 0x33], 1                    
  000140730023: jne      0x14073004e                                 
  000140730025: test     byte ptr [r13 + 0x11d], 4                   
  00014073002d: jne      0x14073004e                                 
  00014073002f: mov      rdi, qword ptr [r13 + 0x198]                
  000140730036: test     rdi, rdi                                    
  000140730039: je       0x140730080                                 
  00014073003b: lea      rcx, [rbp - 4]                              
  00014073003f: call     0x141e64e60                                 
  000140730044: mov      ecx, dword ptr [rax]                        
  000140730046: cmp      dword ptr [rdi + 0x174], ecx                
  00014073004c: jle      0x140730080                                 
  00014073004e: movzx    r8d, byte ptr [r14 + 0x44]                  
  000140730053: xor      r9d, r9d                                    
  000140730056: mov      rcx, r13                                    
  000140730059: lea      edx, [r9 + 2]                               
  00014073005d: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  000140730062: test     al, al                                      
  000140730064: je       0x140730080                                 
  000140730066: movzx    r8d, byte ptr [r14 + 0x44]                  
  00014073006b: xor      r9d, r9d                                    
  00014073006e: xor      edx, edx                                    
  000140730070: mov      rcx, r13                                    
  000140730073: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  000140730078: test     al, al                                      
  00014073007a: jne      0x140730275                                 
  000140730080: lea      rcx, [r13 + 0x98]                           
  000140730087: movzx    eax, byte ptr [rcx + 0x20]                  
  00014073008b: shr      al, 6                                       
  00014073008e: test     al, 1                                       
  000140730090: je       0x14073009b                                 
  000140730092: call     0x14054de10                                   ; FUN_14054de10 (103B)
  000140730097: xor      edi, edi                                    
  000140730099: jmp      0x14073009f                                 
  00014073009b: xor      edi, edi                                    
  00014073009d: mov      eax, edi                                    
  00014073009f: cmp      rax, r14                                    
  0001407300a2: jne      0x1407300be                                 
  0001407300a4: movzx    r8d, byte ptr [r14 + 0x44]                  
  0001407300a9: xor      r9d, r9d                                    
  0001407300ac: xor      edx, edx                                    
  0001407300ae: mov      rcx, r13                                    
  0001407300b1: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  0001407300b6: test     al, al                                      
  0001407300b8: jne      0x140730275                                 
  0001407300be: cmp      byte ptr [r13 + 0x46], 0                    
  0001407300c3: jg       0x14073030f                                 
  0001407300c9: test     byte ptr [r13 + 0x34], 2                    
  0001407300ce: jne      0x14073030f                                 
  0001407300d4: mov      rcx, r13                                    
  0001407300d7: call     0x140724940                                 
  0001407300dc: test     al, al                                      
  0001407300de: jne      0x14073030f                                 
  0001407300e4: cmp      byte ptr [r13 + 0x4c], al                   
  0001407300e8: jg       0x14073030f                                 
  0001407300ee: test     byte ptr [r13 + 0x34], 1                    
  0001407300f3: jne      0x14073030f                                 
  0001407300f9: test     byte ptr [r13 + 0x32], 4                    
  0001407300fe: lea      rax, [r13 + 0x10]                           
  000140730102: jne      0x140730108                                 
  000140730104: lea      rax, [r13 + 8]                              
  000140730108: mov      rax, qword ptr [rax]                        
  00014073010b: shl      rax, 5                                      
  00014073010f: mov      eax, dword ptr [rax + 0x10c]                
  000140730115: cmp      r12d, eax                                   
  000140730118: jg       0x140730275                                 
  00014073011e: jne      0x14073030f                                 
  000140730124: movzx    r8d, byte ptr [r14 + 0x44]                  
  000140730129: xor      r9d, r9d                                    
  00014073012c: mov      rcx, r13                                    
  00014073012f: lea      edx, [r9 + 9]                               
  000140730133: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  000140730138: test     al, al                                      
  00014073013a: je       0x14073030f                                 
  000140730140: movzx    r8d, byte ptr [r14 + 0x44]                  
  000140730145: xor      r9d, r9d                                    
  000140730148: mov      rcx, r13                                    
  00014073014b: lea      edx, [r9 + 2]                               
  00014073014f: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  000140730154: test     al, al                                      
  000140730156: jne      0x140730172                                 
  000140730158: movzx    r8d, byte ptr [r14 + 0x44]                  
  00014073015d: xor      r9d, r9d                                    
  000140730160: xor      edx, edx                                    
  000140730162: mov      rcx, r13                                    
  000140730165: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  00014073016a: test     al, al                                      
  00014073016c: jne      0x140730275                                 
  000140730172: mov      rdx, r14                                    
  000140730175: mov      rcx, r13                                    
  000140730178: call     0x14073cd80                                   ; FUN_14073cd80 (78B)
  00014073017d: test     eax, eax                                    
  00014073017f: js       0x140730275                                 
  000140730185: mov      rax, qword ptr [r13 + 0x20]                 
  000140730189: test     rax, rax                                    
  00014073018c: je       0x140730301                                 
  000140730192: mov      rcx, qword ptr [rax]                        
  000140730195: and      rcx, 0xfffffffffffffffe                     
  000140730199: lea      rcx, [rcx - 8]                              
  00014073019d: cmove    rcx, rdi                                    
  0001407301a1: mov      qword ptr [rsp + 0x50], rcx                 
  0001407301a6: test     rcx, rcx                                    
  0001407301a9: je       0x140730301                                 
  0001407301af: mov      rax, qword ptr [rcx]                        
  0001407301b2: call     qword ptr [rax]                             
  0001407301b4: cmp      eax, 0xf                                    
  0001407301b7: je       0x140730275                                 
  0001407301bd: mov      rcx, qword ptr [rsp + 0x50]                 
  0001407301c2: mov      rax, qword ptr [rcx]                        
  0001407301c5: call     qword ptr [rax + 0x78]                      
  0001407301c8: test     al, al                                      
  0001407301ca: je       0x14073030f                                 
  0001407301d0: cmp      byte ptr [r13 + 0x93], 8                    
  0001407301d8: mov      rax, qword ptr [r13 + 0x7c]                 
  0001407301dc: jb       0x14073024c                                 
  0001407301de: mov      edx, dword ptr [r13 + 0xc8]                 
  0001407301e5: lea      r8, [rip - 0x7301ec]                          ; 0x140000000 
  0001407301ec: mov      edi, dword ptr [r13 + 0xcc]                 
  0001407301f3: mov      ecx, edx                                    
  0001407301f5: shr      ecx, 0xc                                    
  0001407301f8: add      ecx, edx                                    
  0001407301fa: and      ecx, 0xfff                                  
  000140730200: xor      edi, dword ptr [r8 + rcx*4 + 0x3eab1f0]     
  000140730208: mov      eax, edi                                    
  00014073020a: mov      ecx, edi                                    
  00014073020c: shr      eax, 0xc                                    
  00014073020f: sub      ecx, eax                                    
  000140730211: not      ecx                                         
  000140730213: mov      eax, ecx                                    
  000140730215: and      eax, 0xfff                                  
  00014073021a: mov      ecx, dword ptr [r8 + rax*4 + 0x3eab1f0]     
  000140730222: mov      eax, edi                                    
  000140730224: add      ecx, edx                                    
  000140730226: xor      eax, ecx                                    
  000140730228: and      eax, 0x55555555                             
  00014073022d: xor      eax, ecx                                    
  00014073022f: sub      eax, dword ptr [rsp + 0x30]                 
  000140730233: mov      dword ptr [rbp - 0x70], eax                 
  000140730236: mov      eax, edi                                    
  000140730238: xor      eax, ecx                                    
  00014073023a: and      eax, 0x55555555                             
  00014073023f: xor      eax, edi                                    
  000140730241: sub      eax, dword ptr [rsp + 0x34]                 
  000140730245: mov      dword ptr [rbp - 0x6c], eax                 
  000140730248: mov      rax, qword ptr [rbp - 0x70]                 
  00014073024c: mov      rcx, rax                                    
  00014073024f: shr      rcx, 0x20                                   
  000140730253: movsxd   rdx, ecx                                    
  000140730256: movsxd   rcx, esi                                    
  000140730259: imul     rdx, rcx                                    
  00014073025d: movsxd   rcx, eax                                    
  000140730260: imul     rcx, qword ptr [rbp - 0x68]                 
  000140730265: sar      rdx, 0xc                                    
  000140730269: sar      rcx, 0xc                                    
  00014073026d: add      edx, ecx                                    
  00014073026f: js       0x14073030f                                 
  000140730275: xor      ebx, ebx                                    
  000140730277: mov      esi, dword ptr [rbp + 0x2118]               
  00014073027d: cmp      dword ptr [rsp + 0x78], 0                   
  000140730282: jg       0x14072fde0                                 
  000140730288: mov      r14, qword ptr [rbp + 0x2108]               
  00014073028f: mov      edx, dword ptr [rbp - 0x30]                 
  000140730292: mov      qword ptr [rbp + 0x2100], 0                 
  00014073029d: mov      rax, qword ptr [rbp + 0x2100]               
  0001407302a4: mov      qword ptr [r14], rax                        
  0001407302a7: mov      eax, ebx                                    
  0001407302a9: test     edx, edx                                    
  0001407302ab: je       0x1407302f1                                 
  0001407302ad: lea      rcx, [rbp - 0x2c]                           
  0001407302b1: mov      esi, edx                                    
  0001407302b3: mov      edx, dword ptr [rcx + 4]                    
  0001407302b6: test     edx, edx                                    
  0001407302b8: js       0x1407302ca                                 
  0001407302ba: mov      edi, dword ptr [rcx]                        
  0001407302bc: test     edi, edi                                    
  0001407302be: jg       0x1407302ca                                 
  0001407302c0: cmp      edi, ebx                                    
  0001407302c2: cmovl    ebx, edi                                    
  0001407302c5: cmp      edx, eax                                    
  0001407302c7: cmovg    eax, edx                                    
  0001407302ca: add      rcx, 8                                      
  0001407302ce: sub      rsi, 1                                      
  0001407302d2: jne      0x1407302b3                                 
  0001407302d4: cmp      ebx, eax                                    
  0001407302d6: je       0x1407302f1                                 
  0001407302d8: lea      ecx, [rax + rbx]                            
  0001407302db: test     ecx, ecx                                    
  0001407302dd: cmovns   eax, ebx                                    
  0001407302e0: movsxd   rcx, eax                                    
  0001407302e3: shr      rcx, 0x20                                   
  0001407302e7: mov      ebx, ecx                                    
  0001407302e9: btc      ebx, 0xa                                    
  0001407302ed: sub      ebx, ecx                                    
  0001407302ef: add      ebx, eax                                    
  0001407302f1: test     ebx, ebx                                    
  0001407302f3: jne      0x140730bbb                                 
  0001407302f9: xor      dil, dil                                    
  0001407302fc: jmp      0x140730c09                                 
  000140730301: cmp      byte ptr [r13 + 0x93], 6                    
  000140730309: jne      0x140730275                                 
  00014073030f: lea      rdx, [rbp]                                  
  000140730313: mov      rcx, r13                                    
  000140730316: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073031b: lea      rdx, [rbp + 4]                              
  00014073031f: mov      rcx, r14                                    
  000140730322: mov      edi, dword ptr [rax]                        
  000140730324: call     0x14057c630                                   ; FUN_14057c630 (239B)
  000140730329: mov      rcx, qword ptr [rbp + 0x2100]               
  000140730330: lea      r14d, [rdi - 0x100]                         
  000140730337: lea      rdx, [rbp + 0x14]                           
  00014073033b: add      r14d, dword ptr [rax]                       
  00014073033e: call     0x140734730                                   ; FUN_140734730 (392B)
  000140730343: mov      r8, rax                                     
  000140730346: lea      r10, [rip - 0x73034d]                         ; 0x140000000 
  00014073034d: mov      rax, qword ptr [rbp + 0x2100]               
  000140730354: mov      edi, dword ptr [rax + 0xc8]                 
  00014073035a: mov      edx, edi                                    
  00014073035c: mov      r9d, dword ptr [rax + 0xcc]                 
  000140730363: shr      edx, 0xc                                    
  000140730366: add      edx, edi                                    
  000140730368: and      edx, 0xfff                                  
  00014073036e: xor      r9d, dword ptr [r10 + rdx*4 + 0x3eab1f0]    
  000140730376: mov      eax, r9d                                    
  000140730379: mov      ecx, r9d                                    
  00014073037c: shr      eax, 0xc                                    
  00014073037f: sub      ecx, eax                                    
  000140730381: not      ecx                                         
  000140730383: mov      eax, ecx                                    
  000140730385: and      eax, 0xfff                                  
  00014073038a: mov      ecx, dword ptr [r10 + rax*4 + 0x3eab1f0]    
  000140730392: mov      eax, r9d                                    
  000140730395: add      ecx, edi                                    
  000140730397: xor      eax, ecx                                    
  000140730399: and      eax, 0x55555555                             
  00014073039e: xor      eax, dword ptr [r8 + 4]                     
  0001407303a2: xor      eax, r9d                                    
  0001407303a5: xor      r9d, ecx                                    
  0001407303a8: and      r9d, 0x55555555                             
  0001407303af: xor      r9d, dword ptr [r8]                         
  0001407303b2: xor      r9d, ecx                                    
  0001407303b5: or       eax, r9d                                    
  0001407303b8: jne      0x140730638                                 
  0001407303be: xor      eax, eax                                    
  0001407303c0: mov      qword ptr [rsp + 0x40], rax                 
  0001407303c5: mov      eax, dword ptr [rip + 0x385f0d5]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001407303cb: cmp      eax, 0xf                                    
  0001407303ce: ja       0x140730507                                 
  0001407303d4: mov      ecx, dword ptr [r10 + rax*4 + 0x730ccc]     
  0001407303dc: add      rcx, r10                                    
  0001407303df: jmp      rcx                                         
  0001407303e1: mov      rdx, qword ptr [rsp + 0x48]                 
  0001407303e6: lea      rcx, [rsp + 0x40]                           
  0001407303eb: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001407303f5: mov      rdx, qword ptr [rsp + 0x48]                 
  0001407303fa: lea      rcx, [rsp + 0x40]                           
  0001407303ff: ... [16-way coord transform switch -> 0x1401adf20] ...
  000140730409: mov      rdx, qword ptr [rsp + 0x48]                 
  00014073040e: lea      rcx, [rsp + 0x40]                           
  000140730413: ... [16-way coord transform switch -> 0x1401adfd0] ...
  00014073041d: mov      rdx, qword ptr [rsp + 0x48]                 
  000140730422: lea      rcx, [rsp + 0x40]                           
  000140730427: ... [16-way coord transform switch -> 0x1401ae090] ...
  000140730431: mov      rdx, qword ptr [rsp + 0x48]                 
  000140730436: lea      rcx, [rsp + 0x40]                           
  00014073043b: ... [16-way coord transform switch -> 0x1401ae140] ...
  000140730445: mov      rdx, qword ptr [rsp + 0x48]                 
  00014073044a: lea      rcx, [rsp + 0x40]                           
  00014073044f: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  000140730459: mov      rdx, qword ptr [rsp + 0x48]                 
  00014073045e: lea      rcx, [rsp + 0x40]                           
  000140730463: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  00014073046d: mov      rdx, qword ptr [rsp + 0x48]                 
  000140730472: lea      rcx, [rsp + 0x40]                           
  000140730477: ... [16-way coord transform switch -> 0x1401ae360] ...
  000140730481: mov      rdx, qword ptr [rsp + 0x48]                 
  000140730486: lea      rcx, [rsp + 0x40]                           
  00014073048b: ... [16-way coord transform switch -> 0x1401ae420] ...
  000140730492: mov      rdx, qword ptr [rsp + 0x48]                 
  000140730497: lea      rcx, [rsp + 0x40]                           
  00014073049c: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  0001407304a3: mov      rdx, qword ptr [rsp + 0x48]                 
  0001407304a8: lea      rcx, [rsp + 0x40]                           
  0001407304ad: ... [16-way coord transform switch -> 0x1401ae590] ...
  0001407304b4: mov      rdx, qword ptr [rsp + 0x48]                 
  0001407304b9: lea      rcx, [rsp + 0x40]                           
  0001407304be: ... [16-way coord transform switch -> 0x1401ae630] ...
  0001407304c5: mov      rdx, qword ptr [rsp + 0x48]                 
  0001407304ca: lea      rcx, [rsp + 0x40]                           
  0001407304cf: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  0001407304d6: mov      rdx, qword ptr [rsp + 0x48]                 
  0001407304db: lea      rcx, [rsp + 0x40]                           
  0001407304e0: ... [16-way coord transform switch -> 0x1401ae780] ...
  0001407304e7: mov      rdx, qword ptr [rsp + 0x48]                 
  0001407304ec: lea      rcx, [rsp + 0x40]                           
  0001407304f1: ... [16-way coord transform switch -> 0x1401ae830] ...
  0001407304f8: mov      rdx, qword ptr [rsp + 0x48]                 
  0001407304fd: lea      rcx, [rsp + 0x40]                           
  000140730502: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  000140730507: mov      rdi, qword ptr [rbp + 0x2100]               
  00014073050e: lea      rdx, [rbp + 0x1c]                           
  000140730512: mov      rcx, rdi                                    
  000140730515: call     0x140734730                                   ; FUN_140734730 (392B)
  00014073051a: mov      ecx, dword ptr [rax]                        
  00014073051c: mov      eax, dword ptr [rax + 4]                    
  00014073051f: sub      eax, dword ptr [rsp + 0x44]                 
  000140730523: sub      ecx, dword ptr [rsp + 0x40]                 
  000140730527: mov      dword ptr [rbp - 0x80], eax                 
  00014073052a: movzx    eax, byte ptr [rdi + 0xb8]                  
  000140730531: shr      al, 6                                       
  000140730534: mov      dword ptr [rsp + 0x50], ecx                 
  000140730538: test     al, 1                                       
  00014073053a: je       0x140730551                                 
  00014073053c: lea      rcx, [rdi + 0x98]                           
  000140730543: call     0x14054de10                                   ; FUN_14054de10 (103B)
  000140730548: test     rax, rax                                    
  00014073054b: jne      0x1407305b8                                 
  00014073054d: mov      ecx, dword ptr [rsp + 0x50]                 
  000140730551: mov      r8d, dword ptr [rbp - 0x80]                 
  000140730555: sub      ecx, ebx                                    
  000140730557: movsxd   rdx, ecx                                    
  00014073055a: mov      eax, r8d                                    
  00014073055d: sub      eax, esi                                    
  00014073055f: movsxd   rdi, r14d                                   
  000140730562: imul     rdx, rdx                                    
  000140730566: imul     rdi, rdi                                    
  00014073056a: movsxd   rcx, eax                                    
  00014073056d: imul     rcx, rcx                                    
  000140730571: add      rcx, rdx                                    
  000140730574: cmp      rcx, rdi                                    
  000140730577: jae      0x1407305bc                                 
  000140730579: mov      r13, qword ptr [rbp + 0x2100]               
  000140730580: sub      esi, dword ptr [r13 + 0x80]                 
  000140730587: sub      ebx, dword ptr [r13 + 0x7c]                 
  00014073058b: movsxd   rcx, esi                                    
  00014073058e: mov      esi, dword ptr [rbp + 0x2118]               
  000140730594: imul     rcx, rcx                                    
  000140730598: movsxd   rax, ebx                                    
  00014073059b: imul     rax, rax                                    
  00014073059f: add      rax, rcx                                    
  0001407305a2: cmp      rax, rdi                                    
  0001407305a5: jae      0x1407305b1                                 
  0001407305a7: add      r14d, r14d                                  
  0001407305aa: add      dword ptr [r13 + 0xf8], r14d                
  0001407305b1: xor      ebx, ebx                                    
  0001407305b3: jmp      0x14073027d                                 
  0001407305b8: mov      r8d, dword ptr [rbp - 0x80]                 
  0001407305bc: mov      rcx, qword ptr [rbp - 0x68]                 
  0001407305c0: imul     rcx, rcx                                    
  0001407305c4: movsxd   rax, esi                                    
  0001407305c7: imul     rax, rax                                    
  0001407305cb: lea      rsi, [rcx + rax]                            
  0001407305cf: movsxd   rcx, dword ptr [rsp + 0x50]                 
  0001407305d4: imul     rcx, rcx                                    
  0001407305d8: movsxd   rax, r8d                                    
  0001407305db: imul     rax, rax                                    
  0001407305df: add      rcx, rax                                    
  0001407305e2: cmp      rcx, rsi                                    
  0001407305e5: jb       0x140730275                                 
  0001407305eb: mov      rbx, qword ptr [rbp + 0x2110]               
  0001407305f2: test     rbx, rbx                                    
  0001407305f5: je       0x140730638                                 
  0001407305f7: cmp      dword ptr [rbp - 0x30], 0                   
  0001407305fb: jbe      0x140730638                                 
  0001407305fd: test     byte ptr [rbx + 0x31], 2                    
  000140730601: je       0x140730638                                 
  000140730603: lea      rdx, [rbp + 8]                              
  000140730607: mov      rcx, r13                                    
  00014073060a: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073060f: mov      rcx, rsi                                    
  000140730612: mov      edi, dword ptr [rax]                        
  000140730614: call     0x1401d7160                                   ; FUN_1401d7160 (345B)
  000140730619: sub      eax, edi                                    
  00014073061b: test     eax, eax                                    
  00014073061d: jle      0x140730638                                 
  00014073061f: mov      r8, qword ptr [rbp + 0x2100]                
  000140730626: mov      edx, eax                                    
  000140730628: mov      rcx, rbx                                    
  00014073062b: call     0x14057ad80                                   ; FUN_14057ad80 (34B)
  000140730630: test     al, al                                      
  000140730632: jne      0x140730275                                 
  000140730638: mov      rcx, qword ptr [rbp + 0x2100]               
  00014073063f: mov      rdx, r13                                    
  000140730642: dec      dword ptr [rsp + 0x78]                      
  000140730646: call     0x140731e90                                   ; FUN_140731e90 (800B)
  00014073064b: test     al, al                                      
  00014073064d: je       0x14073065d                                 
  00014073064f: cmp      byte ptr [r13 + 0x93], 9                    
  000140730657: je       0x140730275                                 
  00014073065d: mov      rcx, qword ptr [rbp + 0x2100]               
  000140730664: lea      rax, [rsp + 0x60]                           
  000140730669: xor      ebx, ebx                                    
  00014073066b: mov      qword ptr [rsp + 0x20], rax                 
  000140730670: lea      r9, [rsp + 0x70]                            
  000140730675: mov      qword ptr [rsp + 0x60], rbx                 
  00014073067a: mov      r8d, r15d                                   
  00014073067d: mov      rdx, r13                                    
  000140730680: call     0x14072f210                                   ; FUN_14072f210 (1256B)
  000140730685: movsxd   rdi, dword ptr [rsp + 0x64]                 
  00014073068a: movsxd   rsi, dword ptr [rsp + 0x60]                 
  00014073068f: mov      eax, edi                                    
  000140730691: or       eax, esi                                    
  000140730693: mov      qword ptr [rsp + 0x68], rbx                 
  000140730698: je       0x140730858                                 
  00014073069e: movsxd   r10, dword ptr [r13 + 0x7c]                 
  0001407306a2: movsxd   r9, dword ptr [r13 + 0x80]                  
  0001407306a9: mov      eax, r10d                                   
  0001407306ac: or       eax, r9d                                    
  0001407306af: je       0x140730858                                 
  0001407306b5: cmp      dword ptr [rbp - 0x30], ebx                 
  0001407306b8: jne      0x140730858                                 
  0001407306be: mov      ecx, dword ptr [rsp + 0x30]                 
  0001407306c2: sub      ecx, dword ptr [rsp + 0x38]                 
  0001407306c6: mov      eax, dword ptr [rsp + 0x34]                 
  0001407306ca: sub      eax, dword ptr [rsp + 0x3c]                 
  0001407306ce: movsxd   rdx, ecx                                    
  0001407306d1: mov      dword ptr [rsp + 0x58], ecx                 
  0001407306d5: mov      rcx, r10                                    
  0001407306d8: movsxd   r8, eax                                     
  0001407306db: imul     rcx, r8                                     
  0001407306df: imul     r8, rsi                                     
  0001407306e3: mov      dword ptr [rsp + 0x5c], eax                 
  0001407306e7: mov      rax, r9                                     
  0001407306ea: imul     rax, rdx                                    
  0001407306ee: imul     rdx, rdi                                    
  0001407306f2: sar      rcx, 0xc                                    
  0001407306f6: sar      r8, 0xc                                     
  0001407306fa: sar      rax, 0xc                                    
  0001407306fe: sub      ecx, eax                                    
  000140730700: sar      rdx, 0xc                                    
  000140730704: sub      r8d, edx                                    
  000140730707: xor      ecx, r8d                                    
  00014073070a: sar      ecx, 0x1f                                   
  00014073070d: test     ecx, 0xfffffffe                             
  000140730713: jne      0x140730858                                 
  000140730719: lea      rcx, [rsp + 0x58]                           
  00014073071e: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  000140730723: movsxd   rax, dword ptr [rsp + 0x58]                 
  000140730728: movsxd   rcx, dword ptr [rsp + 0x5c]                 
  00014073072d: mov      r8, rax                                     
  000140730730: add      eax, eax                                    
  000140730732: mov      rdx, rcx                                    
  000140730735: imul     rdx, rdi                                    
  000140730739: imul     r8, rsi                                     
  00014073073d: sar      rdx, 0xc                                    
  000140730741: sar      r8, 0xc                                     
  000140730745: add      r8d, edx                                    
  000140730748: movsxd   rdx, eax                                    
  00014073074b: lea      eax, [rcx + rcx]                            
  00014073074e: movsxd   r9, r8d                                     
  000140730751: mov      rcx, qword ptr [rbp + 0x2100]               
  000140730758: cdqe                                                 
  00014073075a: imul     rax, r9                                     
  00014073075e: imul     rdx, r9                                     
  000140730762: sar      rax, 0xc                                    
  000140730766: sub      eax, edi                                    
  000140730768: mov      dword ptr [rbp - 0x5c], eax                 
  00014073076b: sar      rdx, 0xc                                    
  00014073076f: sub      edx, esi                                    
  000140730771: mov      dword ptr [rbp - 0x60], edx                 
  000140730774: lea      rdx, [rbp + 0xc]                            
  000140730778: mov      rax, qword ptr [rbp - 0x60]                 
  00014073077c: mov      qword ptr [rsp + 0x60], rax                 
  000140730781: call     0x14057c630                                   ; FUN_14057c630 (239B)
  000140730786: lea      rdx, [rbp + 0x10]                           
  00014073078a: mov      rcx, r13                                    
  00014073078d: mov      edi, dword ptr [rax]                        
  00014073078f: call     0x14057c630                                   ; FUN_14057c630 (239B)
  000140730794: mov      r8d, dword ptr [rbp - 0x30]                 
  000140730798: mov      edx, ebx                                    
  00014073079a: mov      ecx, dword ptr [rax]                        
  00014073079c: add      ecx, edi                                    
  00014073079e: shl      ecx, 2                                      
  0001407307a1: mov      dword ptr [rsp + 0x6c], ecx                 
  0001407307a5: mov      rax, qword ptr [rsp + 0x68]                 
  0001407307aa: mov      qword ptr [rsp + 0x50], rax                 
  0001407307af: test     r8d, r8d                                    
  0001407307b2: je       0x140730826                                 
  0001407307b4: mov      r9d, dword ptr [rsp + 0x54]                 
  0001407307b9: lea      r10d, [rbx + 1]                             
  0001407307bd: mov      r11d, eax                                   
  0001407307c0: mov      eax, edx                                    
  0001407307c2: lea      rdi, [rbp - 0x2c]                           
  0001407307c6: mov      ecx, dword ptr [rdi + rax*8]                
  0001407307c9: lea      rdi, [rdi + rax*8]                          
  0001407307cd: cmp      r11d, ecx                                   
  0001407307d0: jge      0x1407307dc                                 
  0001407307d2: cmp      r9d, ecx                                    
  0001407307d5: jl       0x140730817                                 
  0001407307d7: mov      eax, dword ptr [rdi + 4]                    
  0001407307da: jmp      0x1407307e7                                 
  0001407307dc: mov      eax, dword ptr [rdi + 4]                    
  0001407307df: cmp      eax, r11d                                   
  0001407307e2: jl       0x140730817                                 
  0001407307e4: mov      r11d, ecx                                   
  0001407307e7: cmp      r9d, eax                                    
  0001407307ea: cmovl    r9d, eax                                    
  0001407307ee: dec      r8d                                         
  0001407307f1: mov      dword ptr [rsp + 0x54], r9d                 
  0001407307f6: cmp      edx, r8d                                    
  0001407307f9: jae      0x14073080e                                 
  0001407307fb: mov      ecx, r8d                                    
  0001407307fe: mov      eax, r10d                                   
  000140730801: lea      rsi, [rbp - 0x2c]                           
  000140730805: sub      ecx, edx                                    
  000140730807: lea      rsi, [rsi + rax*8]                          
  00014073080b: rep movsq qword ptr [rdi], qword ptr [rsi]            
  00014073080e: dec      edx                                         
  000140730810: mov      dword ptr [rbp - 0x30], r8d                 
  000140730814: dec      r10d                                        
  000140730817: inc      edx                                         
  000140730819: inc      r10d                                        
  00014073081c: cmp      edx, r8d                                    
  00014073081f: jb       0x1407307c0                                 
  000140730821: mov      dword ptr [rsp + 0x50], r11d                
  000140730826: mov      edi, dword ptr [rsp + 0x64]                 
  00014073082a: lea      ecx, [r8 + 1]                               
  00014073082e: mov      esi, dword ptr [rsp + 0x60]                 
  000140730832: cmp      ecx, 4                                      
  000140730835: ja       0x140730858                                 
  000140730837: mov      dword ptr [rbp - 0x30], ecx                 
  00014073083a: lea      rdx, [rbp - 0x2c]                           
  00014073083e: mov      eax, r8d                                    
  000140730841: cmp      r8d, 4                                      
  000140730845: mov      rcx, rbx                                    
  000140730848: lea      rdx, [rdx + rax*8]                          
  00014073084c: mov      rax, qword ptr [rsp + 0x50]                 
  000140730851: cmovb    rcx, rdx                                    
  000140730855: mov      qword ptr [rcx], rax                        
  000140730858: mov      rdx, r13                                    
  00014073085b: lea      rax, [rsp + 0x68]                           
  000140730860: mov      r13, qword ptr [rbp + 0x2100]               
  000140730867: lea      r9, [rsp + 0x70]                            
  00014073086c: mov      rcx, r13                                    
  00014073086f: mov      qword ptr [rsp + 0x20], rax                 
  000140730874: mov      r8d, r15d                                   
  000140730877: call     0x14072f700                                   ; FUN_14072f700 (1052B)
  00014073087c: test     al, al                                      
  00014073087e: je       0x140730b16                                 
  000140730884: mov      eax, dword ptr [rsp + 0x74]                 
  000140730888: movsxd   r8, dword ptr [rsp + 0x70]                  
  00014073088d: neg      eax                                         
  00014073088f: movsxd   rcx, r14d                                   
  000140730892: imul     r8, rcx                                     
  000140730896: movsxd   rdx, eax                                    
  000140730899: imul     rdx, rcx                                    
  00014073089d: sar      r8, 0xc                                     
  0001407308a1: sar      rdx, 0xc                                    
  0001407308a5: mov      qword ptr [rsp + 0x50], rdx                 
  0001407308aa: mov      qword ptr [rbp - 0x80], r8                  
  0001407308ae: cmp      dword ptr [rsp + 0x6c], ebx                 
  0001407308b2: jle      0x140730a6e                                 
  0001407308b8: movzx    ecx, byte ptr [r13 + 0x32]                  
  0001407308bd: mov      eax, 0x10                                   
  0001407308c2: and      cl, 4                                       
  0001407308c5: test     byte ptr [r13 + 0x31], 0x30                 
  0001407308ca: je       0x1407308f6                                 
  0001407308cc: test     cl, cl                                      
  0001407308ce: mov      ecx, 8                                      
  0001407308d3: cmove    eax, ecx                                    
  0001407308d6: mov      rax, qword ptr [rax + r13]                  
  0001407308da: mov      rcx, rax                                    
  0001407308dd: shl      rax, 5                                      
  0001407308e1: shr      rcx, 0x3b                                   
  0001407308e5: mov      rax, qword ptr [rax + 0x18]                 
  0001407308e9: mov      r9, qword ptr [rax + rcx*8]                 
  0001407308ed: add      r9, 0x25c                                   
  0001407308f4: jmp      0x14073091f                                 
  0001407308f6: test     cl, cl                                      
  0001407308f8: mov      ecx, 8                                      
  0001407308fd: cmove    rax, rcx                                    
  000140730901: mov      rax, qword ptr [rax + r13]                  
  000140730905: mov      rcx, rax                                    
  000140730908: shl      rax, 5                                      
  00014073090c: shr      rcx, 0x3b                                   
  000140730910: mov      rax, qword ptr [rax + 0x18]                 
  000140730914: mov      r9, qword ptr [rax + rcx*8]                 
  000140730918: add      r9, 0x258                                   
  00014073091f: mov      ecx, dword ptr [rsp + 0x30]                 
  000140730923: add      ecx, edx                                    
  000140730925: lea      rdx, [rbp - 0x58]                           
  000140730929: mov      dword ptr [rbp - 0x58], ecx                 
  00014073092c: mov      ecx, dword ptr [rsp + 0x34]                 
  000140730930: add      ecx, r8d                                    
  000140730933: mov      r8, r9                                      
  000140730936: mov      dword ptr [rbp - 0x54], ecx                 
  000140730939: lea      rcx, [rbp + 0x90]                           
  000140730940: call     0x1407947d0                                   ; FUN_1407947d0 (158B)
  000140730945: test     al, al                                      
  000140730947: je       0x140730a6e                                 
  00014073094d: mov      r10, qword ptr [rbp + 0x2110]               
  000140730954: test     r10, r10                                    
  000140730957: je       0x1407309fb                                 
  00014073095d: test     byte ptr [r10 + 0x31], 2                    
  000140730962: je       0x1407309fb                                 
  000140730968: movzx    ecx, byte ptr [r13 + 0x32]                  
  00014073096d: mov      eax, 0x10                                   
  000140730972: and      cl, 4                                       
  000140730975: test     byte ptr [r13 + 0x31], 0x30                 
  00014073097a: je       0x1407309a6                                 
  00014073097c: test     cl, cl                                      
  00014073097e: mov      ecx, 8                                      
  000140730983: cmove    eax, ecx                                    
  000140730986: mov      rax, qword ptr [rax + r13]                  
  00014073098a: mov      rcx, rax                                    
  00014073098d: shl      rax, 5                                      
  000140730991: shr      rcx, 0x3b                                   
  000140730995: mov      rax, qword ptr [rax + 0x18]                 
  000140730999: mov      rdx, qword ptr [rax + rcx*8]                
  00014073099d: add      rdx, 0x25c                                  
  0001407309a4: jmp      0x1407309cf                                 
  0001407309a6: test     cl, cl                                      
  0001407309a8: mov      ecx, 8                                      
  0001407309ad: cmove    rax, rcx                                    
  0001407309b1: mov      rax, qword ptr [rax + r13]                  
  0001407309b5: mov      rcx, rax                                    
  0001407309b8: shl      rax, 5                                      
  0001407309bc: shr      rcx, 0x3b                                   
  0001407309c0: mov      rax, qword ptr [rax + 0x18]                 
  0001407309c4: mov      rdx, qword ptr [rax + rcx*8]                
  0001407309c8: add      rdx, 0x258                                  
  0001407309cf: mov      r9d, dword ptr [rdx]                        
  0001407309d2: lea      r8, [rbp - 0x50]                            
  0001407309d6: mov      rcx, qword ptr [rsp + 0x50]                 
  0001407309db: mov      edx, ebx                                    
  0001407309dd: add      ecx, dword ptr [rsp + 0x30]                 
  0001407309e1: mov      dword ptr [rbp - 0x50], ecx                 
  0001407309e4: mov      rcx, qword ptr [rbp - 0x80]                 
  0001407309e8: add      ecx, dword ptr [rsp + 0x34]                 
  0001407309ec: mov      dword ptr [rbp - 0x4c], ecx                 
  0001407309ef: mov      rcx, r10                                    
  0001407309f2: call     0x14057a9d0                                   ; FUN_14057a9d0 (41B)
  0001407309f7: test     al, al                                      
  0001407309f9: jne      0x140730a6e                                 
  0001407309fb: movzx    ecx, byte ptr [r13 + 0x32]                  
  000140730a00: mov      eax, 0x10                                   
  000140730a05: and      cl, 4                                       
  000140730a08: test     byte ptr [r13 + 0x31], 0x30                 
  000140730a0d: je       0x140730a39                                 
  000140730a0f: test     cl, cl                                      
  000140730a11: mov      ecx, 8                                      
  000140730a16: cmove    eax, ecx                                    
  000140730a19: mov      rax, qword ptr [rax + r13]                  
  000140730a1d: mov      rcx, rax                                    
  000140730a20: shl      rax, 5                                      
  000140730a24: shr      rcx, 0x3b                                   
  000140730a28: mov      rax, qword ptr [rax + 0x18]                 
  000140730a2c: mov      rdx, qword ptr [rax + rcx*8]                
  000140730a30: add      rdx, 0x25c                                  
  000140730a37: jmp      0x140730a62                                 
  000140730a39: test     cl, cl                                      
  000140730a3b: mov      ecx, 8                                      
  000140730a40: cmove    rax, rcx                                    
  000140730a44: mov      rax, qword ptr [rax + r13]                  
  000140730a48: mov      rcx, rax                                    
  000140730a4b: shl      rax, 5                                      
  000140730a4f: shr      rcx, 0x3b                                   
  000140730a53: mov      rax, qword ptr [rax + 0x18]                 
  000140730a57: mov      rdx, qword ptr [rax + rcx*8]                
  000140730a5b: add      rdx, 0x258                                  
  000140730a62: mov      ecx, dword ptr [rdx]                        
  000140730a64: add      ecx, r14d                                   
  000140730a67: shl      ecx, 2                                      
  000140730a6a: mov      dword ptr [rsp + 0x6c], ecx                 
  000140730a6e: cmp      dword ptr [rsp + 0x68], ebx                 
  000140730a72: jge      0x140730b08                                 
  000140730a78: mov      rcx, r13                                    
  000140730a7b: call     0x1406923b0                                 
  000140730a80: mov      ecx, dword ptr [rsp + 0x30]                 
  000140730a84: lea      rdx, [rbp - 0x48]                           
  000140730a88: sub      ecx, dword ptr [rsp + 0x50]                 
  000140730a8c: mov      r8, rax                                     
  000140730a8f: mov      dword ptr [rbp - 0x48], ecx                 
  000140730a92: mov      ecx, dword ptr [rsp + 0x34]                 
  000140730a96: sub      ecx, dword ptr [rbp - 0x80]                 
  000140730a99: mov      dword ptr [rbp - 0x44], ecx                 
  000140730a9c: lea      rcx, [rbp + 0x90]                           
  000140730aa3: call     0x1407947d0                                   ; FUN_1407947d0 (158B)
  000140730aa8: test     al, al                                      
  000140730aaa: je       0x140730b08                                 
  000140730aac: mov      rax, qword ptr [rbp + 0x2110]               
  000140730ab3: test     rax, rax                                    
  000140730ab6: je       0x140730af4                                 
  000140730ab8: test     byte ptr [rax + 0x31], 2                    
  000140730abc: je       0x140730af4                                 
  000140730abe: mov      rcx, r13                                    
  000140730ac1: call     0x1406923b0                                 
  000140730ac6: mov      rcx, qword ptr [rbp + 0x2110]               
  000140730acd: lea      r8, [rbp - 0x40]                            
  000140730ad1: mov      edx, ebx                                    
  000140730ad3: mov      r9d, dword ptr [rax]                        
  000140730ad6: mov      eax, dword ptr [rsp + 0x30]                 
  000140730ada: sub      eax, dword ptr [rsp + 0x50]                 
  000140730ade: mov      dword ptr [rbp - 0x40], eax                 
  000140730ae1: mov      eax, dword ptr [rsp + 0x34]                 
  000140730ae5: sub      eax, dword ptr [rbp - 0x80]                 
  000140730ae8: mov      dword ptr [rbp - 0x3c], eax                 
  000140730aeb: call     0x14057a9d0                                   ; FUN_14057a9d0 (41B)
  000140730af0: test     al, al                                      
  000140730af2: jne      0x140730b08                                 
  000140730af4: mov      rcx, r13                                    
  000140730af7: call     0x1406923b0                                 
  000140730afc: mov      ecx, dword ptr [rax]                        
  000140730afe: add      ecx, r14d                                   
  000140730b01: imul     eax, ecx, -4                                
  000140730b04: mov      dword ptr [rsp + 0x68], eax                 
  000140730b08: mov      rdx, qword ptr [rsp + 0x68]                 
  000140730b0d: lea      rcx, [rbp - 0x30]                           
  000140730b11: call     0x14072e550                                   ; FUN_14072e550 (38B)
  000140730b16: mov      eax, edi                                    
  000140730b18: or       eax, esi                                    
  000140730b1a: je       0x140730277                                 
  000140730b20: mov      r14, qword ptr [rbp - 0x38]                 
  000140730b24: mov      r9, qword ptr [rbp + 0x2108]                
  000140730b2b: movsxd   rax, esi                                    
  000140730b2e: movsxd   rcx, edi                                    
  000140730b31: test     r14d, r14d                                  
  000140730b34: jne      0x140730b6f                                 
  000140730b36: add      dword ptr [r9], esi                         
  000140730b39: add      dword ptr [r9 + 4], edi                     
  000140730b3d: movsxd   r14, dword ptr [r13 + 0x80]                 
  000140730b44: imul     r14, rax                                    
  000140730b48: movsxd   rax, dword ptr [r13 + 0x7c]                 
  000140730b4c: sar      r14, 0xc                                    
  000140730b50: imul     rcx, rax                                    
  000140730b54: sar      rcx, 0xc                                    
  000140730b58: sub      r14d, ecx                                   
  000140730b5b: sar      r14d, 0x1f                                  
  000140730b5f: and      r14d, 0xfffffffe                            
  000140730b63: inc      r14d                                        
  000140730b66: mov      qword ptr [rbp - 0x38], r14                 
  000140730b6a: jmp      0x140730277                                 
  000140730b6f: movsxd   rdx, dword ptr [r13 + 0x80]                 
  000140730b76: mov      r8d, dword ptr [r9]                         
  000140730b79: imul     rdx, rax                                    
  000140730b7d: movsxd   rax, dword ptr [r13 + 0x7c]                 
  000140730b81: sar      rdx, 0xc                                    
  000140730b85: imul     rcx, rax                                    
  000140730b89: sar      rcx, 0xc                                    
  000140730b8d: sub      edx, ecx                                    
  000140730b8f: sar      edx, 0x1f                                   
  000140730b92: and      edx, 0xfffffffe                             
  000140730b95: inc      edx                                         
  000140730b97: cmp      edx, r14d                                   
  000140730b9a: je       0x140730bab                                 
  000140730b9c: sub      r8d, esi                                    
  000140730b9f: mov      dword ptr [r9], r8d                         
  000140730ba2: sub      dword ptr [r9 + 4], edi                     
  000140730ba6: jmp      0x140730277                                 
  000140730bab: lea      eax, [rsi + r8]                             
  000140730baf: mov      dword ptr [r9], eax                         
  000140730bb2: add      dword ptr [r9 + 4], edi                     
  000140730bb6: jmp      0x140730277                                 
  000140730bbb: mov      eax, dword ptr [rsp + 0x74]                 
  000140730bbf: mov      dil, 1                                      
  000140730bc2: neg      eax                                         
  000140730bc4: movsxd   rdx, ebx                                    
  000140730bc7: cdqe                                                 
  000140730bc9: imul     rax, rdx                                    
  000140730bcd: sar      rax, 0xc                                    
  000140730bd1: cdqe                                                 
  000140730bd3: imul     rax, r15                                    
  000140730bd7: sar      rax, 0xc                                    
  000140730bdb: mov      dword ptr [rbp + 0x2100], eax               
  000140730be1: movsxd   rax, dword ptr [rsp + 0x70]                 
  000140730be6: imul     rax, rdx                                    
  000140730bea: sar      rax, 0xc                                    
  000140730bee: movsxd   rcx, eax                                    
  000140730bf1: imul     rcx, r15                                    
  000140730bf5: sar      rcx, 0xc                                    
  000140730bf9: mov      dword ptr [rbp + 0x2104], ecx               
  000140730bff: mov      rax, qword ptr [rbp + 0x2100]               
  000140730c06: mov      qword ptr [r14], rax                        
  000140730c09: lea      rcx, [rbp + 0x30]                           
  000140730c0d: call     0x1405937f0                                   ; FUN_1405937f0 (80B)
  000140730c12: mov      r15, qword ptr [rsp + 0x21b8]               
  000140730c1a: movzx    eax, dil                                    
  000140730c1e: mov      rbx, qword ptr [rsp + 0x21c0]               
  000140730c26: add      rsp, 0x21c8                                 
  000140730c2d: pop      r14                                         
  000140730c2f: pop      r13                                         
  000140730c31: pop      r12                                         
  000140730c33: pop      rdi                                         
  000140730c34: pop      rsi                                         
  000140730c35: pop      rbp                                         
  000140730c36: ret                                                  

=== FUN_140730f9c @ 0x140730f9c [0x140730f9c..0x140731a8c, total=2800B, showing=2800B] ===
  000140730f9c: mov      qword ptr [r11 - 0x38], r13                 
  000140730fa0: xor      r13d, r13d                                  
  000140730fa3: shr      al, 5                                       
  000140730fa6: mov      ebx, r13d                                   
  000140730fa9: mov      qword ptr [r11 - 0x40], r15                 
  000140730fad: mov      r15d, r13d                                  
  000140730fb0: mov      dword ptr [rsp + 0x58], ebx                 
  000140730fb4: mov      r12d, r13d                                  
  000140730fb7: mov      dword ptr [rsp + 0x28], edx                 
  000140730fbb: mov      edi, r13d                                   
  000140730fbe: mov      dword ptr [rsp + 0x5c], r13d                
  000140730fc3: mov      dword ptr [rsp + 0x50], r13d                
  000140730fc8: test     al, 1                                       
  000140730fca: je       0x140730fec                                 
  000140730fcc: lea      rcx, [r14 + 0x98]                           
  000140730fd3: movzx    eax, byte ptr [rcx + 0x20]                  
  000140730fd7: shr      al, 6                                       
  000140730fda: test     al, 1                                       
  000140730fdc: je       0x140730fec                                 
  000140730fde: call     0x14054de10                                   ; FUN_14054de10 (103B)
  000140730fe3: test     rax, rax                                    
  000140730fe6: je       0x140730fec                                 
  000140730fe8: mov      al, 1                                       
  000140730fea: jmp      0x140730fee                                 
  000140730fec: xor      al, al                                      
  000140730fee: mov      rcx, qword ptr [r14 + 0x20]                 
  000140730ff2: mov      byte ptr [rbp + 0x50], al                   
  000140730ff5: test     rcx, rcx                                    
  000140730ff8: je       0x140731009                                 
  000140730ffa: mov      rcx, qword ptr [rcx]                        
  000140730ffd: and      rcx, 0xfffffffffffffffe                     
  000140731001: je       0x140731009                                 
  000140731003: add      rcx, -8                                     
  000140731007: jmp      0x14073100c                                 
  000140731009: mov      rcx, r13                                    
  00014073100c: test     al, al                                      
  00014073100e: jne      0x140731024                                 
  000140731010: test     rcx, rcx                                    
  000140731013: je       0x14073101f                                 
  000140731015: mov      rax, qword ptr [rcx]                        
  000140731018: call     qword ptr [rax]                             
  00014073101a: cmp      eax, 0x16                                   
  00014073101d: jne      0x140731024                                 
  00014073101f: mov      byte ptr [rbp + 0x58], bl                   
  000140731022: jmp      0x140731028                                 
  000140731024: mov      byte ptr [rbp + 0x58], 1                    
  000140731028: lea      rdx, [rsp + 0x2c]                           
  00014073102d: mov      rcx, r14                                    
  000140731030: call     0x14057c630                                   ; FUN_14057c630 (239B)
  000140731035: lea      r8, [rip - 0x73103c]                          ; 0x140000000 
  00014073103c: mov      esi, dword ptr [rax]                        
  00014073103e: mov      eax, dword ptr [rip + 0x385e45c]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140731044: mov      qword ptr [rsp + 0x20], r13                 
  000140731049: lea      r13, [r14 + 0x110]                          
  000140731050: cmp      eax, 0xf                                    
  000140731053: ja       0x140731169                                 
  000140731059: mov      ecx, dword ptr [r8 + rax*4 + 0x731c40]      
  000140731061: add      rcx, r8                                     
  000140731064: jmp      rcx                                         
  000140731066: mov      rdx, r13                                    
  000140731069: lea      rcx, [rsp + 0x20]                           
  00014073106e: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140731078: mov      rdx, r13                                    
  00014073107b: lea      rcx, [rsp + 0x20]                           
  000140731080: ... [16-way coord transform switch -> 0x1401adf20] ...
  00014073108a: mov      rdx, r13                                    
  00014073108d: lea      rcx, [rsp + 0x20]                           
  000140731092: ... [16-way coord transform switch -> 0x1401adfd0] ...
  00014073109c: mov      rdx, r13                                    
  00014073109f: lea      rcx, [rsp + 0x20]                           
  0001407310a4: ... [16-way coord transform switch -> 0x1401ae090] ...
  0001407310ae: mov      rdx, r13                                    
  0001407310b1: lea      rcx, [rsp + 0x20]                           
  0001407310b6: ... [16-way coord transform switch -> 0x1401ae140] ...
  0001407310c0: mov      rdx, r13                                    
  0001407310c3: lea      rcx, [rsp + 0x20]                           
  0001407310c8: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  0001407310d2: mov      rdx, r13                                    
  0001407310d5: lea      rcx, [rsp + 0x20]                           
  0001407310da: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  0001407310e4: mov      rdx, r13                                    
  0001407310e7: lea      rcx, [rsp + 0x20]                           
  0001407310ec: ... [16-way coord transform switch -> 0x1401ae360] ...
  0001407310f3: mov      rdx, r13                                    
  0001407310f6: lea      rcx, [rsp + 0x20]                           
  0001407310fb: ... [16-way coord transform switch -> 0x1401ae420] ...
  000140731102: mov      rdx, r13                                    
  000140731105: lea      rcx, [rsp + 0x20]                           
  00014073110a: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  000140731111: mov      rdx, r13                                    
  000140731114: lea      rcx, [rsp + 0x20]                           
  000140731119: ... [16-way coord transform switch -> 0x1401ae590] ...
  000140731120: mov      rdx, r13                                    
  000140731123: lea      rcx, [rsp + 0x20]                           
  000140731128: ... [16-way coord transform switch -> 0x1401ae630] ...
  00014073112f: mov      rdx, r13                                    
  000140731132: lea      rcx, [rsp + 0x20]                           
  000140731137: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  00014073113e: mov      rdx, r13                                    
  000140731141: lea      rcx, [rsp + 0x20]                           
  000140731146: ... [16-way coord transform switch -> 0x1401ae780] ...
  00014073114d: mov      rdx, r13                                    
  000140731150: lea      rcx, [rsp + 0x20]                           
  000140731155: ... [16-way coord transform switch -> 0x1401ae830] ...
  00014073115c: mov      rdx, r13                                    
  00014073115f: lea      rcx, [rsp + 0x20]                           
  000140731164: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  000140731169: mov      r8d, esi                                    
  00014073116c: lea      rdx, [rsp + 0x20]                           
  000140731171: lea      rcx, [rbp - 0x70]                           
  000140731175: call     0x1405934a0                                   ; FUN_1405934a0 (205B)
  00014073117a: mov      rdx, r14                                    
  00014073117d: lea      rcx, [rbp - 0x70]                           
  000140731181: call     0x140593cc0                                 
  000140731186: mov      eax, dword ptr [rbp - 0x40]                 
  000140731189: or       dword ptr [rbp - 0x44], 0x50000000          
  000140731190: btr      eax, 0x1e                                   
  000140731194: bts      eax, 0x1c                                   
  000140731198: mov      byte ptr [rbp - 0x2c], 1                    
  00014073119c: mov      dword ptr [rbp - 0x40], eax                 
  00014073119f: cmp      byte ptr [rbp + 0x50], bl                   
  0001407311a2: je       0x1407311ce                                 
  0001407311a4: movzx    eax, byte ptr [r14 + 0xb8]                  
  0001407311ac: shr      al, 6                                       
  0001407311af: test     al, 1                                       
  0001407311b1: je       0x1407311bc                                 
  0001407311b3: mov      eax, dword ptr [r14 + 0x98]                 
  0001407311ba: jmp      0x1407311be                                 
  0001407311bc: xor      eax, eax                                    
  0001407311be: lea      rdx, [rbp + 0x50]                           
  0001407311c2: mov      dword ptr [rbp + 0x50], eax                 
  0001407311c5: lea      rcx, [rbp - 0x70]                           
  0001407311c9: call     0x140593c60                                 
  0001407311ce: xor      edx, edx                                    
  0001407311d0: lea      rcx, [rbp - 0x70]                           
  0001407311d4: call     0x140594bd0                                   ; FUN_140594bd0 (28B)
  0001407311d9: mov      eax, dword ptr [rip + 0x385e2c1]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001407311df: lea      rsi, [rip - 0x7311e6]                         ; 0x140000000 
  0001407311e6: mov      qword ptr [rsp + 0x38], rbx                 
  0001407311eb: cmp      eax, 0xf                                    
  0001407311ee: ja       0x140731303                                 
  0001407311f4: mov      ecx, dword ptr [rsi + rax*4 + 0x731c80]     
  0001407311fb: add      rcx, rsi                                    
  0001407311fe: jmp      rcx                                         
  000140731200: mov      rdx, r13                                    
  000140731203: lea      rcx, [rsp + 0x38]                           
  000140731208: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140731212: mov      rdx, r13                                    
  000140731215: lea      rcx, [rsp + 0x38]                           
  00014073121a: ... [16-way coord transform switch -> 0x1401adf20] ...
  000140731224: mov      rdx, r13                                    
  000140731227: lea      rcx, [rsp + 0x38]                           
  00014073122c: ... [16-way coord transform switch -> 0x1401adfd0] ...
  000140731236: mov      rdx, r13                                    
  000140731239: lea      rcx, [rsp + 0x38]                           
  00014073123e: ... [16-way coord transform switch -> 0x1401ae090] ...
  000140731248: mov      rdx, r13                                    
  00014073124b: lea      rcx, [rsp + 0x38]                           
  000140731250: ... [16-way coord transform switch -> 0x1401ae140] ...
  00014073125a: mov      rdx, r13                                    
  00014073125d: lea      rcx, [rsp + 0x38]                           
  000140731262: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  00014073126c: mov      rdx, r13                                    
  00014073126f: lea      rcx, [rsp + 0x38]                           
  000140731274: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  00014073127e: mov      rdx, r13                                    
  000140731281: lea      rcx, [rsp + 0x38]                           
  000140731286: ... [16-way coord transform switch -> 0x1401ae360] ...
  00014073128d: mov      rdx, r13                                    
  000140731290: lea      rcx, [rsp + 0x38]                           
  000140731295: ... [16-way coord transform switch -> 0x1401ae420] ...
  00014073129c: mov      rdx, r13                                    
  00014073129f: lea      rcx, [rsp + 0x38]                           
  0001407312a4: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  0001407312ab: mov      rdx, r13                                    
  0001407312ae: lea      rcx, [rsp + 0x38]                           
  0001407312b3: ... [16-way coord transform switch -> 0x1401ae590] ...
  0001407312ba: mov      rdx, r13                                    
  0001407312bd: lea      rcx, [rsp + 0x38]                           
  0001407312c2: ... [16-way coord transform switch -> 0x1401ae630] ...
  0001407312c9: mov      rdx, r13                                    
  0001407312cc: lea      rcx, [rsp + 0x38]                           
  0001407312d1: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  0001407312d8: mov      rdx, r13                                    
  0001407312db: lea      rcx, [rsp + 0x38]                           
  0001407312e0: ... [16-way coord transform switch -> 0x1401ae780] ...
  0001407312e7: mov      rdx, r13                                    
  0001407312ea: lea      rcx, [rsp + 0x38]                           
  0001407312ef: ... [16-way coord transform switch -> 0x1401ae830] ...
  0001407312f6: mov      rdx, r13                                    
  0001407312f9: lea      rcx, [rsp + 0x38]                           
  0001407312fe: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  000140731303: mov      eax, dword ptr [rip + 0x385e197]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140731309: lea      rdx, [r14 + 0xc0]                           
  000140731310: mov      qword ptr [rsp + 0x40], rbx                 
  000140731315: cmp      eax, 0xf                                    
  000140731318: ja       0x1407313f7                                 
  00014073131e: mov      ecx, dword ptr [rsi + rax*4 + 0x731cc0]     
  000140731325: add      rcx, rsi                                    
  000140731328: jmp      rcx                                         
  00014073132a: lea      rcx, [rsp + 0x40]                           
  00014073132f: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001407313f7: lea      rcx, [rbp - 0x70]                           
  0001407313fb: call     0x1405941e0                                   ; FUN_1405941e0 (112B)
  000140731400: test     al, al                                      
  000140731402: je       0x140731a78                                 
  000140731408: lea      rcx, [rbp - 0x70]                           
  00014073140c: call     0x140594db0                                 
  000140731411: mov      r13, rax                                    
  000140731414: test     rax, rax                                    
  000140731417: je       0x140731a65                                 
  00014073141d: cmp      byte ptr [rax + 0x45], 0                    
  000140731421: jg       0x140731a65                                 
  000140731427: cmp      byte ptr [rax + 0x34], 0                    
  00014073142b: jl       0x140731a65                                 
  000140731431: test     byte ptr [rax + 0x3a], 2                    
  000140731435: jne      0x140731a65                                 
  00014073143b: test     byte ptr [rax + 0x32], 4                    
  00014073143f: lea      rax, [rax + 8]                              
  000140731443: lea      rcx, [r13 + 0x10]                           
  000140731447: cmove    rcx, rax                                    
  00014073144b: mov      rax, qword ptr [rcx]                        
  00014073144e: mov      rcx, rax                                    
  000140731451: shl      rax, 5                                      
  000140731455: shr      rcx, 0x3b                                   
  000140731459: mov      rax, qword ptr [rax + 0x18]                 
  00014073145d: mov      rcx, qword ptr [rax + rcx*8]                
  000140731461: mov      eax, dword ptr [rsp + 0x70]                 
  000140731465: test     dword ptr [rcx + 0x48], eax                 
  000140731468: je       0x140731a65                                 
  00014073146e: mov      eax, dword ptr [rip + 0x385e02c]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140731474: lea      rdx, [r13 + 0x110]                          
  00014073147b: mov      qword ptr [rsp + 0x2c], 0                   
  000140731484: cmp      eax, 0xf                                    
  000140731487: ja       0x140731566                                 
  00014073148d: mov      ecx, dword ptr [rsi + rax*4 + 0x731d00]     
  000140731494: add      rcx, rsi                                    
  000140731497: jmp      rcx                                         
  000140731499: lea      rcx, [rsp + 0x2c]                           
  00014073149e: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140731566: mov      eax, dword ptr [rsp + 0x30]                 
  00014073156a: sub      eax, dword ptr [rsp + 0x3c]                 
  00014073156e: mov      ecx, dword ptr [rsp + 0x2c]                 
  000140731572: sub      ecx, dword ptr [rsp + 0x38]                 
  000140731576: movsxd   rdx, dword ptr [r14 + 0x80]                 
  00014073157d: mov      dword ptr [rsp + 0x68], ecx                 
  000140731581: mov      dword ptr [rsp + 0x6c], eax                 
  000140731585: cdqe                                                 
  000140731587: imul     rdx, rax                                    
  00014073158b: movsxd   rax, dword ptr [r14 + 0x7c]                 
  00014073158f: movsxd   rcx, ecx                                    
  000140731592: imul     rcx, rax                                    
  000140731596: sar      rdx, 0xc                                    
  00014073159a: sar      rcx, 0xc                                    
  00014073159e: add      edx, ecx                                    
  0001407315a0: js       0x140731a65                                 
  0001407315a6: test     byte ptr [r13 + 0x32], 0x10                 
  0001407315ab: lea      rax, [r13 + 8]                              
  0001407315af: lea      rcx, [r13 + 0x10]                           
  0001407315b3: mov      esi, 0x10                                   
  0001407315b8: cmove    rcx, rax                                    
  0001407315bc: mov      eax, esi                                    
  0001407315be: mov      rdx, qword ptr [rcx]                        
  0001407315c1: mov      ecx, 8                                      
  0001407315c6: shl      rdx, 5                                      
  0001407315ca: test     byte ptr [r14 + 0x32], 0x10                 
  0001407315cf: cmove    eax, ecx                                    
  0001407315d2: mov      rcx, qword ptr [rax + r14]                  
  0001407315d6: mov      eax, dword ptr [rdx + 0x19c]                
  0001407315dc: shl      rcx, 5                                      
  0001407315e0: cmp      dword ptr [rcx + 0x19c], eax                
  0001407315e6: jne      0x140731a65                                 
  0001407315ec: mov      rdx, r13                                    
  0001407315ef: mov      rcx, r14                                    
  0001407315f2: call     0x140731e90                                   ; FUN_140731e90 (800B)
  0001407315f7: test     al, al                                      
  0001407315f9: je       0x140731a65                                 
  0001407315ff: test     byte ptr [r14 + 0x31], 0x30                 
  000140731604: je       0x14073160a                                 
  000140731606: xor      ecx, ecx                                    
  000140731608: jmp      0x140731629                                 
  00014073160a: test     byte ptr [r14 + 0x32], 4                    
  00014073160f: mov      ecx, 8                                      
  000140731614: mov      rax, rsi                                    
  000140731617: cmove    rax, rcx                                    
  00014073161b: mov      rax, qword ptr [rax + r14]                  
  00014073161f: shl      rax, 5                                      
  000140731623: mov      ecx, dword ptr [rax + 0x528]                
  000140731629: test     byte ptr [r13 + 0x31], 0x30                 
  00014073162e: je       0x140731634                                 
  000140731630: xor      eax, eax                                    
  000140731632: jmp      0x140731650                                 
  000140731634: test     byte ptr [r13 + 0x32], 4                    
  000140731639: lea      rax, [r13 + 0x10]                           
  00014073163d: jne      0x140731643                                 
  00014073163f: lea      rax, [r13 + 8]                              
  000140731643: mov      rax, qword ptr [rax]                        
  000140731646: shl      rax, 5                                      
  00014073164a: mov      eax, dword ptr [rax + 0x528]                
  000140731650: lea      esi, [rcx + rax]                            
  000140731653: lea      rcx, [rsp + 0x68]                           
  000140731658: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  00014073165d: mov      r14d, eax                                   
  000140731660: cmp      eax, esi                                    
  000140731662: jge      0x140731a61                                 
  000140731668: xor      eax, eax                                    
  00014073166a: lea      rdx, [r13 + 0xc0]                           
  000140731671: mov      qword ptr [rsp + 0x20], rax                 
  000140731676: mov      eax, dword ptr [rip + 0x385de24]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073167c: cmp      eax, 0xf                                    
  00014073167f: ja       0x140731766                                 
  000140731685: lea      r8, [rip - 0x73168c]                          ; 0x140000000 
  00014073168c: mov      ecx, dword ptr [r8 + rax*4 + 0x731d40]      
  000140731694: add      rcx, r8                                     
  000140731697: jmp      rcx                                         
  000140731699: lea      rcx, [rsp + 0x20]                           
  00014073169e: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140731766: mov      eax, dword ptr [rsp + 0x44]                 
  00014073176a: sub      eax, dword ptr [rsp + 0x24]                 
  00014073176e: movsxd   rcx, eax                                    
  000140731771: mov      eax, dword ptr [rsp + 0x40]                 
  000140731775: sub      eax, dword ptr [rsp + 0x20]                 
  000140731779: movsxd   rdx, eax                                    
  00014073177c: movsxd   r9, esi                                     
  00014073177f: imul     rdx, rdx                                    
  000140731783: imul     rcx, rcx                                    
  000140731787: mov      rax, r9                                     
  00014073178a: mov      qword ptr [rbp - 0x80], r9                  
  00014073178e: imul     rax, r9                                     
  000140731792: add      rdx, rcx                                    
  000140731795: cmp      rdx, rax                                    
  000140731798: jae      0x140731a61                                 
  00014073179e: cmp      byte ptr [rbp + 0x58], 0                    
  0001407317a2: jne      0x1407317d2                                 
  0001407317a4: movzx    eax, byte ptr [r13 + 0x93]                  
  0001407317ac: cmp      al, 0xa                                     
  0001407317ae: je       0x1407317b4                                 
  0001407317b0: cmp      al, 6                                       
  0001407317b2: ja       0x1407317d2                                 
  0001407317b4: mov      rsi, qword ptr [rbp + 0x40]                 
  0001407317b8: lea      rdx, [rbp + 0x50]                           
  0001407317bc: mov      rcx, rsi                                    
  0001407317bf: call     0x14057c630                                   ; FUN_14057c630 (239B)
  0001407317c4: mov      r9, qword ptr [rbp - 0x80]                  
  0001407317c8: mov      eax, dword ptr [rax]                        
  0001407317ca: add      dword ptr [rsi + 0xf8], eax                 
  0001407317d0: jmp      0x1407317d6                                 
  0001407317d2: mov      rsi, qword ptr [rbp + 0x40]                 
  0001407317d6: movsxd   r11, dword ptr [rsi + 0x80]                 
  0001407317dd: movsxd   r10, dword ptr [rsi + 0x7c]                 
  0001407317e1: mov      r8, r11                                     
  0001407317e4: movsxd   rcx, dword ptr [r13 + 0x80]                 
  0001407317eb: mov      rdx, r10                                    
  0001407317ee: movsxd   rax, dword ptr [r13 + 0x7c]                 
  0001407317f2: imul     rcx, r11                                    
  0001407317f6: imul     rdx, rdx                                    
  0001407317fa: imul     rax, r10                                    
  0001407317fe: imul     r8, r8                                      
  000140731802: sar      rcx, 0xc                                    
  000140731806: sar      rax, 0xc                                    
  00014073180a: add      ecx, eax                                    
  00014073180c: sar      rdx, 0xc                                    
  000140731810: add      ecx, ecx                                    
  000140731812: sar      r8, 0xc                                     
  000140731816: add      edx, r8d                                    
  000140731819: cmp      ecx, edx                                    
  00014073181b: jl       0x140731a61                                 
  000140731821: test     r14d, r14d                                  
  000140731824: mov      r14, qword ptr [rbp + 0x40]                 
  000140731828: jne      0x14073189a                                 
  00014073182a: mov      eax, r10d                                   
  00014073182d: cdq                                                  
  00014073182e: and      edx, 3                                      
  000140731831: add      eax, edx                                    
  000140731833: sar      eax, 2                                      
  000140731836: mov      ecx, eax                                    
  000140731838: mov      dword ptr [rsp + 0x60], eax                 
  00014073183c: mov      eax, r11d                                   
  00014073183f: cdq                                                  
  000140731840: and      edx, 3                                      
  000140731843: lea      r8d, [rdx + rax]                            
  000140731847: mov      edx, dword ptr [r14]                        
  00014073184a: sar      r8d, 2                                      
  00014073184e: mov      dword ptr [rsp + 0x64], r8d                 
  000140731853: cmp      dword ptr [r13], edx                        
  000140731857: jae      0x14073188b                                 
  000140731859: mov      eax, r10d                                   
  00014073185c: neg      r8d                                         
  00014073185f: cdq                                                  
  000140731860: mov      dword ptr [rsp + 0x78], r8d                 
  000140731865: and      edx, 3                                      
  000140731868: add      eax, edx                                    
  00014073186a: sar      eax, 2                                      
  00014073186d: neg      eax                                         
  00014073186f: mov      dword ptr [rsp + 0x74], eax                 
  000140731873: mov      rax, qword ptr [rsp + 0x74]                 
  000140731878: mov      qword ptr [rsp + 0x60], rax                 
  00014073187d: mov      ecx, dword ptr [rsp + 0x60]                 
  000140731881: sub      ebx, ecx                                    
  000140731883: shr      rax, 0x20                                   
  000140731887: add      edi, eax                                    
  000140731889: jmp      0x1407318ca                                 
  00014073188b: mov      rax, qword ptr [rsp + 0x60]                 
  000140731890: sub      ebx, ecx                                    
  000140731892: shr      rax, 0x20                                   
  000140731896: add      edi, eax                                    
  000140731898: jmp      0x1407318ca                                 
  00014073189a: movsxd   rax, dword ptr [r13 + 0x104]                
  0001407318a1: imul     rax, r9                                     
  0001407318a5: sar      rax, 0xc                                    
  0001407318a9: movsxd   rcx, eax                                    
  0001407318ac: movsxd   rax, dword ptr [rsp + 0x68]                 
  0001407318b1: imul     rax, rcx                                    
  0001407318b5: sar      rax, 0xc                                    
  0001407318b9: sub      ebx, eax                                    
  0001407318bb: movsxd   rax, dword ptr [rsp + 0x6c]                 
  0001407318c0: imul     rax, rcx                                    
  0001407318c4: sar      rax, 0xc                                    
  0001407318c8: sub      edi, eax                                    
  0001407318ca: inc      dword ptr [rsp + 0x50]                      
  0001407318ce: mov      eax, dword ptr [rip + 0x385dbcc]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001407318d4: mov      dword ptr [rsp + 0x5c], edi                 
  0001407318d8: mov      dword ptr [rsp + 0x58], ebx                 
  0001407318dc: mov      qword ptr [rsp + 0x48], 0                   
  0001407318e5: cmp      eax, 0xf                                    
  0001407318e8: ja       0x140731a4a                                 
  0001407318ee: lea      rdx, [rip - 0x7318f5]                         ; 0x140000000 
  0001407318f5: mov      ecx, dword ptr [rdx + rax*4 + 0x731d80]     
  0001407318fc: add      rcx, rdx                                    
  0001407318ff: jmp      rcx                                         
  000140731901: lea      rdx, [r13 + 0x110]                          
  000140731908: lea      rcx, [rsp + 0x48]                           
  00014073190d: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140731917: lea      rdx, [r13 + 0x110]                          
  00014073191e: lea      rcx, [rsp + 0x48]                           
  000140731923: ... [16-way coord transform switch -> 0x1401adf20] ...
  00014073192d: lea      rdx, [r13 + 0x110]                          
  000140731934: lea      rcx, [rsp + 0x48]                           
  000140731939: ... [16-way coord transform switch -> 0x1401adfd0] ...
  000140731943: lea      rdx, [r13 + 0x110]                          
  00014073194a: lea      rcx, [rsp + 0x48]                           
  00014073194f: ... [16-way coord transform switch -> 0x1401ae090] ...
  000140731959: lea      rdx, [r13 + 0x110]                          
  000140731960: lea      rcx, [rsp + 0x48]                           
  000140731965: ... [16-way coord transform switch -> 0x1401ae140] ...
  00014073196f: lea      rdx, [r13 + 0x110]                          
  000140731976: lea      rcx, [rsp + 0x48]                           
  00014073197b: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  000140731985: lea      rdx, [r13 + 0x110]                          
  00014073198c: lea      rcx, [rsp + 0x48]                           
  000140731991: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  00014073199b: lea      rdx, [r13 + 0x110]                          
  0001407319a2: lea      rcx, [rsp + 0x48]                           
  0001407319a7: ... [16-way coord transform switch -> 0x1401ae360] ...
  0001407319b1: lea      rdx, [r13 + 0x110]                          
  0001407319b8: lea      rcx, [rsp + 0x48]                           
  0001407319bd: ... [16-way coord transform switch -> 0x1401ae420] ...
  0001407319c7: lea      rdx, [r13 + 0x110]                          
  0001407319ce: lea      rcx, [rsp + 0x48]                           
  0001407319d3: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  0001407319da: lea      rdx, [r13 + 0x110]                          
  0001407319e1: lea      rcx, [rsp + 0x48]                           
  0001407319e6: ... [16-way coord transform switch -> 0x1401ae590] ...
  0001407319ed: lea      rdx, [r13 + 0x110]                          
  0001407319f4: lea      rcx, [rsp + 0x48]                           
  0001407319f9: ... [16-way coord transform switch -> 0x1401ae630] ...
  000140731a00: lea      rdx, [r13 + 0x110]                          
  000140731a07: lea      rcx, [rsp + 0x48]                           
  000140731a0c: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  000140731a13: lea      rdx, [r13 + 0x110]                          
  000140731a1a: lea      rcx, [rsp + 0x48]                           
  000140731a1f: ... [16-way coord transform switch -> 0x1401ae780] ...
  000140731a26: lea      rdx, [r13 + 0x110]                          
  000140731a2d: lea      rcx, [rsp + 0x48]                           
  000140731a32: ... [16-way coord transform switch -> 0x1401ae830] ...
  000140731a39: lea      rdx, [r13 + 0x110]                          
  000140731a40: lea      rcx, [rsp + 0x48]                           
  000140731a45: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  000140731a4a: mov      eax, dword ptr [rsp + 0x28]                 
  000140731a4e: add      r15d, dword ptr [r13 + 0x7c]                
  000140731a52: add      r12d, dword ptr [r13 + 0x80]                
  000140731a59: dec      eax                                         
  000140731a5b: mov      dword ptr [rsp + 0x28], eax                 
  000140731a5f: jmp      0x140731a69                                 
  000140731a61: mov      r14, qword ptr [rbp + 0x40]                 
  000140731a65: mov      eax, dword ptr [rsp + 0x28]                 
  000140731a69: lea      rsi, [rip - 0x731a70]                         ; 0x140000000 
  000140731a70: test     eax, eax                                    
  000140731a72: jne      0x1407313f7                                 
  000140731a78: mov      ecx, dword ptr [rsp + 0x50]                 
  000140731a7c: mov      r13, qword ptr [rsp + 0x100]                
  000140731a84: test     ecx, ecx                                    
  000140731a86: je       0x140731bf1                                 
