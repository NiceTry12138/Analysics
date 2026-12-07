
=== FUN_1408f3820 @ 0x1408f3820 [0x1408f3820..0x1408f41bb, total=2459B, showing=2459B] ===
  0001408f3820: mov      byte ptr [rsp + 0x10], dl                   
  0001408f3824: push     rbp                                         
  0001408f3825: push     rbx                                         
  0001408f3826: push     r12                                         
  0001408f3828: push     r13                                         
  0001408f382a: push     r14                                         
  0001408f382c: lea      rbp, [rsp - 0x110]                          
  0001408f3834: sub      rsp, 0x210                                  
  0001408f383b: mov      eax, dword ptr [rcx + 0x48]                 
  0001408f383e: lea      rdx, [rbp + 0x150]                          
  0001408f3845: mov      r14, rcx                                    
  0001408f3848: mov      ebx, eax                                    
  0001408f384a: mov      ecx, eax                                    
  0001408f384c: shr      ebx, 0x13                                   
  0001408f384f: shr      ecx, 0x11                                   
  0001408f3852: mov      r13d, eax                                   
  0001408f3855: and      cl, 1                                       
  0001408f3858: shr      r13d, 0x10                                  
  0001408f385c: mov      r12d, eax                                   
  0001408f385f: mov      dword ptr [rbp + 0x158], ecx                
  0001408f3865: and      eax, 0xfff0ffff                             
  0001408f386a: shr      r12d, 0x12                                  
  0001408f386e: mov      rcx, r14                                    
  0001408f3871: mov      dword ptr [r14 + 0x48], eax                 
  0001408f3875: and      bl, 1                                       
  0001408f3878: and      r13b, 1                                     
  0001408f387c: and      r12b, 1                                     
  0001408f3880: call     0x1408eef70                                 
  0001408f3885: cmp      dword ptr [rbp + 0x150], 0                  
  0001408f388c: jge      0x1408f3896                                 
  0001408f388e: mov      rcx, r14                                    
  0001408f3891: call     0x1408eeac0                                 
  0001408f3896: mov      ecx, dword ptr [r14 + 0x48]                 
  0001408f389a: mov      eax, ecx                                    
  0001408f389c: shr      eax, 0x17                                   
  0001408f389f: mov      qword ptr [rsp + 0x208], rsi                
  0001408f38a7: test     al, 1                                       
  0001408f38a9: mov      qword ptr [rsp + 0x200], rdi                
  0001408f38b1: mov      eax, ecx                                    
  0001408f38b3: mov      qword ptr [rsp + 0x1f8], r15                
  0001408f38bb: jne      0x1408f440e                                 
  0001408f38c1: shr      eax, 4                                      
  0001408f38c4: test     al, 1                                       
  0001408f38c6: je       0x1408f440c                                 
  0001408f38cc: test     byte ptr [r14 + 0x40], 0x30                 
  0001408f38d1: je       0x1408f440c                                 
  0001408f38d7: mov      rax, qword ptr [r14 + 8]                    
  0001408f38db: lea      rcx, [rsp + 0x30]                           
  0001408f38e0: mov      edi, 1                                      
  0001408f38e5: mov      qword ptr [rsp + 0x30], rax                 
  0001408f38ea: mov      edx, edi                                    
  0001408f38ec: call     0x1423873c0                                 
  0001408f38f1: mov      rcx, qword ptr [rsp + 0x30]                 
  0001408f38f6: test     al, al                                      
  0001408f38f8: mov      esi, dword ptr [r14 + 0x48]                 
  0001408f38fc: movabs   rdx, 0x8000000000000000                     
  0001408f3906: cmove    rcx, rdx                                    
  0001408f390a: mov      eax, esi                                    
  0001408f390c: shr      eax, 0x18                                   
  0001408f390f: mov      qword ptr [rsp + 0x30], rcx                 
  0001408f3914: test     dil, al                                     
  0001408f3917: je       0x1408f394f                                 
  0001408f3919: mov      eax, esi                                    
  0001408f391b: shr      eax, 0x15                                   
  0001408f391e: not      al                                          
  0001408f3920: test     dil, al                                     
  0001408f3923: jne      0x1408f3940                                 
  0001408f3925: btr      esi, 0x15                                   
  0001408f3929: lea      rdx, [rip + 0x3b49ad8]                        ; 0x14443d408 DAT_14443d408 (.bss)
  0001408f3930: mov      rcx, r14                                    
  0001408f3933: mov      dword ptr [r14 + 0x48], esi                 
  0001408f3937: call     0x1408f0a90                                   ; FUN_1408f0a90 (131B)
  0001408f393c: mov      esi, dword ptr [r14 + 0x48]                 
  0001408f3940: and      esi, 0xfeff3fef                             
  0001408f3946: mov      dword ptr [r14 + 0x48], esi                 
  0001408f394a: jmp      0x1408f442e                                   ; FUN_1408f4294 (516B)
  0001408f394f: mov      rdx, rcx                                    
  0001408f3952: shl      rcx, 5                                      
  0001408f3956: shr      rdx, 0x3b                                   
  0001408f395a: mov      rax, qword ptr [rcx + 0x18]                 
  0001408f395e: mov      rcx, qword ptr [rax + rdx*8]                
  0001408f3962: mov      r15d, dword ptr [rcx + 0x114]               
  0001408f3969: test     r12b, r12b                                  
  0001408f396c: je       0x1408f3980                                 
  0001408f396e: test     bl, bl                                      
  0001408f3970: jne      0x1408f3980                                 
  0001408f3972: mov      eax, esi                                    
  0001408f3974: shr      eax, 3                                      
  0001408f3977: test     dil, al                                     
  0001408f397a: jne      0x1408f3980                                 
  0001408f397c: mov      ebx, edi                                    
  0001408f397e: jmp      0x1408f3982                                 
  0001408f3980: xor      ebx, ebx                                    
  0001408f3982: mov      eax, dword ptr [r14 + 0x20]                 
  0001408f3986: lea      rdx, [r14 + 0x30]                           
  0001408f398a: mov      dword ptr [rsp + 0x38], eax                 
  0001408f398e: lea      rcx, [rsp + 0x48]                           
  0001408f3993: mov      rax, qword ptr [r14 + 0x28]                 
  0001408f3997: mov      r8d, 0xc                                    
  0001408f399d: shr      esi, 7                                      
  0001408f39a0: mov      qword ptr [rsp + 0x40], rax                 
  0001408f39a5: and      sil, dil                                    
  0001408f39a8: mov      dword ptr [rbp + 0x140], ebx                
  0001408f39ae: call     0x14012fb50                                 
  0001408f39b3: movzx    eax, word ptr [r14 + 0x3c]                  
  0001408f39b8: xor      ecx, ecx                                    
  0001408f39ba: mov      word ptr [rsp + 0x54], ax                   
  0001408f39bf: movzx    eax, byte ptr [r14 + 0x3e]                  
  0001408f39c4: mov      byte ptr [rsp + 0x56], al                   
  0001408f39c8: movzx    eax, word ptr [r14 + 0x40]                  
  0001408f39cd: mov      word ptr [rsp + 0x58], ax                   
  0001408f39d2: movzx    eax, byte ptr [r14 + 0x42]                  
  0001408f39d7: mov      byte ptr [rsp + 0x5a], al                   
  0001408f39db: mov      rax, qword ptr [r14 + 0x10]                 
  0001408f39df: mov      byte ptr [rsp + 0x57], 0                    
  0001408f39e4: mov      byte ptr [rsp + 0x5b], 0                    
  0001408f39e9: shl      ebx, 4                                      
  0001408f39ec: movzx    r12d, byte ptr [rax + 0x93]                 
  0001408f39f4: mov      rax, qword ptr [rip + 0x35fb88d]              ; 0x143eef288 DAT_143eef288 (.bss)
  0001408f39fb: mov      qword ptr [rsp + 0x78], rax                 
  0001408f3a00: mov      eax, dword ptr [r14 + 0x48]                 
  0001408f3a04: shr      eax, 0xf                                    
  0001408f3a07: not      al                                          
  0001408f3a09: mov      qword ptr [rsp + 0x70], rcx                 
  0001408f3a0e: mov      qword ptr [rbp - 0x80], rcx                 
  0001408f3a12: mov      rcx, r14                                    
  0001408f3a15: test     dil, al                                     
  0001408f3a18: je       0x1408f3b1c                                 
  0001408f3a1e: or       ebx, 0x41                                   
  0001408f3a21: lea      r8, [rsp + 0x38]                            
  0001408f3a26: mov      r9d, ebx                                    
  0001408f3a29: lea      rdx, [rbp + 0x40]                           
  0001408f3a2d: call     0x1408f2970                                   ; FUN_1408f2970 (412B)
  0001408f3a32: mov      rbx, rax                                    
  0001408f3a35: mov      ecx, dword ptr [rax]                        
  0001408f3a37: lea      rdx, [rax + 8]                              
  0001408f3a3b: mov      dword ptr [rsp + 0x68], ecx                 
  0001408f3a3f: lea      rcx, [rsp + 0x70]                           
  0001408f3a44: call     0x14011c230                                   ; FUN_14011c230 (121B)
  0001408f3a49: mov      rax, qword ptr [rbx + 0x18]                 
  0001408f3a4d: mov      qword ptr [rbp - 0x80], rax                 
  0001408f3a51: mov      eax, dword ptr [rsp + 0x68]                 
  0001408f3a55: cmp      eax, 0xd0                                   
  0001408f3a5a: je       0x1408f3a61                                 
  0001408f3a5c: cmp      eax, 0x52                                   
  0001408f3a5f: jne      0x1408f3ada                                 
  0001408f3a61: mov      r8d, 0xc                                    
  0001408f3a67: lea      rdx, [rsp + 0x38]                           
  0001408f3a6c: mov      rcx, r14                                    
  0001408f3a6f: call     0x1408ee650                                   ; FUN_1408ee650 (214B)
  0001408f3a74: test     al, al                                      
  0001408f3a76: je       0x1408f3ad6                                 
  0001408f3a78: mov      ecx, dword ptr [r14 + 0x48]                 
  0001408f3a7c: mov      eax, ecx                                    
  0001408f3a7e: shr      eax, 0x15                                   
  0001408f3a81: not      al                                          
  0001408f3a83: test     dil, al                                     
  0001408f3a86: jne      0x1408f3a9f                                 
  0001408f3a88: btr      ecx, 0x15                                   
  0001408f3a8c: lea      rdx, [rip + 0x3b49975]                        ; 0x14443d408 DAT_14443d408 (.bss)
  0001408f3a93: mov      dword ptr [r14 + 0x48], ecx                 
  0001408f3a97: mov      rcx, r14                                    
  0001408f3a9a: call     0x1408f0a90                                   ; FUN_1408f0a90 (131B)
  0001408f3a9f: mov      rcx, r14                                    
  0001408f3aa2: call     0x1408f4900                                   ; FUN_1408f4900 (22B)
  0001408f3aa7: test     r13b, r13b                                  
  0001408f3aaa: je       0x1408f3ac8                                 
  0001408f3aac: test     sil, sil                                    
  0001408f3aaf: je       0x1408f3ac8                                 
  0001408f3ab1: cmp      r12b, 3                                     
  0001408f3ab5: jne      0x1408f3ac8                                 
  0001408f3ab7: mov      rax, qword ptr [r14]                        
  0001408f3aba: mov      rcx, r14                                    
  0001408f3abd: call     qword ptr [rax + 0xe8]                      
  0001408f3ac3: jmp      0x1408f442e                                   ; FUN_1408f4294 (516B)
  0001408f3ac8: mov      ecx, 0x10000                                
  0001408f3acd: or       dword ptr [r14 + 0x48], ecx                 
  0001408f3ad1: jmp      0x1408f442e                                   ; FUN_1408f4294 (516B)
  0001408f3ad6: mov      eax, dword ptr [rsp + 0x68]                 
  0001408f3ada: mov      esi, dword ptr [rbp + 0x140]                
  0001408f3ae0: test     eax, eax                                    
  0001408f3ae2: je       0x1408f3b7a                                 
  0001408f3ae8: mov      ecx, dword ptr [r14 + 0x48]                 
  0001408f3aec: mov      eax, ecx                                    
  0001408f3aee: shr      eax, 0x15                                   
  0001408f3af1: not      al                                          
  0001408f3af3: test     dil, al                                     
  0001408f3af6: jne      0x1408f3b0f                                 
  0001408f3af8: btr      ecx, 0x15                                   
  0001408f3afc: lea      rdx, [rip + 0x3b49905]                        ; 0x14443d408 DAT_14443d408 (.bss)
  0001408f3b03: mov      dword ptr [r14 + 0x48], ecx                 
  0001408f3b07: mov      rcx, r14                                    
  0001408f3b0a: call     0x1408f0a90                                   ; FUN_1408f0a90 (131B)
  0001408f3b0f: and      dword ptr [r14 + 0x48], 0xffff3fef          
  0001408f3b17: jmp      0x1408f442e                                   ; FUN_1408f4294 (516B)
  0001408f3b1c: mov      esi, dword ptr [rbp + 0x140]                
  0001408f3b22: lea      rdx, [rsp + 0x38]                           
  0001408f3b27: mov      r8d, esi                                    
  0001408f3b2a: call     0x1408eeb10                                   ; FUN_1408eeb10 (41B)
  0001408f3b2f: lea      rdx, [rbp + 0x140]                          
  0001408f3b36: lea      rcx, [rsp + 0x38]                           
  0001408f3b3b: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  0001408f3b40: mov      r9d, ebx                                    
  0001408f3b43: lea      rdx, [rbp + 0x40]                           
  0001408f3b47: mov      r8, rax                                     
  0001408f3b4a: mov      rcx, r14                                    
  0001408f3b4d: call     0x1408f2b10                                   ; FUN_1408f2b10 (202B)
  0001408f3b52: mov      rbx, rax                                    
  0001408f3b55: mov      ecx, dword ptr [rax]                        
  0001408f3b57: lea      rdx, [rax + 8]                              
  0001408f3b5b: mov      dword ptr [rsp + 0x68], ecx                 
  0001408f3b5f: lea      rcx, [rsp + 0x70]                           
  0001408f3b64: call     0x14011c230                                   ; FUN_14011c230 (121B)
  0001408f3b69: mov      rax, qword ptr [rbx + 0x18]                 
  0001408f3b6d: mov      qword ptr [rbp - 0x80], rax                 
  0001408f3b71: mov      eax, dword ptr [rsp + 0x68]                 
  0001408f3b75: jmp      0x1408f3ae0                                 
  0001408f3b7a: test     r15d, r15d                                  
  0001408f3b7d: je       0x1408f3c3d                                 
  0001408f3b83: sub      r15d, edi                                   
  0001408f3b86: je       0x1408f3bda                                 
  0001408f3b88: cmp      r15d, edi                                   
  0001408f3b8b: jne      0x1408f3ca1                                 
  0001408f3b91: mov      rax, qword ptr [rsp + 0x30]                 
  0001408f3b96: mov      r8d, dword ptr [r14 + 0x48]                 
  0001408f3b9a: mov      rdx, rax                                    
  0001408f3b9d: shl      rax, 5                                      
  0001408f3ba1: shr      rdx, 0x3b                                   
  0001408f3ba5: mov      rcx, qword ptr [rax + 0x18]                 
  0001408f3ba9: mov      rax, qword ptr [rcx + rdx*8]                
  0001408f3bad: mov      ecx, dword ptr [rax + 0x10]                 
  0001408f3bb0: shr      ecx, 2                                      
  0001408f3bb3: test     dil, cl                                     
  0001408f3bb6: je       0x1408f3bc9                                 
  0001408f3bb8: mov      eax, 0x40000                                
  0001408f3bbd: or       r8d, eax                                    
  0001408f3bc0: mov      dword ptr [r14 + 0x48], r8d                 
  0001408f3bc4: jmp      0x1408f3ca1                                 
  0001408f3bc9: mov      ecx, 0x10000                                
  0001408f3bce: or       r8d, ecx                                    
  0001408f3bd1: mov      dword ptr [r14 + 0x48], r8d                 
  0001408f3bd5: jmp      0x1408f3ca1                                 
  0001408f3bda: lea      eax, [r12 - 5]                              
  0001408f3bdf: test     al, 0xfa                                    
  0001408f3be1: jne      0x1408f3bef                                 
  0001408f3be3: cmp      r12b, 9                                     
  0001408f3be7: je       0x1408f3bef                                 
  0001408f3be9: movzx    eax, dil                                    
  0001408f3bed: jmp      0x1408f3bf1                                 
  0001408f3bef: xor      al, al                                      
  0001408f3bf1: cmp      r12b, 4                                     
  0001408f3bf5: jbe      0x1408f3c32                                 
  0001408f3bf7: test     al, al                                      
  0001408f3bf9: jne      0x1408f3c32                                 
  0001408f3bfb: mov      rax, qword ptr [rsp + 0x30]                 
  0001408f3c00: mov      rdx, rax                                    
  0001408f3c03: shl      rax, 5                                      
  0001408f3c07: shr      rdx, 0x3b                                   
  0001408f3c0b: mov      rcx, qword ptr [rax + 0x18]                 
  0001408f3c0f: mov      rax, qword ptr [rcx + rdx*8]                
  0001408f3c13: mov      ecx, dword ptr [rax + 0x10]                 
  0001408f3c16: mov      eax, 0x40000                                
  0001408f3c1b: shr      ecx, 2                                      
  0001408f3c1e: test     dil, cl                                     
  0001408f3c21: mov      ecx, 0x10000                                
  0001408f3c26: cmove    eax, ecx                                    
  0001408f3c29: or       dword ptr [r14 + 0x48], eax                 
  0001408f3c2d: jmp      0x1408f442e                                   ; FUN_1408f4294 (516B)
  0001408f3c32: mov      eax, 0x40000                                
  0001408f3c37: or       dword ptr [r14 + 0x48], eax                 
  0001408f3c3b: jmp      0x1408f3ca1                                 
  0001408f3c3d: mov      eax, 0x40000                                
  0001408f3c42: or       dword ptr [r14 + 0x48], eax                 
  0001408f3c46: lea      eax, [r12 - 5]                              
  0001408f3c4b: test     al, 0xfa                                    
  0001408f3c4d: jne      0x1408f3c5b                                 
  0001408f3c4f: cmp      r12b, 9                                     
  0001408f3c53: je       0x1408f3c5b                                 
  0001408f3c55: movzx    edx, dil                                    
  0001408f3c59: jmp      0x1408f3c5d                                 
  0001408f3c5b: xor      dl, dl                                      
  0001408f3c5d: mov      rcx, qword ptr [r14 + 0x10]                 
  0001408f3c61: movsxd   r9, dword ptr [rcx + 0x7c]                  
  0001408f3c65: movsxd   r8, dword ptr [rcx + 0x80]                  
  0001408f3c6c: mov      eax, r9d                                    
  0001408f3c6f: or       eax, r8d                                    
  0001408f3c72: je       0x1408f3ca1                                 
  0001408f3c74: test     dl, dl                                      
  0001408f3c76: je       0x1408f442e                                 
  0001408f3c7c: movsxd   rcx, dword ptr [rcx + 0x10c]                
  0001408f3c83: mov      rax, r9                                     
  0001408f3c86: imul     rax, rax                                    
  0001408f3c8a: imul     rcx, rcx                                    
  0001408f3c8e: mov      rdx, r8                                     
  0001408f3c91: imul     rdx, rdx                                    
  0001408f3c95: add      rdx, rax                                    
  0001408f3c98: cmp      rdx, rcx                                    
  0001408f3c9b: jae      0x1408f442e                                 
  0001408f3ca1: movzx    eax, byte ptr [rsp + 0x58]                  
  0001408f3ca6: shr      al, 6                                       
  0001408f3ca9: test     dil, al                                     
  0001408f3cac: je       0x1408f3e08                                 
  0001408f3cb2: lea      rcx, [rsp + 0x38]                           
  0001408f3cb7: call     0x14054de10                                   ; FUN_14054de10 (103B)
  0001408f3cbc: mov      r12, rax                                    
  0001408f3cbf: test     rax, rax                                    
  0001408f3cc2: je       0x1408f3e0b                                 
  0001408f3cc8: mov      ecx, dword ptr [rip + 0x369b7d2]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001408f3cce: lea      rdx, [r12 + 0x110]                          
  0001408f3cd6: xor      eax, eax                                    
  0001408f3cd8: mov      qword ptr [rbp + 0x140], rax                
  0001408f3cdf: cmp      ecx, 0xf                                    
  0001408f3ce2: ja       0x1408f3ded                                 
  0001408f3ce8: lea      rax, [rip - 0x8f3cef]                         ; 0x140000000 
  0001408f3cef: mov      r8d, dword ptr [rax + rcx*4 + 0x8f4458]     
  0001408f3cf7: add      r8, rax                                     
  0001408f3cfa: jmp      r8                                          
  0001408f3cfd: lea      rcx, [rbp + 0x140]                          
  0001408f3d04: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001408f3ded: mov      r8d, esi                                    
  0001408f3df0: lea      rdx, [rbp + 0x140]                          
  0001408f3df7: mov      rcx, r14                                    
  0001408f3dfa: call     0x1408efc00                                   ; FUN_1408efc00 (520B)
  0001408f3dff: test     al, al                                      
  0001408f3e01: jne      0x1408f3e32                                 
  0001408f3e03: jmp      0x1408f442e                                   ; FUN_1408f4294 (516B)
  0001408f3e08: xor      r12d, r12d                                  
  0001408f3e0b: lea      rdx, [rbp + 0x140]                          
  0001408f3e12: lea      rcx, [rsp + 0x38]                           
  0001408f3e17: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  0001408f3e1c: mov      rdx, rax                                    
  0001408f3e1f: mov      r8d, esi                                    
  0001408f3e22: mov      rcx, r14                                    
  0001408f3e25: call     0x1408efc00                                   ; FUN_1408efc00 (520B)
  0001408f3e2a: test     al, al                                      
  0001408f3e2c: je       0x1408f442e                                 
  0001408f3e32: movzx    r13d, byte ptr [rbp + 0x148]                
  0001408f3e3a: test     r13b, r13b                                  
  0001408f3e3d: jne      0x1408f3e52                                 
  0001408f3e3f: mov      ecx, dword ptr [r14 + 0x48]                 
  0001408f3e43: mov      eax, ecx                                    
  0001408f3e45: shr      eax, 0x15                                   
  0001408f3e48: not      al                                          
  0001408f3e4a: test     dil, al                                     
  0001408f3e4d: jmp      0x1408f4415                                   ; FUN_1408f4294 (516B)
  0001408f3e52: mov      rcx, qword ptr [r14 + 0x10]                 
  0001408f3e56: mov      rax, qword ptr [rcx + 0x28]                 
  0001408f3e5a: shr      rax, 0x33                                   
  0001408f3e5e: test     dil, al                                     
  0001408f3e61: jne      0x1408f442e                                 
  0001408f3e67: cmp      byte ptr [rcx + 0x11c], 0                   
  0001408f3e6e: jl       0x1408f442e                                 
  0001408f3e74: cmp      byte ptr [rbp + 0x158], 0                   
  0001408f3e7b: je       0x1408f3e85                                 
  0001408f3e7d: or       dword ptr [r14 + 0x48], 0x20000             
  0001408f3e85: mov      rax, qword ptr [rsp + 0x30]                 
  0001408f3e8a: mov      rcx, rax                                    
  0001408f3e8d: shl      rcx, 5                                      
  0001408f3e91: mov      ecx, dword ptr [rcx + 0x15c]                
  0001408f3e97: test     ecx, ecx                                    
  0001408f3e99: jle      0x1408f3ed7                                 
  0001408f3e9b: cmp      dword ptr [rbp + 0x150], ecx                
  0001408f3ea1: jge      0x1408f3ed7                                 
  0001408f3ea3: mov      edx, dword ptr [r14 + 0x48]                 
  0001408f3ea7: mov      ecx, edx                                    
  0001408f3ea9: shr      ecx, 0x11                                   
  0001408f3eac: test     dil, cl                                     
  0001408f3eaf: je       0x1408f3ed7                                 
  0001408f3eb1: shr      edx, 0x15                                   
  0001408f3eb4: not      dl                                          
  0001408f3eb6: test     dil, dl                                     
  0001408f3eb9: je       0x1408f3ed7                                 
  0001408f3ebb: lea      rdx, [rip + 0x3b494ce]                        ; 0x14443d390 DAT_14443d390 (.bss)
  0001408f3ec2: mov      rcx, r14                                    
  0001408f3ec5: call     0x1408f0a90                                   ; FUN_1408f0a90 (131B)
  0001408f3eca: or       dword ptr [r14 + 0x48], 0x200000            
  0001408f3ed2: mov      rax, qword ptr [rsp + 0x30]                 
  0001408f3ed7: cmp      dword ptr [rbp + 0x150], 0                  
  0001408f3ede: jg       0x1408f442e                                 
  0001408f3ee4: mov      rdx, rax                                    
  0001408f3ee7: shl      rax, 5                                      
  0001408f3eeb: shr      rdx, 0x3b                                   
  0001408f3eef: mov      rcx, qword ptr [rax + 0x18]                 
  0001408f3ef3: mov      rax, qword ptr [r14 + 0x10]                 
  0001408f3ef7: mov      rbx, qword ptr [rcx + rdx*8]                
  0001408f3efb: mov      rcx, r14                                    
  0001408f3efe: movzx    esi, byte ptr [rax + 0x44]                  
  0001408f3f02: call     0x1408ec5e0                                 
  0001408f3f07: lea      rcx, [rbp - 0x70]                           
  0001408f3f0b: mov      r15, rax                                    
  0001408f3f0e: call     0x1404fe6c0                                   ; FUN_1404fe6c0 (142B)
  0001408f3f13: mov      word ptr [rbp + 0x28], 0x1010               
  0001408f3f19: xor      eax, eax                                    
  0001408f3f1b: mov      qword ptr [rbp + 8], rax                    
  0001408f3f1f: xorps    xmm0, xmm0                                  
  0001408f3f22: movdqa   xmmword ptr [rbp + 0x10], xmm0              
  0001408f3f27: mov      qword ptr [rbp + 0x20], rax                 
  0001408f3f2b: movdqa   xmmword ptr [rbp + 0x30], xmm0              
  0001408f3f30: mov      byte ptr [rbp + 0x2a], 0x3f                 
  0001408f3f34: movups   xmm1, xmmword ptr [rbx + 0x70]              
  0001408f3f38: movaps   xmmword ptr [rbp - 0x70], xmm1              
  0001408f3f3c: mov      eax, dword ptr [rbx + 0x80]                 
  0001408f3f42: mov      dword ptr [rbp - 0x60], eax                 
  0001408f3f45: movsd    xmm0, qword ptr [rbx + 0x84]                
  0001408f3f4d: movsd    qword ptr [rbp - 0x5c], xmm0                
  0001408f3f52: mov      eax, dword ptr [rbx + 0x8c]                 
  0001408f3f58: mov      dword ptr [rbp - 0x54], eax                 
  0001408f3f5b: movsd    xmm0, qword ptr [rbx + 0x90]                
  0001408f3f63: movsd    qword ptr [rbp - 0x50], xmm0                
  0001408f3f68: mov      eax, dword ptr [rbx + 0x98]                 
  0001408f3f6e: mov      dword ptr [rbp - 0x48], eax                 
  0001408f3f71: mov      eax, dword ptr [rbx + 0xa0]                 
  0001408f3f77: mov      dword ptr [rbp - 0x40], eax                 
  0001408f3f7a: mov      eax, dword ptr [rbx + 0xa4]                 
  0001408f3f80: mov      dword ptr [rbp - 0x3c], eax                 
  0001408f3f83: mov      eax, dword ptr [rbx + 0xa8]                 
  0001408f3f89: mov      dword ptr [rbp - 0x38], eax                 
  0001408f3f8c: mov      eax, dword ptr [rbx + 0xac]                 
  0001408f3f92: mov      dword ptr [rbp - 0x34], eax                 
  0001408f3f95: mov      rcx, qword ptr [rbx + 0xb0]                 
  0001408f3f9c: test     rcx, rcx                                    
  0001408f3f9f: je       0x1408f3fa7                                 
  0001408f3fa1: mov      rax, qword ptr [rcx]                        
  0001408f3fa4: call     qword ptr [rax + 0x10]                      
  0001408f3fa7: mov      rcx, qword ptr [rbp - 0x30]                 
  0001408f3fab: test     rcx, rcx                                    
  0001408f3fae: je       0x1408f3fb6                                 
  0001408f3fb0: mov      rax, qword ptr [rcx]                        
  0001408f3fb3: call     qword ptr [rax + 0x18]                      
  0001408f3fb6: mov      rax, qword ptr [rbx + 0xb0]                 
  0001408f3fbd: mov      qword ptr [rbp - 0x30], rax                 
  0001408f3fc1: mov      eax, dword ptr [rbx + 0xb8]                 
  0001408f3fc7: mov      dword ptr [rbp - 0x28], eax                 
  0001408f3fca: mov      eax, dword ptr [rbx + 0xbc]                 
  0001408f3fd0: mov      dword ptr [rbp - 0x24], eax                 
  0001408f3fd3: mov      eax, dword ptr [rbx + 0xc0]                 
  0001408f3fd9: mov      dword ptr [rbp - 0x20], eax                 
  0001408f3fdc: mov      eax, dword ptr [rbx + 0xc4]                 
  0001408f3fe2: mov      dword ptr [rbp - 0x1c], eax                 
  0001408f3fe5: mov      eax, dword ptr [rbx + 0xc8]                 
  0001408f3feb: mov      dword ptr [rbp - 0x18], eax                 
  0001408f3fee: mov      rcx, qword ptr [rbx + 0xd0]                 
  0001408f3ff5: test     rcx, rcx                                    
  0001408f3ff8: je       0x1408f4000                                 
  0001408f3ffa: mov      rax, qword ptr [rcx]                        
  0001408f3ffd: call     qword ptr [rax + 0x10]                      
  0001408f4000: mov      rcx, qword ptr [rbp - 0x10]                 
  0001408f4004: test     rcx, rcx                                    
  0001408f4007: je       0x1408f400f                                 
  0001408f4009: mov      rax, qword ptr [rcx]                        
  0001408f400c: call     qword ptr [rax + 0x18]                      
  0001408f400f: mov      rax, qword ptr [rbx + 0xd0]                 
  0001408f4016: lea      rdx, [rbp - 0x70]                           
  0001408f401a: mov      qword ptr [rbp - 0x10], rax                 
  0001408f401e: lea      rcx, [rbp + 0x40]                           
  0001408f4022: mov      eax, dword ptr [rbx + 0xd8]                 
  0001408f4028: xor      r8d, r8d                                    
  0001408f402b: mov      dword ptr [rbp - 8], eax                    
  0001408f402e: mov      eax, dword ptr [rbx + 0xdc]                 
  0001408f4034: mov      dword ptr [rbp - 4], eax                    
  0001408f4037: mov      eax, dword ptr [rbx + 0xe0]                 
  0001408f403d: mov      dword ptr [rbp], eax                        
  0001408f4040: mov      eax, dword ptr [rbx + 0xe4]                 
  0001408f4046: mov      dword ptr [rbp + 4], eax                    
  0001408f4049: mov      rax, qword ptr [r14 + 0x10]                 
  0001408f404d: mov      qword ptr [rbp + 0x18], rax                 
  0001408f4051: mov      qword ptr [rbp + 8], r15                    
  0001408f4055: mov      byte ptr [rbp + 0x28], sil                  
  0001408f4059: mov      byte ptr [rbp + 0x29], sil                  
  0001408f405d: call     0x140769770                                   ; FUN_140769770 (674B)
  0001408f4062: cmp      dword ptr [rax], 0                          
  0001408f4065: je       0x1408f406e                                 
  0001408f4067: xor      ebx, ebx                                    
  0001408f4069: jmp      0x1408f43e2                                   ; FUN_1408f4294 (516B)
  0001408f406e: mov      rcx, r14                                    
  0001408f4071: call     0x1408f1510                                   ; FUN_1408f1510 (362B)
  0001408f4076: lea      rdx, [rsp + 0x38]                           
  0001408f407b: mov      rcx, r14                                    
  0001408f407e: call     0x1408f1680                                   ; FUN_1408f1680 (16B)
  0001408f4083: lea      rdx, [rsp + 0x38]                           
  0001408f4088: mov      rcx, r14                                    
  0001408f408b: call     0x1408f13e0                                   ; FUN_1408f13e0 (51B)
  0001408f4090: lea      rcx, [rbp - 0x70]                           
  0001408f4094: call     0x140767bb0                                   ; FUN_140767bb0 (3380B)
  0001408f4099: mov      r8, qword ptr [rsp + 0x30]                  
  0001408f409e: mov      r10, r8                                     
  0001408f40a1: mov      rcx, r8                                     
  0001408f40a4: shr      rcx, 0x3b                                   
  0001408f40a8: shl      r10, 5                                      
  0001408f40ac: mov      rax, qword ptr [r10 + 0x18]                 
  0001408f40b0: mov      rcx, qword ptr [rax + rcx*8]                
  0001408f40b4: mov      rax, qword ptr [r14 + 8]                    
  0001408f40b8: movsxd   rdx, dword ptr [rcx + 0xe8]                 
  0001408f40bf: mov      rcx, rax                                    
  0001408f40c2: shl      rax, 5                                      
  0001408f40c6: shr      rcx, 0x3b                                   
  0001408f40ca: mov      rax, qword ptr [rax + 0x18]                 
  0001408f40ce: mov      rcx, qword ptr [rax + rcx*8]                
  0001408f40d2: mov      eax, dword ptr [rcx + 0xf0]                 
  0001408f40d8: cmp      eax, edi                                    
  0001408f40da: movsxd   rcx, dword ptr [r15 + 0x80]                 
  0001408f40e1: cmovge   edi, eax                                    
  0001408f40e4: movsxd   rax, edi                                    
  0001408f40e7: imul     rcx, rax                                    
  0001408f40eb: mov      rax, rdx                                    
  0001408f40ee: sar      rcx, 0xc                                    
  0001408f40f2: shl      rax, 0xc                                    
  0001408f40f6: movsxd   r9, ecx                                     
  0001408f40f9: cqo                                                  
  0001408f40fb: mov      ecx, dword ptr [r10 + 0x1b4]                
  0001408f4102: idiv     r9                                          
  0001408f4105: mov      edx, dword ptr [r10 + 0x1b0]                
  0001408f410c: mov      dword ptr [rsp + 0x60], edx                 
  0001408f4110: mov      rbx, rax                                    
  0001408f4113: mov      dword ptr [rsp + 0x64], ecx                 
  0001408f4117: cmp      ecx, edx                                    
  0001408f4119: jl       0x1408f4140                                 
  0001408f411b: mov      ecx, 0xe                                    
  0001408f4120: call     0x1406a9540                                 
  0001408f4125: mov      r8, rax                                     
  0001408f4128: lea      rdx, [rbp + 0x140]                          
  0001408f412f: lea      rcx, [rsp + 0x60]                           
  0001408f4134: call     0x14216e130                                   ; FUN_14216e130 (73B)
  0001408f4139: mov      r8, qword ptr [rsp + 0x30]                  
  0001408f413e: add      ebx, dword ptr [rax]                        
  0001408f4140: add      ebx, dword ptr [rbp + 0x150]                
  0001408f4146: mov      eax, 0x100                                  
  0001408f414b: cmp      ebx, eax                                    
  0001408f414d: cmovl    ebx, eax                                    
  0001408f4150: shl      r8, 5                                       
  0001408f4154: mov      eax, dword ptr [r8 + 0x160]                 
  0001408f415b: lea      ecx, [rbx + 0xfff]                          
  0001408f4161: add      eax, dword ptr [r8 + 0x154]                 
  0001408f4168: and      ecx, 0xfffff000                             
  0001408f416e: cmp      eax, ecx                                    
  0001408f4170: jle      0x1408f4186                                 
  0001408f4172: cdqe                                                 
  0001408f4174: shl      rax, 0xc                                    
  0001408f4178: cqo                                                  
  0001408f417a: movsxd   r8, ecx                                     
  0001408f417d: idiv     r8                                          
  0001408f4180: lea      r15d, [rax + 1]                             
  0001408f4184: jmp      0x1408f418c                                 
  0001408f4186: mov      r15d, 0x1000                                
  0001408f418c: mov      rcx, r14                                    
  0001408f418f: mov      dword ptr [r14 + 0x9c], r15d                
  0001408f4196: call     0x1408f4900                                   ; FUN_1408f4900 (22B)
  0001408f419b: mov      ecx, dword ptr [r14 + 0x48]                 
  0001408f419f: mov      eax, ecx                                    
  0001408f41a1: shr      eax, 4                                      
  0001408f41a4: test     al, 1                                       
  0001408f41a6: je       0x1408f429a                                 
  0001408f41ac: test     byte ptr [r14 + 0x40], 0x30                 
  0001408f41b1: je       0x1408f429a                                 
  0001408f41b7: bts      ecx, 0x14                                   

