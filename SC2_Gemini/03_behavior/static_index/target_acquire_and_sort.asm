
=== FUN_140746abf @ 0x140746abf [0x140746abf..0x140747205, total=1862B, showing=1862B] ===
  000140746abf: mov      qword ptr [rsp + 0x88], r15                 
  000140746ac7: cmp      r8d, -1                                     
  000140746acb: je       0x140746b16                                 
  000140746acd: mov      ecx, dword ptr [rip + 0x3a92a3d]              ; 0x1441d9510 DAT_1441d9510 (.bss)
  000140746ad3: mov      edx, 1                                      
  000140746ad8: add      ecx, dword ptr [rip + 0x3764ae2]              ; 0x143eab5c0 DAT_143eab5c0 (.bss)
  000140746ade: mov      eax, dword ptr [rip + 0x3a92a30]              ; 0x1441d9514 DAT_1441d9514 (.bss)
  000140746ae4: mov      dword ptr [rbp + 0x67], ecx                 
  000140746ae7: add      eax, 0x8736e0f4                             
  000140746aec: mov      ecx, dword ptr [rip + 0x37666c6]              ; 0x143ead1b8 DAT_143ead1b8 (.bss)
  000140746af2: add      ecx, eax                                    
  000140746af4: mov      dword ptr [rbp + 0x6b], ecx                 
  000140746af7: mov      ecx, r8d                                    
  000140746afa: mov      rax, qword ptr [rbp + 0x67]                 
  000140746afe: and      ecx, 7                                      
  000140746b01: shl      edx, cl                                     
  000140746b03: mov      ecx, r8d                                    
  000140746b06: shr      rcx, 3                                      
  000140746b0a: movzx    ecx, byte ptr [rcx + rax]                   
  000140746b0e: test     cl, dl                                      
  000140746b10: jne      0x140746b16                                 
  000140746b12: xor      bl, bl                                      
  000140746b14: jmp      0x140746b56                                 
  000140746b16: mov      eax, dword ptr [rip + 0x3a929fc]              ; 0x1441d9518 DAT_1441d9518 (.bss)
  000140746b1c: xor      eax, dword ptr [rip + 0x37649e6]              ; 0x143eab508 DAT_143eab508 (.bss)
  000140746b22: mov      dword ptr [rbp + 0x67], eax                 
  000140746b25: mov      eax, dword ptr [rip + 0x3a929f1]              ; 0x1441d951c DAT_1441d951c (.bss)
  000140746b2b: xor      eax, dword ptr [rip + 0x3765fdf]              ; 0x143eacb10 DAT_143eacb10 (.bss)
  000140746b31: xor      eax, 0x7f69e0c6                             
  000140746b36: mov      dword ptr [rbp + 0x6b], eax                 
  000140746b39: mov      rax, qword ptr [rbp + 0x67]                 
  000140746b3d: cmp      r9b, 0x10                                   
  000140746b41: je       0x140746b4f                                 
  000140746b43: mov      ecx, dword ptr [rax + 0x18]                 
  000140746b46: bt       ecx, r9d                                    
  000140746b4a: setb     bl                                          
  000140746b4d: jmp      0x140746b56                                 
  000140746b4f: cmp      dword ptr [rax + 0x18], 0                   
  000140746b53: setne    bl                                          
  000140746b56: lea      rcx, [r12 + 0x208]                          
  000140746b5e: mov      byte ptr [rbp + 0x67], bl                   
  000140746b61: lea      rdx, [rbp + 0x77]                           
  000140746b65: xor      esi, esi                                    
  000140746b67: xor      edi, edi                                    
  000140746b69: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  000140746b6e: movzx    r15d, byte ptr [r12 + 0x39]                 
  000140746b74: lea      r8d, [rsi + 0x10]                           
  000140746b78: shr      r15b, 5                                     
  000140746b7c: lea      r9d, [rsi + 8]                              
  000140746b80: and      r15b, 1                                     
  000140746b84: xor      dl, dl                                      
  000140746b86: mov      byte ptr [rbp + 0x6f], r15b                 
  000140746b8a: mov      r15d, 0x7fffffff                            
  000140746b90: cmp      byte ptr [r12 + 0x4e], dl                   
  000140746b95: jg       0x140746d60                                 
  000140746b9b: test     byte ptr [r12 + 0x11f], 0x40                
  000140746ba4: jne      0x140746d60                                 
  000140746baa: test     byte ptr [r12 + 0x32], 0x20                 
  000140746bb0: mov      eax, r8d                                    
  000140746bb3: cmove    eax, r9d                                    
  000140746bb7: mov      rax, qword ptr [rax + r12]                  
  000140746bbb: mov      rcx, rax                                    
  000140746bbe: shl      rax, 5                                      
  000140746bc2: shr      rcx, 0x3b                                   
  000140746bc6: mov      rax, qword ptr [rax + 0x18]                 
  000140746bca: mov      r8, qword ptr [rax + rcx*8]                 
  000140746bce: mov      eax, dword ptr [r8 + 0x78]                  
  000140746bd2: add      eax, dword ptr [r12 + 0x1d0]                
  000140746bda: movsxd   r14, eax                                    
  000140746bdd: movsxd   rax, dword ptr [r12 + 0x1dc]                
  000140746be5: imul     r14, rax                                    
  000140746be9: sar      r14, 0xc                                    
  000140746bed: test     r14d, r14d                                  
  000140746bf0: je       0x140746d5a                                 
  000140746bf6: jns      0x140746c03                                 
  000140746bf8: test     bl, bl                                      
  000140746bfa: jne      0x140746d5a                                 
  000140746c00: test     r14d, r14d                                  
  000140746c03: jle      0x140746c30                                 
  000140746c05: cmp      dword ptr [r12 + 0x1a0], esi                
  000140746c0d: jle      0x140746d5a                                 
  000140746c13: test     byte ptr [r12 + 0x33], 0x40                 
  000140746c19: je       0x140746c30                                 
  000140746c1b: mov      eax, dword ptr [r12 + 0x214]                
  000140746c23: shl      eax, 4                                      
  000140746c26: cmp      eax, dword ptr [r8 + 0x74]                  
  000140746c2a: jl       0x140746d5a                                 
  000140746c30: lea      rdx, [rbp + 0x7f]                           
  000140746c34: mov      rcx, r12                                    
  000140746c37: call     0x140585fe0                                   ; FUN_140585fe0 (312B)
  000140746c3c: mov      ebx, dword ptr [rbp + 0x7f]                 
  000140746c3f: mov      edx, ebx                                    
  000140746c41: movsxd   rax, dword ptr [rbp + 0x77]                 
  000140746c45: mov      r13d, dword ptr [r12 + 0x1a0]               
  000140746c4d: sub      edx, r13d                                   
  000140746c50: movsxd   rcx, r14d                                   
  000140746c53: imul     rcx, rax                                    
  000140746c57: xor      eax, eax                                    
  000140746c59: sar      rcx, 0xc                                    
  000140746c5d: test     edx, edx                                    
  000140746c5f: cmovg    eax, edx                                    
  000140746c62: add      eax, ecx                                    
  000140746c64: cmp      ebx, eax                                    
  000140746c66: cmovl    eax, ebx                                    
  000140746c69: mov      esi, eax                                    
  000140746c6b: sub      esi, edx                                    
  000140746c6d: je       0x140746d52                                 
  000140746c73: test     eax, eax                                    
  000140746c75: jns      0x140746c7b                                 
  000140746c77: xor      eax, eax                                    
  000140746c79: jmp      0x140746c80                                 
  000140746c7b: cmp      ebx, eax                                    
  000140746c7d: cmovl    eax, ebx                                    
  000140746c80: mov      r14d, ebx                                   
  000140746c83: sub      r14d, eax                                   
  000140746c86: mov      dword ptr [r12 + 0x1a0], r14d               
  000140746c8e: cmp      r14d, r13d                                  
  000140746c91: je       0x140746cb8                                 
  000140746c93: mov      edx, r13d                                   
  000140746c96: mov      byte ptr [rsp + 0x30], 1                    
  000140746c9b: sub      edx, r14d                                   
  000140746c9e: mov      dword ptr [rsp + 0x28], 1                   
  000140746ca6: mov      r9d, ebx                                    
  000140746ca9: mov      dword ptr [rsp + 0x20], edi                 
  000140746cad: mov      r8d, r13d                                   
  000140746cb0: mov      rcx, r12                                    
  000140746cb3: call     0x140745150                                   ; FUN_140745150 (322B)
  000140746cb8: cmp      r14d, ebx                                   
  000140746cbb: jl       0x140746cd4                                 
  000140746cbd: cmp      r13d, ebx                                   
  000140746cc0: jge      0x140746cd4                                 
  000140746cc2: test     byte ptr [r12 + 0x31], 0x30                 
  000140746cc8: jne      0x140746cd4                                 
  000140746cca: xor      edx, edx                                    
  000140746ccc: mov      rcx, r12                                    
  000140746ccf: call     0x140744160                                   ; FUN_140744160 (121B)
  000140746cd4: mov      edx, dword ptr [r12 + 0x1e8]                
  000140746cdc: test     esi, esi                                    
  000140746cde: jns      0x140746d1b                                 
  000140746ce0: mov      ecx, esi                                    
  000140746ce2: test     edx, edx                                    
  000140746ce4: jns      0x140746d01                                 
  000140746ce6: mov      eax, 0x80000000                             
  000140746ceb: sub      eax, edx                                    
  000140746ced: cmp      esi, eax                                    
  000140746cef: cmovl    ecx, eax                                    
  000140746cf2: lea      eax, [rcx + rdx]                            
  000140746cf5: mov      dl, 1                                       
  000140746cf7: mov      dword ptr [r12 + 0x1e8], eax                
  000140746cff: jmp      0x140746d54                                 
  000140746d01: lea      eax, [rdx - 0x80000000]                     
  000140746d07: cmp      esi, eax                                    
  000140746d09: cmovl    ecx, eax                                    
  000140746d0c: lea      eax, [rcx + rdx]                            
  000140746d0f: mov      dl, 1                                       
  000140746d11: mov      dword ptr [r12 + 0x1e8], eax                
  000140746d19: jmp      0x140746d54                                 
  000140746d1b: test     edx, edx                                    
  000140746d1d: jns      0x140746d3a                                 
  000140746d1f: lea      eax, [rdx + 0x7fffffff]                     
  000140746d25: mov      ecx, esi                                    
  000140746d27: cmp      esi, eax                                    
  000140746d29: cmovl    ecx, eax                                    
  000140746d2c: add      ecx, edx                                    
  000140746d2e: mov      dl, 1                                       
  000140746d30: mov      dword ptr [r12 + 0x1e8], ecx                
  000140746d38: jmp      0x140746d54                                 
  000140746d3a: mov      eax, r15d                                   
  000140746d3d: sub      eax, edx                                    
  000140746d3f: cmp      esi, eax                                    
  000140746d41: cmovl    eax, esi                                    
  000140746d44: add      eax, edx                                    
  000140746d46: mov      dl, 1                                       
  000140746d48: mov      dword ptr [r12 + 0x1e8], eax                
  000140746d50: jmp      0x140746d54                                 
  000140746d52: xor      dl, dl                                      
  000140746d54: mov      r9d, 8                                      
  000140746d5a: mov      r8d, 0x10                                   
  000140746d60: cmp      byte ptr [rbp + 0x6f], dl                   
  000140746d63: je       0x140746dfd                                 
  000140746d69: movzx    ecx, byte ptr [r12 + 0x39]                  
  000140746d6f: lea      rbx, [rip + 0x3c238fa]                        ; 0x14436a670 DAT_14436a670 (.bss)
  000140746d76: movzx    eax, cl                                     
  000140746d79: or       cl, 0x20                                    
  000140746d7c: and      al, 0xdf                                    
  000140746d7e: movzx    ecx, cl                                     
  000140746d81: test     dl, dl                                      
  000140746d83: movzx    eax, al                                     
  000140746d86: lea      rdx, [rbp + 0x7f]                           
  000140746d8a: cmove    ecx, eax                                    
  000140746d8d: lea      rax, [rip + 0x3c2385c]                        ; 0x14436a5f0 DAT_14436a5f0 (.bss)
  000140746d94: mov      byte ptr [r12 + 0x39], cl                   
  000140746d99: cmove    rbx, rax                                    
  000140746d9d: test     byte ptr [r12 + 0x32], 2                    
  000140746da3: mov      rcx, r8                                     
  000140746da6: mov      r14, qword ptr [r12 + 0x190]                
  000140746dae: cmove    rcx, r9                                     
  000140746db2: add      rcx, r12                                    
  000140746db5: call     0x142380b90                                   ; FUN_142380b90 (59B)
  000140746dba: mov      rdx, rax                                    
  000140746dbd: mov      qword ptr [rbp + 0x6f], rdi                 
  000140746dc1: lea      rcx, [rbp + 0x6f]                           
  000140746dc5: call     0x140545410                                   ; FUN_140545410 (202B)
  000140746dca: mov      r8, rbx                                     
  000140746dcd: lea      rdx, [rbp + 0x6f]                           
  000140746dd1: lea      rcx, [rbp - 0x29]                           
  000140746dd5: call     0x141c88d40                                   ; FUN_141c88d40 (121B)
  000140746dda: mov      rdx, rax                                    
  000140746ddd: mov      rcx, r14                                    
  000140746de0: call     0x141ccd450                                   ; FUN_141ccd450 (243B)
  000140746de5: lea      rcx, [rbp - 0x29]                           
  000140746de9: call     0x141c89410                                   ; FUN_141c89410 (81B)
  000140746dee: mov      rcx, qword ptr [rbp + 0x6f]                 
  000140746df2: test     rcx, rcx                                    
  000140746df5: je       0x140746dfd                                 
  000140746df7: mov      rax, qword ptr [rcx]                        
  000140746dfa: call     qword ptr [rax + 0x18]                      
  000140746dfd: movzx    r14d, byte ptr [r12 + 0x39]                 
  000140746e03: xor      r13b, r13b                                  
  000140746e06: shr      r14b, 6                                     
  000140746e0a: and      r14b, 1                                     
  000140746e0e: cmp      byte ptr [r12 + 0x4f], dil                  
  000140746e13: jg       0x140746fab                                 
  000140746e19: mov      r8d, 8                                      
  000140746e1f: cmp      byte ptr [r12 + 0x11f], dil                 
  000140746e27: jl       0x140746fb1                                 
  000140746e2d: test     byte ptr [r12 + 0x32], 0x20                 
  000140746e33: mov      eax, 0x10                                   
  000140746e38: cmove    eax, r8d                                    
  000140746e3c: mov      rax, qword ptr [rax + r12]                  
  000140746e40: mov      rcx, rax                                    
  000140746e43: shl      rax, 5                                      
  000140746e47: shr      rcx, 0x3b                                   
  000140746e4b: mov      rax, qword ptr [rax + 0x18]                 
  000140746e4f: mov      rdx, qword ptr [rax + rcx*8]                
  000140746e53: mov      eax, dword ptr [rdx + 0x11c]                
  000140746e59: add      eax, dword ptr [r12 + 0x1d4]                
  000140746e61: movsxd   rbx, eax                                    
  000140746e64: movsxd   rax, dword ptr [r12 + 0x1e0]                
  000140746e6c: imul     rbx, rax                                    
  000140746e70: sar      rbx, 0xc                                    
  000140746e74: test     ebx, ebx                                    
  000140746e76: je       0x140746fb1                                 
  000140746e7c: jns      0x140746e8a                                 
  000140746e7e: cmp      byte ptr [rbp + 0x67], dil                  
  000140746e82: jne      0x140746fb1                                 
  000140746e88: test     ebx, ebx                                    
  000140746e8a: jle      0x140746eb9                                 
  000140746e8c: cmp      dword ptr [r12 + 0x1a4], edi                
  000140746e94: jle      0x140746fb1                                 
  000140746e9a: test     byte ptr [r12 + 0x33], 0x40                 
  000140746ea0: je       0x140746eb9                                 
  000140746ea2: mov      eax, dword ptr [r12 + 0x214]                
  000140746eaa: shl      eax, 4                                      
  000140746ead: cmp      eax, dword ptr [rdx + 0x118]                
  000140746eb3: jl       0x140746fb1                                 
  000140746eb9: lea      rdx, [rbp + 0x6f]                           
  000140746ebd: mov      rcx, r12                                    
  000140746ec0: call     0x1405820c0                                   ; FUN_1405820c0 (310B)
  000140746ec5: mov      r9d, dword ptr [rbp + 0x6f]                 
  000140746ec9: mov      edx, r9d                                    
  000140746ecc: movsxd   rax, dword ptr [rbp + 0x77]                 
  000140746ed0: mov      r8d, dword ptr [r12 + 0x1a4]                
  000140746ed8: sub      edx, r8d                                    
  000140746edb: movsxd   rcx, ebx                                    
  000140746ede: imul     rcx, rax                                    
  000140746ee2: xor      eax, eax                                    
  000140746ee4: sar      rcx, 0xc                                    
  000140746ee8: test     edx, edx                                    
  000140746eea: cmovg    eax, edx                                    
  000140746eed: add      eax, ecx                                    
  000140746eef: cmp      r9d, eax                                    
  000140746ef2: cmovl    eax, r9d                                    
  000140746ef6: mov      edi, eax                                    
  000140746ef8: sub      edi, edx                                    
  000140746efa: je       0x140746fab                                 
  000140746f00: test     eax, eax                                    
  000140746f02: jns      0x140746f08                                 
  000140746f04: xor      eax, eax                                    
  000140746f06: jmp      0x140746f0f                                 
  000140746f08: cmp      r9d, eax                                    
  000140746f0b: cmovl    eax, r9d                                    
  000140746f0f: mov      ecx, r9d                                    
  000140746f12: sub      ecx, eax                                    
  000140746f14: mov      dword ptr [r12 + 0x1a4], ecx                
  000140746f1c: cmp      ecx, r8d                                    
  000140746f1f: je       0x140746f43                                 
  000140746f21: mov      edx, r8d                                    
  000140746f24: mov      byte ptr [rsp + 0x30], 1                    
  000140746f29: sub      edx, ecx                                    
  000140746f2b: mov      dword ptr [rsp + 0x28], 9                   
  000140746f33: mov      rcx, r12                                    
  000140746f36: mov      dword ptr [rsp + 0x20], 8                   
  000140746f3e: call     0x140745150                                   ; FUN_140745150 (322B)
  000140746f43: mov      edx, dword ptr [r12 + 0x1ec]                
  000140746f4b: test     edi, edi                                    
  000140746f4d: jns      0x140746f76                                 
  000140746f4f: mov      ecx, edi                                    
  000140746f51: test     edx, edx                                    
  000140746f53: jns      0x140746f5e                                 
  000140746f55: mov      eax, 0x80000000                             
  000140746f5a: sub      eax, edx                                    
  000140746f5c: jmp      0x140746f64                                 
  000140746f5e: lea      eax, [rdx - 0x80000000]                     
  000140746f64: cmp      edi, eax                                    
  000140746f66: cmovl    ecx, eax                                    
  000140746f69: lea      eax, [rdx + rcx]                            
  000140746f6c: mov      dword ptr [r12 + 0x1ec], eax                
  000140746f74: jmp      0x140746fa8                                 
  000140746f76: test     edx, edx                                    
  000140746f78: jns      0x140746f93                                 
  000140746f7a: lea      eax, [rdx + 0x7fffffff]                     
  000140746f80: mov      ecx, edi                                    
  000140746f82: cmp      edi, eax                                    
  000140746f84: cmovl    ecx, eax                                    
  000140746f87: add      ecx, edx                                    
  000140746f89: mov      dword ptr [r12 + 0x1ec], ecx                
  000140746f91: jmp      0x140746fa8                                 
  000140746f93: sub      r15d, edx                                   
  000140746f96: cmp      edi, r15d                                   
  000140746f99: cmovl    r15d, edi                                   
  000140746f9d: add      r15d, edx                                   
  000140746fa0: mov      dword ptr [r12 + 0x1ec], r15d               
  000140746fa8: mov      r13b, 1                                     
  000140746fab: mov      r8d, 8                                      
  000140746fb1: cmp      r14b, r13b                                  
  000140746fb4: je       0x140747055                                 
  000140746fba: movzx    ecx, byte ptr [r12 + 0x39]                  
  000140746fc0: lea      rbx, [rip + 0x3c236d1]                        ; 0x14436a698 DAT_14436a698 (.bss)
  000140746fc7: movzx    eax, cl                                     
  000140746fca: lea      rdx, [rbp + 0x7f]                           
  000140746fce: or       cl, 0x40                                    
  000140746fd1: and      al, 0xbf                                    
  000140746fd3: movzx    ecx, cl                                     
  000140746fd6: test     r13b, r13b                                  
  000140746fd9: movzx    eax, al                                     
  000140746fdc: cmove    ecx, eax                                    
  000140746fdf: lea      rax, [rip + 0x3c23632]                        ; 0x14436a618 DAT_14436a618 (.bss)
  000140746fe6: mov      byte ptr [r12 + 0x39], cl                   
  000140746feb: cmove    rbx, rax                                    
  000140746fef: test     byte ptr [r12 + 0x32], 2                    
  000140746ff5: mov      ecx, 0x10                                   
  000140746ffa: mov      r14, qword ptr [r12 + 0x190]                
  000140747002: cmove    rcx, r8                                     
  000140747006: add      rcx, r12                                    
  000140747009: call     0x142380b90                                   ; FUN_142380b90 (59B)
  00014074700e: mov      rdx, rax                                    
  000140747011: mov      qword ptr [rbp + 0x6f], 0                   
  000140747019: lea      rcx, [rbp + 0x6f]                           
  00014074701d: call     0x140545410                                   ; FUN_140545410 (202B)
  000140747022: mov      r8, rbx                                     
  000140747025: lea      rdx, [rbp + 0x6f]                           
  000140747029: lea      rcx, [rbp - 0x29]                           
  00014074702d: call     0x141c88d40                                   ; FUN_141c88d40 (121B)
  000140747032: mov      rdx, rax                                    
  000140747035: mov      rcx, r14                                    
  000140747038: call     0x141ccd450                                   ; FUN_141ccd450 (243B)
  00014074703d: lea      rcx, [rbp - 0x29]                           
  000140747041: call     0x141c89410                                   ; FUN_141c89410 (81B)
  000140747046: mov      rcx, qword ptr [rbp + 0x6f]                 
  00014074704a: test     rcx, rcx                                    
  00014074704d: je       0x140747055                                 
  00014074704f: mov      rax, qword ptr [rcx]                        
  000140747052: call     qword ptr [rax + 0x18]                      
  000140747055: movzx    r13d, byte ptr [r12 + 0x39]                 
  00014074705b: shr      r13b, 7                                     
  00014074705f: mov      byte ptr [rbp + 0x6f], r13b                 
  000140747063: xor      r13b, r13b                                  
  000140747066: cmp      byte ptr [r12 + 0x50], r13b                 
  00014074706b: jg       0x1407471e9                                 
  000140747071: test     byte ptr [r12 + 0x120], 1                   
  00014074707a: mov      r8d, 0x10                                   
  000140747080: lea      r9d, [r8 - 8]                               
  000140747084: jne      0x1407471f3                                 
  00014074708a: test     byte ptr [r12 + 0x32], 0x20                 
  000140747090: mov      eax, r8d                                    
  000140747093: cmove    eax, r9d                                    
  000140747097: mov      rax, qword ptr [rax + r12]                  
  00014074709b: mov      rcx, rax                                    
  00014074709e: shl      rax, 5                                      
  0001407470a2: shr      rcx, 0x3b                                   
  0001407470a6: mov      rax, qword ptr [rax + 0x18]                 
  0001407470aa: mov      rdx, qword ptr [rax + rcx*8]                
  0001407470ae: mov      eax, dword ptr [rdx + 0xe4]                 
  0001407470b4: add      eax, dword ptr [r12 + 0x1d8]                
  0001407470bc: movsxd   rbx, eax                                    
  0001407470bf: movsxd   rax, dword ptr [r12 + 0x1e4]                
  0001407470c7: imul     rbx, rax                                    
  0001407470cb: sar      rbx, 0xc                                    
  0001407470cf: test     ebx, ebx                                    
  0001407470d1: je       0x1407471f3                                 
  0001407470d7: jns      0x1407470f4                                 
  0001407470d9: cmp      byte ptr [rbp + 0x67], r13b                 
  0001407470dd: jne      0x1407471f3                                 
  0001407470e3: cmp      dword ptr [r12 + 0x1a8], 0                  
  0001407470ec: jle      0x1407471f3                                 
  0001407470f2: jmp      0x140747115                                 
  0001407470f4: jle      0x140747115                                 
  0001407470f6: test     byte ptr [r12 + 0x33], 0x40                 
  0001407470fc: je       0x140747115                                 
  0001407470fe: mov      eax, dword ptr [r12 + 0x214]                
  000140747106: shl      eax, 4                                      
  000140747109: cmp      eax, dword ptr [rdx + 0xe0]                 
  00014074710f: jl       0x1407471f3                                 
  000140747115: lea      rdx, [rbp + 0x67]                           
  000140747119: mov      rcx, r12                                    
  00014074711c: call     0x140744cb0                                   ; FUN_140744cb0 (245B)
  000140747121: mov      r15d, dword ptr [r12 + 0x1a8]               
  000140747129: movsxd   rax, dword ptr [rbp + 0x77]                 
  00014074712d: movsxd   r14, dword ptr [rbp + 0x67]                 
  000140747131: movsxd   rbx, ebx                                    
  000140747134: imul     rbx, rax                                    
  000140747138: xor      eax, eax                                    
  00014074713a: sar      rbx, 0xc                                    
  00014074713e: test     r15d, r15d                                  
  000140747141: cmovg    eax, r15d                                   
  000140747145: add      ebx, eax                                    
  000140747147: cmp      r14d, ebx                                   
  00014074714a: cmovl    ebx, r14d                                   
  00014074714e: cmp      ebx, r15d                                   
  000140747151: je       0x1407471e9                                 
  000140747157: test     ebx, ebx                                    
  000140747159: jns      0x14074715f                                 
  00014074715b: xor      ebx, ebx                                    
  00014074715d: jmp      0x140747166                                 
  00014074715f: cmp      r14d, ebx                                   
  000140747162: cmovl    ebx, r14d                                   
  000140747166: mov      dword ptr [r12 + 0x1a8], ebx                
  00014074716e: cmp      ebx, r15d                                   
  000140747171: je       0x1407471e6                                 
  000140747173: sub      ebx, r15d                                   
  000140747176: je       0x1407471e6                                 
  000140747178: test     r14d, r14d                                  
  00014074717b: je       0x1407471e6                                 
  00014074717d: call     0x14065f650                                 
  000140747182: mov      edx, 0x4e                                   
  000140747187: mov      rcx, rax                                    
  00014074718a: call     0x14065ffe0                                 
  00014074718f: test     al, al                                      
  000140747191: je       0x1407471e6                                 
  000140747193: mov      eax, dword ptr [r12]                        
  000140747197: lea      rcx, [rbp + 0x67]                           
  00014074719b: mov      r8d, ebx                                    
  00014074719e: mov      dword ptr [rbp + 0x67], eax                 
  0001407471a1: mov      edx, 4                                      
  0001407471a6: call     0x140775df0                                   ; FUN_140775df0 (96B)
  0001407471ab: mov      ecx, r14d                                   
  0001407471ae: sub      ecx, r15d                                   
  0001407471b1: lea      eax, [rcx + rbx]                            
  0001407471b4: cdqe                                                 
  0001407471b6: shl      rax, 0xc                                    
  0001407471ba: cqo                                                  
  0001407471bc: idiv     r14                                         
  0001407471bf: mov      r8, rax                                     
  0001407471c2: movsxd   rax, ecx                                    
  0001407471c5: mov      ecx, dword ptr [r12]                        
  0001407471c9: shl      rax, 0xc                                    
  0001407471cd: cqo                                                  
  0001407471cf: mov      dword ptr [rbp + 0x67], ecx                 
  0001407471d2: idiv     r14                                         
  0001407471d5: mov      edx, 5                                      
  0001407471da: lea      rcx, [rbp + 0x67]                           
  0001407471de: sub      r8d, eax                                    
  0001407471e1: call     0x140775df0                                   ; FUN_140775df0 (96B)
  0001407471e6: mov      r13b, 1                                     
  0001407471e9: mov      r8d, 0x10                                   
  0001407471ef: lea      r9d, [r8 - 8]                               
  0001407471f3: mov      r15, qword ptr [rsp + 0x88]                 
  0001407471fb: cmp      byte ptr [rbp + 0x6f], r13b                 
  0001407471ff: je       0x14074729c                                 