=== FUN_14074798f @ 0x14074798f [0x14074798f..0x140747a93, total=260B, showing=260B] ===
  00014074798f: mov      qword ptr [rsp + 0x48], rbp                 
  000140747994: mov      qword ptr [rsp + 0x38], r14                 
  000140747999: xor      r14d, r14d                                  
  00014074799c: mov      qword ptr [rsp + 0x50], rbx                 
  0001407479a1: mov      qword ptr [rsp + 0x40], r12                 
  0001407479a6: nop      word ptr [rax + rax]                        
  0001407479b0: mov      rax, qword ptr [r15 + 0x20]                 
  0001407479b4: mov      rbp, qword ptr [r14 + rax]                  
  0001407479b8: mov      eax, dword ptr [rbp + 0x48]                 
  0001407479bb: shr      eax, 0xa                                    
  0001407479be: not      al                                          
  0001407479c0: test     al, 1                                       
  0001407479c2: jne      0x140747a52                                 
  0001407479c8: lea      r9, [rsp + 0x24]                            
  0001407479cd: mov      dword ptr [rsp + 0x20], 0                   
  0001407479d5: lea      r8, [rsp + 0x20]                            
  0001407479da: mov      dword ptr [rsp + 0x24], 5                   
  0001407479e2: mov      rcx, rbp                                    
  0001407479e5: call     0x1408ec630                                   ; FUN_1408ec630 (1779B)
  0001407479ea: movzx    ecx, dil                                    
  0001407479ee: mov      ebx, 1                                      
  0001407479f3: shl      rbx, cl                                     
  0001407479f6: mov      r12, rax                                    
  0001407479f9: mov      rcx, rbp                                    
  0001407479fc: call     0x1408f0440                                   ; FUN_1408f0440 (80B)
  000140747a01: mov      rcx, qword ptr [r15]                        
  000140747a04: test     al, al                                      
  000140747a06: je       0x140747a0d                                 
  000140747a08: or       rcx, rbx                                    
  000140747a0b: jmp      0x140747a13                                 
  000140747a0d: not      rbx                                         
  000140747a10: and      rcx, rbx                                    
  000140747a13: mov      qword ptr [r15], rcx                        
  000140747a16: test     r12, r12                                    
  000140747a19: je       0x140747a43                                 
  000140747a1b: mov      ecx, dword ptr [rsp + 0x20]                 
  000140747a1f: test     ecx, ecx                                    
  000140747a21: je       0x140747a43                                 
  000140747a23: cmp      ecx, esi                                    
  000140747a25: jb       0x140747a43                                 
  000140747a27: mov      rdx, qword ptr [rsp + 0x88]                 
  000140747a2f: je       0x140747a4b                                 
  000140747a31: mov      esi, ecx                                    
  000140747a33: mov      r13, r12                                    
  000140747a36: mov      ecx, dword ptr [rsp + 0x24]                 
  000140747a3a: mov      dword ptr [rsp + 0x98], ecx                 
  000140747a41: jmp      0x140747a52                                 
  000140747a43: mov      rdx, qword ptr [rsp + 0x88]                 
  000140747a4b: mov      ecx, dword ptr [rsp + 0x98]                 
  000140747a52: inc      dil                                         
  000140747a55: add      r14, 8                                      
  000140747a59: cmp      dil, byte ptr [rsp + 0x80]                  
  000140747a61: jb       0x1407479b0                                 
  000140747a67: mov      rax, qword ptr [rsp + 0x90]                 
  000140747a6f: mov      r14, qword ptr [rsp + 0x38]                 
  000140747a74: mov      r12, qword ptr [rsp + 0x40]                 
  000140747a79: mov      rbp, qword ptr [rsp + 0x48]                 
  000140747a7e: mov      rbx, qword ptr [rsp + 0x50]                 
  000140747a83: mov      dword ptr [rax], ecx                        
  000140747a85: mov      rax, r13                                    
  000140747a88: add      rsp, 0x58                                   
  000140747a8c: pop      r15                                         
  000140747a8e: pop      r13                                         
  000140747a90: pop      rdi                                         
  000140747a91: pop      rsi                                         
  000140747a92: ret                                                  