=== FUN_140748d30 @ 0x140748d30 [0x140748d30..0x1407492e2, total=1458B, showing=1458B] ===
  000140748d30: mov      rax, rsp                                    
  000140748d33: mov      qword ptr [rax + 0x20], r9                  
  000140748d37: mov      qword ptr [rax + 0x10], rdx                 
  000140748d3b: mov      qword ptr [rax + 8], rcx                    
  000140748d3f: push     rbx                                         
  000140748d40: push     rbp                                         
  000140748d41: push     rsi                                         
  000140748d42: push     rdi                                         
  000140748d43: push     r12                                         
  000140748d45: push     r13                                         
  000140748d47: push     r14                                         
  000140748d49: push     r15                                         
  000140748d4b: sub      rsp, 0x68                                   
  000140748d4f: mov      rbp, qword ptr [r9]                         
  000140748d52: xor      edi, edi                                    
  000140748d54: xor      r13d, r13d                                  
  000140748d57: shl      rbp, 5                                      
  000140748d5b: mov      dword ptr [rax - 0x78], 0                   
  000140748d62: mov      r12, r8                                     
  000140748d65: mov      dword ptr [rax - 0x70], edi                 
  000140748d68: mov      qword ptr [rax - 0x60], r13                 
  000140748d6c: mov      dword ptr [rax - 0x68], edi                 
  000140748d6f: mov      dword ptr [rax - 0x58], edi                 
  000140748d72: mov      dword ptr [rax - 0x64], 0x20                
  000140748d79: test     rbp, rbp                                    
  000140748d7c: je       0x140748ebd                                 
  000140748d82: mov      eax, dword ptr [rbp + 0x4f8]                
  000140748d88: test     eax, eax                                    
  000140748d8a: je       0x140748ebd                                 
  000140748d90: xor      r14d, r14d                                  
  000140748d93: mov      r15d, eax                                   
  000140748d96: nop      word ptr [rax + rax]                        
  000140748da0: mov      rcx, qword ptr [rbp + 0x508]                
  000140748da7: add      rcx, r14                                    
  000140748daa: cmp      qword ptr [rcx], 0                          
  000140748dae: je       0x140748eaf                                 
  000140748db4: call     0x1401fde80                                   ; FUN_1401fde80 (54B)
  000140748db9: test     rax, rax                                    
  000140748dbc: je       0x140748eaf                                 
  000140748dc2: mov      rax, qword ptr [rbp + 0x508]                
  000140748dc9: mov      rsi, qword ptr [r14 + rax]                  
  000140748dcd: test     rsi, rsi                                    
  000140748dd0: je       0x140748e42                                 
  000140748dd2: movzx    ebx, word ptr [rsi + 0x40]                  
  000140748dd6: mov      rcx, rsi                                    
  000140748dd9: call     0x14166d6c0                                 
  000140748dde: mov      r8d, eax                                    
  000140748de1: test     edi, edi                                    
  000140748de3: je       0x140748e42                                 
  000140748de5: lea      edx, [rdi - 1]                              
  000140748de8: and      rdx, r8                                     
  000140748deb: mov      rdx, qword ptr [r13 + rdx*8]                
  000140748df0: test     rdx, rdx                                    
  000140748df3: je       0x140748e42                                 
  000140748df5: mov      rdx, qword ptr [rdx]                        
  000140748df8: and      rdx, 0xfffffffffffffffe                     
  000140748dfc: mov      rcx, rdx                                    
  000140748dff: je       0x140748e42                                 
  000140748e01: mov      r9, qword ptr [rip + 0x3454f48]               ; 0x143b9dd50 DAT_143b9dd50 (.data, init=0xffffffffffffffff)
  000140748e08: nop      dword ptr [rax + rax]                       
  000140748e10: mov      rdi, rcx                                    
  000140748e13: sub      rdi, r9                                     
  000140748e16: cmp      dword ptr [rdi], r8d                        
  000140748e19: jne      0x140748e20                                 
  000140748e1b: cmp      dword ptr [rdi + 4], ebx                    
  000140748e1e: je       0x140748e3d                                 
  000140748e20: cmp      rcx, -1                                     
  000140748e24: je       0x140748e38                                 
  000140748e26: test     byte ptr [rcx], 1                           
  000140748e29: jne      0x140748e42                                 
  000140748e2b: mov      rax, qword ptr [rcx]                        
  000140748e2e: mov      rcx, rax                                    
  000140748e31: test     rax, rax                                    
  000140748e34: jne      0x140748e10                                 
  000140748e36: jmp      0x140748e42                                 
  000140748e38: mov      rcx, rdx                                    
  000140748e3b: jmp      0x140748e10                                 
  000140748e3d: test     rdi, rdi                                    
  000140748e40: jne      0x140748ea8                                 
  000140748e42: mov      ecx, 0x20                                   
  000140748e47: call     0x1413bfd00                                 
  000140748e4c: mov      rdi, rax                                    
  000140748e4f: test     rax, rax                                    
  000140748e52: je       0x140748e8d                                 
  000140748e54: mov      qword ptr [rax], 0                          
  000140748e5b: mov      rcx, rsi                                    
  000140748e5e: mov      qword ptr [rax + 8], 0                      
  000140748e66: mov      qword ptr [rip + 0x3454edf], 8                ; 0x143b9dd50 DAT_143b9dd50 (.data, init=0xffffffffffffffff)
  000140748e71: mov      qword ptr [rax + 0x10], rsi                 
  000140748e75: mov      qword ptr [rax + 0x18], 0                   
  000140748e7d: movzx    edx, word ptr [rsi + 0x40]                  
  000140748e81: mov      dword ptr [rax + 4], edx                    
  000140748e84: call     0x14166d6c0                                 
  000140748e89: mov      dword ptr [rdi], eax                        
  000140748e8b: jmp      0x140748e8f                                 
  000140748e8d: xor      edi, edi                                    
  000140748e8f: mov      rdx, rdi                                    
  000140748e92: lea      rcx, [rsp + 0x30]                           
  000140748e97: call     0x14058cad0                                   ; FUN_14058cad0 (267B)
  000140748e9c: mov      eax, dword ptr [rsp + 0x50]                 
  000140748ea0: mov      r13, qword ptr [rsp + 0x48]                 
  000140748ea5: mov      dword ptr [rdi + 0x1c], eax                 
  000140748ea8: inc      dword ptr [rdi + 0x18]                      
  000140748eab: mov      edi, dword ptr [rsp + 0x38]                 
  000140748eaf: add      r14, 0x10                                   
  000140748eb3: sub      r15, 1                                      
  000140748eb7: jne      0x140748da0                                 
  000140748ebd: mov      rbp, qword ptr [r12]                        
  000140748ec1: shl      rbp, 5                                      
  000140748ec5: test     rbp, rbp                                    
  000140748ec8: je       0x140748ffd                                 
  000140748ece: mov      eax, dword ptr [rbp + 0x4f8]                
  000140748ed4: test     eax, eax                                    
  000140748ed6: je       0x140748ffd                                 
  000140748edc: xor      r14d, r14d                                  
  000140748edf: mov      r15d, eax                                   
  000140748ee2: mov      rcx, qword ptr [rbp + 0x508]                
  000140748ee9: add      rcx, r14                                    
  000140748eec: cmp      qword ptr [rcx], 0                          
  000140748ef0: je       0x140748feb                                 
  000140748ef6: call     0x1401fde80                                   ; FUN_1401fde80 (54B)
  000140748efb: test     rax, rax                                    
  000140748efe: je       0x140748feb                                 
  000140748f04: mov      rax, qword ptr [rbp + 0x508]                
  000140748f0b: mov      rsi, qword ptr [r14 + rax]                  
  000140748f0f: test     rsi, rsi                                    
  000140748f12: je       0x140748f82                                 
  000140748f14: movzx    ebx, word ptr [rsi + 0x40]                  
  000140748f18: mov      rcx, rsi                                    
  000140748f1b: call     0x14166d6c0                                 
  000140748f20: mov      r8d, eax                                    
  000140748f23: test     edi, edi                                    
  000140748f25: je       0x140748f82                                 
  000140748f27: lea      edx, [rdi - 1]                              
  000140748f2a: and      rdx, r8                                     
  000140748f2d: mov      rdx, qword ptr [r13 + rdx*8]                
  000140748f32: test     rdx, rdx                                    
  000140748f35: je       0x140748f82                                 
  000140748f37: mov      rdx, qword ptr [rdx]                        
  000140748f3a: and      rdx, 0xfffffffffffffffe                     
  000140748f3e: mov      rcx, rdx                                    
  000140748f41: je       0x140748f82                                 
  000140748f43: mov      r9, qword ptr [rip + 0x3454e06]               ; 0x143b9dd50 DAT_143b9dd50 (.data, init=0xffffffffffffffff)
  000140748f4a: nop      word ptr [rax + rax]                        
  000140748f50: mov      rdi, rcx                                    
  000140748f53: sub      rdi, r9                                     
  000140748f56: cmp      dword ptr [rdi], r8d                        
  000140748f59: jne      0x140748f60                                 
  000140748f5b: cmp      dword ptr [rdi + 4], ebx                    
  000140748f5e: je       0x140748f7d                                 
  000140748f60: cmp      rcx, -1                                     
  000140748f64: je       0x140748f78                                 
  000140748f66: test     byte ptr [rcx], 1                           
  000140748f69: jne      0x140748f82                                 
  000140748f6b: mov      rax, qword ptr [rcx]                        
  000140748f6e: mov      rcx, rax                                    
  000140748f71: test     rax, rax                                    
  000140748f74: jne      0x140748f50                                 
  000140748f76: jmp      0x140748f82                                 
  000140748f78: mov      rcx, rdx                                    
  000140748f7b: jmp      0x140748f50                                 
  000140748f7d: test     rdi, rdi                                    
  000140748f80: jne      0x140748fe8                                 
  000140748f82: mov      ecx, 0x20                                   
  000140748f87: call     0x1413bfd00                                 
  000140748f8c: mov      rdi, rax                                    
  000140748f8f: test     rax, rax                                    
  000140748f92: je       0x140748fcd                                 
  000140748f94: mov      qword ptr [rax], 0                          
  000140748f9b: mov      rcx, rsi                                    
  000140748f9e: mov      qword ptr [rax + 8], 0                      
  000140748fa6: mov      qword ptr [rip + 0x3454d9f], 8                ; 0x143b9dd50 DAT_143b9dd50 (.data, init=0xffffffffffffffff)
  000140748fb1: mov      qword ptr [rax + 0x10], rsi                 
  000140748fb5: mov      qword ptr [rax + 0x18], 0                   
  000140748fbd: movzx    eax, word ptr [rsi + 0x40]                  
  000140748fc1: mov      dword ptr [rdi + 4], eax                    
  000140748fc4: call     0x14166d6c0                                 
  000140748fc9: mov      dword ptr [rdi], eax                        
  000140748fcb: jmp      0x140748fcf                                 
  000140748fcd: xor      edi, edi                                    
  000140748fcf: mov      rdx, rdi                                    
  000140748fd2: lea      rcx, [rsp + 0x30]                           
  000140748fd7: call     0x14058cad0                                   ; FUN_14058cad0 (267B)
  000140748fdc: mov      eax, dword ptr [rsp + 0x50]                 
  000140748fe0: mov      r13, qword ptr [rsp + 0x48]                 
  000140748fe5: mov      dword ptr [rdi + 0x1c], eax                 
  000140748fe8: dec      dword ptr [rdi + 0x18]                      
  000140748feb: mov      edi, dword ptr [rsp + 0x38]                 
  000140748fef: add      r14, 0x10                                   
  000140748ff3: sub      r15, 1                                      
  000140748ff7: jne      0x140748ee2                                 
  000140748ffd: mov      rbx, qword ptr [rsp + 0xc8]                 
  000140749005: mov      rax, qword ptr [rbx]                        
  000140749008: shl      rax, 5                                      
  00014074900c: test     rax, rax                                    
  00014074900f: je       0x140749019                                 
  000140749011: mov      ebp, dword ptr [rax + 0x4f8]                
  000140749017: jmp      0x14074901b                                 
  000140749019: xor      ebp, ebp                                    
  00014074901b: mov      rsi, qword ptr [rsp + 0xb0]                 
  000140749023: mov      eax, dword ptr [rsi + 0x10]                 
  000140749026: mov      dword ptr [rsp + 0xc0], eax                 
  00014074902d: test     eax, eax                                    
  00014074902f: je       0x1407492ab                                 
  000140749035: xor      r15d, r15d                                  
  000140749038: mov      r13d, eax                                   
  00014074903b: nop      dword ptr [rax + rax]                       
  000140749040: mov      rax, qword ptr [rsi + 0x20]                 
  000140749044: xor      esi, esi                                    
  000140749046: mov      r14, qword ptr [r15 + rax]                  
  00014074904a: mov      byte ptr [r14 + 0x4f], 0xff                 
  00014074904f: test     ebp, ebp                                    
  000140749051: je       0x1407490bf                                 
  000140749053: nop      dword ptr [rax]                             
  000140749057: nop      word ptr [rax + rax]                        
  000140749060: lea      rdx, [rsp + 0x28]                           
  000140749065: lea      rcx, [r14 + 8]                              
  000140749069: call     0x142387400                                   ; FUN_142387400 (59B)
  00014074906e: mov      rdx, qword ptr [rbx]                        
  000140749071: mov      rdi, rax                                    
  000140749074: shl      rdx, 5                                      
  000140749078: mov      ecx, esi                                    
  00014074907a: shl      rcx, 4                                      
  00014074907e: add      rcx, qword ptr [rdx + 0x508]                
  000140749085: call     0x141675e10                                 
  00014074908a: mov      rcx, rdi                                    
  00014074908d: movzx    ebx, ax                                     
  000140749090: call     0x141675e10                                 
  000140749095: cmp      ax, bx                                      
  000140749098: je       0x1407490b3                                 
  00014074909a: mov      rax, qword ptr [r14]                        
  00014074909d: mov      rcx, r14                                    
  0001407490a0: call     qword ptr [rax + 0x58]                      
  0001407490a3: mov      rbx, qword ptr [rsp + 0xc8]                 
  0001407490ab: inc      esi                                         
  0001407490ad: cmp      esi, ebp                                    
  0001407490af: jb       0x140749060                                 
  0001407490b1: jmp      0x1407490b7                                 
  0001407490b3: mov      byte ptr [r14 + 0x4f], sil                  
  0001407490b7: mov      rbx, qword ptr [rsp + 0xc8]                 
  0001407490bf: mov      rsi, qword ptr [rsp + 0xb0]                 
  0001407490c7: add      r15, 8                                      
  0001407490cb: sub      r13, 1                                      
  0001407490cf: jne      0x140749040                                 
  0001407490d5: or       dword ptr [rsi + 8], 4                      
  0001407490d9: mov      rcx, rsi                                    
  0001407490dc: call     0x140748b00                                   ; FUN_140748b00 (28B)
  0001407490e1: xor      r14d, r14d                                  
  0001407490e4: mov      qword ptr [rsp + 0x20], r14                 
  0001407490e9: xor      r12d, r12d                                  
  0001407490ec: nop      dword ptr [rax]                             
  0001407490f0: mov      rax, qword ptr [rsi + 0x20]                 
  0001407490f4: mov      r13, qword ptr [r14 + rax]                  
  0001407490f8: mov      eax, dword ptr [r13 + 0x48]                 
  0001407490fc: shr      eax, 9                                      
  0001407490ff: test     al, 1                                       
  000140749101: je       0x14074928f                                 
  000140749107: lea      rcx, [r13 + 8]                              
  00014074910b: lea      rdx, [rsp + 0x28]                           
  000140749110: call     0x142387400                                   ; FUN_142387400 (59B)
  000140749115: mov      rcx, qword ptr [rsp + 0x28]                 
  00014074911a: test     rcx, rcx                                    
  00014074911d: je       0x14074928f                                 
  000140749123: movzx    ebx, word ptr [rcx + 0x40]                  
  000140749127: call     0x14166d6c0                                 
  00014074912c: mov      r8d, eax                                    
  00014074912f: mov      eax, dword ptr [rsp + 0x38]                 
  000140749133: test     eax, eax                                    
  000140749135: je       0x14074928f                                 
  00014074913b: lea      edx, [rax - 1]                              
  00014074913e: mov      rax, qword ptr [rsp + 0x48]                 
  000140749143: and      rdx, r8                                     
  000140749146: mov      rdx, qword ptr [rax + rdx*8]                
  00014074914a: test     rdx, rdx                                    
  00014074914d: je       0x14074928f                                 
  000140749153: mov      rdx, qword ptr [rdx]                        
  000140749156: and      rdx, 0xfffffffffffffffe                     
  00014074915a: mov      rcx, rdx                                    
  00014074915d: je       0x14074928f                                 
  000140749163: mov      r9, qword ptr [rip + 0x3454be6]               ; 0x143b9dd50 DAT_143b9dd50 (.data, init=0xffffffffffffffff)
  00014074916a: nop      word ptr [rax + rax]                        
  000140749170: mov      rdi, rcx                                    
  000140749173: sub      rdi, r9                                     
  000140749176: cmp      dword ptr [rdi], r8d                        
  000140749179: jne      0x140749180                                 
  00014074917b: cmp      dword ptr [rdi + 4], ebx                    
  00014074917e: je       0x1407491a4                                 
  000140749180: cmp      rcx, -1                                     
  000140749184: je       0x14074919f                                 
  000140749186: test     byte ptr [rcx], 1                           
  000140749189: jne      0x14074928f                                 
  00014074918f: mov      rax, qword ptr [rcx]                        
  000140749192: mov      rcx, rax                                    
  000140749195: test     rax, rax                                    
  000140749198: jne      0x140749170                                 
  00014074919a: jmp      0x14074928f                                 
  00014074919f: mov      rcx, rdx                                    
  0001407491a2: jmp      0x140749170                                 
  0001407491a4: test     rdi, rdi                                    
  0001407491a7: je       0x14074928f                                 
  0001407491ad: mov      eax, dword ptr [rdi + 0x18]                 
  0001407491b0: test     eax, eax                                    
  0001407491b2: jns      0x1407491d1                                 
  0001407491b4: mov      rcx, qword ptr [rsi]                        
  0001407491b7: mov      eax, r12d                                   
  0001407491ba: btr      rcx, rax                                    
  0001407491be: mov      qword ptr [rsi], rcx                        
  0001407491c1: and      dword ptr [r13 + 0x48], 0xfffffbff          
  0001407491c9: inc      dword ptr [rdi + 0x18]                      
  0001407491cc: jmp      0x14074928f                                 
  0001407491d1: jle      0x14074928f                                 
  0001407491d7: mov      rcx, qword ptr [rsp + 0xc8]                 
  0001407491df: xor      r15d, r15d                                  
  0001407491e2: xor      esi, esi                                    
  0001407491e4: mov      rax, qword ptr [rcx]                        
  0001407491e7: shl      rax, 5                                      
  0001407491eb: mov      ebp, dword ptr [rax + 0x4f8]                
  0001407491f1: test     ebp, ebp                                    
  0001407491f3: je       0x140749278                                 
  0001407491f9: nop      dword ptr [rax]                             
  000140749200: mov      rax, qword ptr [rcx]                        
  000140749203: shl      rax, 5                                      
  000140749207: mov      r14d, esi                                   
  00014074920a: shl      r14, 4                                      
  00014074920e: mov      rcx, qword ptr [rax + 0x508]                
  000140749215: add      rcx, r14                                    
  000140749218: call     0x141675e10                                 
  00014074921d: lea      rcx, [rsp + 0x28]                           
  000140749222: movzx    ebx, ax                                     
  000140749225: call     0x141675e10                                 
  00014074922a: cmp      bx, ax                                      
  00014074922d: je       0x14074923f                                 
  00014074922f: mov      rcx, qword ptr [rsp + 0xc8]                 
  000140749237: inc      esi                                         
  000140749239: cmp      esi, ebp                                    
  00014074923b: jb       0x140749200                                 
  00014074923d: jmp      0x140749273                                 
  00014074923f: mov      r9, qword ptr [rsp + 0xc8]                  
  000140749247: mov      rcx, qword ptr [rsp + 0xb8]                 
  00014074924f: add      rcx, 0x188                                  
  000140749256: mov      rax, qword ptr [r9]                         
  000140749259: shl      rax, 5                                      
  00014074925d: mov      rdx, qword ptr [rax + 0x508]                
  000140749264: add      rdx, 8                                      
  000140749268: add      rdx, r14                                    
  00014074926b: call     0x14071f7a0                                   ; FUN_14071f7a0 (58B)
  000140749270: mov      r15, rax                                    
  000140749273: mov      r14, qword ptr [rsp + 0x20]                 
  000140749278: mov      rsi, qword ptr [rsp + 0xb0]                 
  000140749280: mov      qword ptr [r13 + 0x18], r15                 
  000140749284: or       dword ptr [r13 + 0x48], 0x400               
  00014074928c: dec      dword ptr [rdi + 0x18]                      
  00014074928f: add      r14, 8                                      
  000140749293: inc      r12d                                        
  000140749296: mov      qword ptr [rsp + 0x20], r14                 
  00014074929b: cmp      r12d, dword ptr [rsp + 0xc0]                
  0001407492a3: jb       0x1407490f0                                 
  0001407492a9: jmp      0x1407492b7                                 
  0001407492ab: or       dword ptr [rsi + 8], 4                      
  0001407492af: mov      rcx, rsi                                    
  0001407492b2: call     0x140748b00                                   ; FUN_140748b00 (28B)
  0001407492b7: mov      rdx, qword ptr [rsp + 0xb8]                 
  0001407492bf: mov      rcx, rsi                                    
  0001407492c2: call     0x140749660                                   ; FUN_140749660 (179B)
  0001407492c7: lea      rcx, [rsp + 0x30]                           
  0001407492cc: call     0x140715940                                   ; FUN_140715940 (12B)
  0001407492d1: add      rsp, 0x68                                   
  0001407492d5: pop      r15                                         
  0001407492d7: pop      r14                                         
  0001407492d9: pop      r13                                         
  0001407492db: pop      r12                                         
  0001407492dd: pop      rdi                                         
  0001407492de: pop      rsi                                         
  0001407492df: pop      rbp                                         
  0001407492e0: pop      rbx                                         
  0001407492e1: ret                                                  
