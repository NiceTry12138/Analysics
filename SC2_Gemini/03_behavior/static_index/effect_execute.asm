
=== FUN_140767bb0 @ 0x140767bb0 [0x140767bb0..0x1407688e4, total=3380B, showing=2048B] ===
  000140767bb0: push     rbp                                         
  000140767bb2: push     rbx                                         
  000140767bb3: push     rsi                                         
  000140767bb4: push     rdi                                         
  000140767bb5: push     r12                                         
  000140767bb7: push     r13                                         
  000140767bb9: push     r14                                         
  000140767bbb: push     r15                                         
  000140767bbd: lea      rbp, [rsp - 0xb8]                           
  000140767bc5: sub      rsp, 0x1b8                                  
  000140767bcc: mov      rbx, rcx                                    
  000140767bcf: mov      rdx, rcx                                    
  000140767bd2: lea      rcx, [rsp + 0x70]                           
  000140767bd7: call     0x14074f5b0                                   ; FUN_14074f5b0 (190B)
  000140767bdc: mov      r11, qword ptr [rbx + 0x90]                 
  000140767be3: lea      rdi, [rip + 0x342c016]                        ; 0x143b93c00 DAT_143b93c00 (.data, init=0x2100000001)
  000140767bea: mov      rcx, qword ptr [rbx + 0x80]                 
  000140767bf1: mov      r12d, 4                                     
  000140767bf7: mov      r13, qword ptr [rbx + 0x78]                 
  000140767bfb: mov      r14, qword ptr [rbx + 0x88]                 
  000140767c02: movzx    esi, byte ptr [rbx + 0x98]                  
  000140767c09: movzx    r15d, byte ptr [rbx + 0x99]                 
  000140767c11: movzx    ebx, byte ptr [rbx + 0x9a]                  
  000140767c18: mov      byte ptr [rbp + 0x118], bl                  
  000140767c1e: mov      qword ptr [rbp + 0x10], r13                 
  000140767c22: mov      qword ptr [rsp + 0x50], rcx                 
  000140767c27: mov      qword ptr [rsp + 0x60], r14                 
  000140767c2c: mov      qword ptr [rbp - 8], r11                    
  000140767c30: mov      byte ptr [rbp + 0x108], sil                 
  000140767c37: mov      byte ptr [rbp + 0x100], r15b                
  000140767c3e: test     r11, r11                                    
  000140767c41: je       0x140767cad                                 
  000140767c43: test     bl, 0x20                                    
  000140767c46: je       0x140767cad                                 
  000140767c48: cmp      r15b, 0x10                                  
  000140767c4c: je       0x140767c87                                 
  000140767c4e: cmp      dword ptr [rbp - 0x48], r12d                
  000140767c52: jne      0x140767c87                                 
  000140767c54: mov      rax, qword ptr [rbp - 0x50]                 
  000140767c58: test     rax, rax                                    
  000140767c5b: je       0x140767c63                                 
  000140767c5d: add      rax, 0x18                                   
  000140767c61: jmp      0x140767c66                                 
  000140767c63: mov      rax, rdi                                    
  000140767c66: cmp      dword ptr [rax], r12d                       
  000140767c69: jb       0x140767c87                                 
  000140767c6b: cmp      dword ptr [rbp - 0x60], 0                   
  000140767c6f: jg       0x140767c77                                 
  000140767c71: cmp      dword ptr [rbp - 0x58], 0                   
  000140767c75: je       0x140767c87                                 
  000140767c77: lea      rdx, [rbp - 0x60]                           
  000140767c7b: mov      rcx, r11                                    
  000140767c7e: call     0x1405b40a0                                   ; FUN_1405b40a0 (78B)
  000140767c83: mov      r11, qword ptr [rbp - 8]                    
  000140767c87: mov      r8d, r12d                                   
  000140767c8a: lea      rcx, [rsp + 0x70]                           
  000140767c8f: movzx    edx, r15b                                   
  000140767c93: call     0x140767a60                                 
  000140767c98: test     al, al                                      
  000140767c9a: je       0x140767ca8                                 
  000140767c9c: lea      rdx, [rbp - 0x30]                           
  000140767ca0: mov      rcx, r11                                    
  000140767ca3: call     0x1405b4100                                   ; FUN_1405b4100 (84B)
  000140767ca8: mov      rcx, qword ptr [rsp + 0x50]                 
  000140767cad: test     bl, 0x10                                    
  000140767cb0: je       0x140767d79                                 
  000140767cb6: test     rcx, rcx                                    
  000140767cb9: je       0x140767d18                                 
  000140767cbb: cmp      r15b, 0x10                                  
  000140767cbf: je       0x140767cf3                                 
  000140767cc1: cmp      dword ptr [rbp - 0x48], 0                   
  000140767cc5: jne      0x140767cf3                                 
  000140767cc7: mov      rax, qword ptr [rbp - 0x50]                 
  000140767ccb: test     rax, rax                                    
  000140767cce: je       0x140767cd6                                 
  000140767cd0: add      rax, 0x18                                   
  000140767cd4: jmp      0x140767cd9                                 
  000140767cd6: mov      rax, rdi                                    
  000140767cd9: cmp      dword ptr [rax], r12d                       
  000140767cdc: jb       0x140767cf3                                 
  000140767cde: cmp      dword ptr [rbp - 0x60], 0                   
  000140767ce2: jg       0x140767cea                                 
  000140767ce4: cmp      dword ptr [rbp - 0x58], 0                   
  000140767ce8: je       0x140767cf3                                 
  000140767cea: lea      rdx, [rbp - 0x60]                           
  000140767cee: call     0x1405763b0                                   ; FUN_1405763b0 (84B)
  000140767cf3: xor      r8d, r8d                                    
  000140767cf6: lea      rcx, [rsp + 0x70]                           
  000140767cfb: movzx    edx, r15b                                   
  000140767cff: call     0x140767a60                                 
  000140767d04: test     al, al                                      
  000140767d06: je       0x140767d79                                 
  000140767d08: mov      rcx, qword ptr [rsp + 0x50]                 
  000140767d0d: lea      rdx, [rbp - 0x30]                           
  000140767d11: call     0x1405764c0                                   ; FUN_1405764c0 (84B)
  000140767d16: jmp      0x140767d79                                 
  000140767d18: test     r13, r13                                    
  000140767d1b: je       0x140767d79                                 
  000140767d1d: cmp      r15b, 0x10                                  
  000140767d21: je       0x140767d58                                 
  000140767d23: cmp      dword ptr [rbp - 0x48], 0                   
  000140767d27: jne      0x140767d58                                 
  000140767d29: mov      rax, qword ptr [rbp - 0x50]                 
  000140767d2d: test     rax, rax                                    
  000140767d30: je       0x140767d38                                 
  000140767d32: add      rax, 0x18                                   
  000140767d36: jmp      0x140767d3b                                 
  000140767d38: mov      rax, rdi                                    
  000140767d3b: cmp      dword ptr [rax], r12d                       
  000140767d3e: jb       0x140767d58                                 
  000140767d40: cmp      dword ptr [rbp - 0x60], 0                   
  000140767d44: jg       0x140767d4c                                 
  000140767d46: cmp      dword ptr [rbp - 0x58], 0                   
  000140767d4a: je       0x140767d58                                 
  000140767d4c: lea      rdx, [rbp - 0x60]                           
  000140767d50: mov      rcx, r13                                    
  000140767d53: call     0x1405a1ab0                                   ; FUN_1405a1ab0 (132B)
  000140767d58: xor      r8d, r8d                                    
  000140767d5b: lea      rcx, [rsp + 0x70]                           
  000140767d60: movzx    edx, r15b                                   
  000140767d64: call     0x140767a60                                 
  000140767d69: test     al, al                                      
  000140767d6b: je       0x140767d79                                 
  000140767d6d: lea      rdx, [rbp - 0x30]                           
  000140767d71: mov      rcx, r13                                    
  000140767d74: call     0x1405a1f10                                   ; FUN_1405a1f10 (132B)
  000140767d79: mov      r13d, 1                                     
  000140767d7f: test     r14, r14                                    
  000140767d82: je       0x140767f90                                 
  000140767d88: test     bl, 8                                       
  000140767d8b: je       0x140767f90                                 
  000140767d91: mov      r8d, dword ptr [rip + 0x3a71750]              ; 0x1441d94e8 DAT_1441d94e8 (.bss)
  000140767d98: movzx    r9d, byte ptr [r14 + 0x44]                  
  000140767d9d: cmp      r8d, -1                                     
  000140767da1: je       0x140767def                                 
  000140767da3: mov      ecx, dword ptr [rip + 0x3a71767]              ; 0x1441d9510 DAT_1441d9510 (.bss)
  000140767da9: mov      edx, r13d                                   
  000140767dac: add      ecx, dword ptr [rip + 0x374380e]              ; 0x143eab5c0 DAT_143eab5c0 (.bss)
  000140767db2: mov      eax, dword ptr [rip + 0x3a7175c]              ; 0x1441d9514 DAT_1441d9514 (.bss)
  000140767db8: mov      dword ptr [rbp + 0x110], ecx                
  000140767dbe: add      eax, 0x8736e0f4                             
  000140767dc3: mov      ecx, dword ptr [rip + 0x37453ef]              ; 0x143ead1b8 DAT_143ead1b8 (.bss)
  000140767dc9: add      ecx, eax                                    
  000140767dcb: mov      dword ptr [rbp + 0x114], ecx                
  000140767dd1: mov      ecx, r8d                                    
  000140767dd4: mov      rax, qword ptr [rbp + 0x110]                
  000140767ddb: and      ecx, 7                                      
  000140767dde: shl      edx, cl                                     
  000140767de0: mov      ecx, r8d                                    
  000140767de3: shr      rcx, 3                                      
  000140767de7: movzx    ecx, byte ptr [rcx + rax]                   
  000140767deb: test     cl, dl                                      
  000140767ded: je       0x140767e40                                 
  000140767def: mov      eax, dword ptr [rip + 0x3a71723]              ; 0x1441d9518 DAT_1441d9518 (.bss)
  000140767df5: xor      eax, dword ptr [rip + 0x374370d]              ; 0x143eab508 DAT_143eab508 (.bss)
  000140767dfb: mov      dword ptr [rbp + 0x110], eax                
  000140767e01: mov      eax, dword ptr [rip + 0x3a71715]              ; 0x1441d951c DAT_1441d951c (.bss)
  000140767e07: xor      eax, dword ptr [rip + 0x3744d03]              ; 0x143eacb10 DAT_143eacb10 (.bss)
  000140767e0d: xor      eax, 0x7f69e0c6                             
  000140767e12: mov      dword ptr [rbp + 0x114], eax                
  000140767e18: mov      rax, qword ptr [rbp + 0x110]                
  000140767e1f: cmp      r9b, 0x10                                   
  000140767e23: je       0x140767e31                                 
  000140767e25: mov      ecx, dword ptr [rax + 0x18]                 
  000140767e28: bt       ecx, r9d                                    
  000140767e2c: setb     al                                          
  000140767e2f: jmp      0x140767e38                                 
  000140767e31: cmp      dword ptr [rax + 0x18], 0                   
  000140767e35: setne    al                                          
  000140767e38: test     al, al                                      
  000140767e3a: jne      0x140767f34                                 
  000140767e40: xor      edi, edi                                    
  000140767e42: lea      rsi, [rbp - 0x7c]                           
  000140767e46: nop      word ptr [rax + rax]                        
  000140767e50: mov      r8d, edi                                    
  000140767e53: lea      rdx, [rsp + 0x44]                           
  000140767e58: mov      rcx, r14                                    
  000140767e5b: call     0x140744e10                                   ; FUN_140744e10 (83B)
  000140767e60: movsxd   rdx, dword ptr [rsi + 0xc]                  
  000140767e64: movsxd   rcx, dword ptr [rax]                        
  000140767e67: imul     rcx, rdx                                    
  000140767e6b: sar      rcx, 0xc                                    
  000140767e6f: add      ecx, dword ptr [rsi]                        
  000140767e71: mov      dword ptr [rbp + 0x110], ecx                
  000140767e77: je       0x140767f18                                 
  000140767e7d: mov      ecx, edi                                    
  000140767e7f: test     edi, edi                                    
  000140767e81: je       0x140767ea7                                 
  000140767e83: sub      ecx, r13d                                   
  000140767e86: je       0x140767e9a                                 
  000140767e88: cmp      ecx, r13d                                   
  000140767e8b: jne      0x140767eb7                                 
  000140767e8d: movzx    eax, byte ptr [r14 + 0x11f]                 
  000140767e95: shr      al, 5                                       
  000140767e98: jmp      0x140767eb2                                 
  000140767e9a: movzx    eax, byte ptr [r14 + 0x11f]                 
  000140767ea2: shr      al, 4                                       
  000140767ea5: jmp      0x140767eb2                                 
  000140767ea7: movzx    eax, byte ptr [r14 + 0x11f]                 
  000140767eaf: shr      al, 3                                       
  000140767eb2: test     r13b, al                                    
  000140767eb5: jne      0x140767f18                                 
  000140767eb7: mov      rcx, r14                                    
  000140767eba: call     0x140584c70                                 
  000140767ebf: mov      r8d, dword ptr [rbp + 0x110]                
  000140767ec6: lea      edx, [rdi + 0x109]                          
  000140767ecc: mov      rcx, rax                                    
  000140767ecf: call     0x14063b9b0                                   ; FUN_14063b9b0 (67B)
  000140767ed4: mov      eax, dword ptr [rbp + 0x110]                
  000140767eda: lea      r9, [rsp + 0x40]                            
  000140767edf: neg      eax                                         
  000140767ee1: mov      qword ptr [rsp + 0x20], 0                   
  000140767eea: mov      r8d, edi                                    
  000140767eed: mov      dword ptr [rsp + 0x40], eax                 
  000140767ef1: lea      rdx, [rsp + 0x58]                           
  000140767ef6: mov      rcx, r14                                    
  000140767ef9: call     0x1407439e0                                   ; FUN_1407439e0 (58B)
  000140767efe: mov      eax, dword ptr [r14]                        
  000140767f01: lea      r8, [rbp + 0x110]                           
  000140767f08: mov      edx, edi                                    
  000140767f0a: mov      dword ptr [rsp + 0x40], eax                 
  000140767f0e: lea      rcx, [rsp + 0x40]                           
  000140767f13: call     0x1407761f0                                   ; FUN_1407761f0 (92B)
  000140767f18: inc      edi                                         
  000140767f1a: add      rsi, r12                                    
  000140767f1d: cmp      edi, 3                                      
  000140767f20: jb       0x140767e50                                 
  000140767f26: movzx    esi, byte ptr [rbp + 0x108]                 
  000140767f2d: lea      rdi, [rip + 0x342bccc]                        ; 0x143b93c00 DAT_143b93c00 (.data, init=0x2100000001)
  000140767f34: cmp      r15b, 0x10                                  
  000140767f38: je       0x140767f6f                                 
  000140767f3a: cmp      dword ptr [rbp - 0x48], r13d                
  000140767f3e: jne      0x140767f6f                                 
  000140767f40: mov      rax, qword ptr [rbp - 0x50]                 
  000140767f44: test     rax, rax                                    
  000140767f47: je       0x140767f4f                                 
  000140767f49: add      rax, 0x18                                   
  000140767f4d: jmp      0x140767f52                                 
  000140767f4f: mov      rax, rdi                                    
  000140767f52: cmp      dword ptr [rax], r12d                       
  000140767f55: jb       0x140767f6f                                 
  000140767f57: cmp      dword ptr [rbp - 0x60], 0                   
  000140767f5b: jg       0x140767f63                                 
  000140767f5d: cmp      dword ptr [rbp - 0x58], 0                   
  000140767f61: je       0x140767f6f                                 
  000140767f63: lea      rdx, [rbp - 0x60]                           
  000140767f67: mov      rcx, r14                                    
  000140767f6a: call     0x1405763b0                                   ; FUN_1405763b0 (84B)
  000140767f6f: mov      r8d, r13d                                   
  000140767f72: lea      rcx, [rsp + 0x70]                           
  000140767f77: movzx    edx, r15b                                   
  000140767f7b: call     0x140767a60                                 
  000140767f80: test     al, al                                      
  000140767f82: je       0x140767f90                                 
  000140767f84: lea      rdx, [rbp - 0x30]                           
  000140767f88: mov      rcx, r14                                    
  000140767f8b: call     0x1405764c0                                   ; FUN_1405764c0 (84B)
  000140767f90: lea      rdx, [rip - 0x767f97]                         ; 0x140000000 
  000140767f97: cmp      sil, 0x10                                   
  000140767f9b: je       0x14076846b                                 
  000140767fa1: cmp      r15b, 0x10                                  
  000140767fa5: je       0x14076846b                                 
  000140767fab: test     bl, bl                                      
  000140767fad: movzx    r8d, sil                                    
  000140767fb1: mov      r9d, r15d                                   
  000140767fb4: movzx    eax, sil                                    
  000140767fb8: cmovns   r8d, r15d                                   
  000140767fbc: cmovns   r9d, eax                                    
  000140767fc0: mov      dword ptr [rsp + 0x44], r8d                 
  000140767fc5: mov      dword ptr [rsp + 0x40], r9d                 
  000140767fca: test     r13b, bl                                    
  000140767fcd: je       0x1407683b7                                 
  000140767fd3: movzx    eax, r8b                                    
  000140767fd7: movzx    ecx, r9b                                    
  000140767fdb: xor      edi, edi                                    
  000140767fdd: mov      esi, r13d                                   
  000140767fe0: shl      esi, cl                                     
  000140767fe2: xor      r15d, r15d                                  
  000140767fe5: movzx    ecx, r8b                                    
  000140767fe9: mov      r12d, esi                                   
  000140767fec: bts      r12d, ecx                                   
  000140767ff0: mov      dword ptr [rbp + 0x20], edi                 
  000140767ff3: movzx    ecx, byte ptr [rbp + 0x100]                 
  000140767ffa: lea      r14, [rax*4]                                
  000140768002: movzx    eax, r9b                                    
  000140768006: not      r12d                                        
  000140768009: and      r12d, dword ptr [rdx + rax*4 + 0x4046a60]   
  000140768011: and      r12d, dword ptr [r14 + rdx + 0x4046a60]     
  000140768019: mov      eax, dword ptr [rdx + rax*4 + 0x40467a0]    
  000140768020: bt       eax, ecx                                    
  000140768023: jae      0x14076805c                                 
  000140768025: cmp      byte ptr [rip + 0x3b3ec0e], dil               ; 0x1442a6c3a DAT_1442a6c3a (.bss)
  00014076802c: jne      0x140768032                                 
  00014076802e: xor      eax, eax                                    
  000140768030: jmp      0x14076804e                                 
  000140768032: xor      edx, edx                                    
  000140768034: movzx    ecx, r9b                                    
  000140768038: call     0x140629510                                   ; FUN_140629510 (580B)
  00014076803d: mov      r8d, dword ptr [rsp + 0x44]                 
  000140768042: lea      rdx, [rip - 0x768049]                         ; 0x140000000 
  000140768049: mov      r9d, dword ptr [rsp + 0x40]                 
  00014076804e: mov      edi, r13d                                   
  000140768051: mov      dword ptr [rbp + 0x20], r13d                
  000140768055: mov      qword ptr [rbp + 0x28], rax                 
  000140768059: mov      r15d, esi                                   
  00014076805c: cmp      r8b, r9b                                    
  00014076805f: je       0x1407680a1                                 
  000140768061: test     dword ptr [r14 + rdx + 0x40467a0], esi      
  000140768069: je       0x1407680a1                                 
  00014076806b: cmp      byte ptr [rip + 0x3b3ebc8], 0                 ; 0x1442a6c3a DAT_1442a6c3a (.bss)
  000140768072: jne      0x140768078                                 
  000140768074: xor      eax, eax                                    
  000140768076: jmp      0x140768088                                 
  000140768078: xor      edx, edx                                    
  00014076807a: movzx    ecx, r8b                                    
  00014076807e: call     0x140629510                                   ; FUN_140629510 (580B)
  000140768083: mov      r8d, dword ptr [rsp + 0x44]                 
  000140768088: inc      edi                                         
  00014076808a: movzx    ecx, r8b                                    
  00014076808e: mov      dword ptr [rbp + 0x20], edi                 
  000140768091: mov      qword ptr [rbp + rdi*8 + 0x20], rax         
  000140768096: mov      eax, r13d                                   
  000140768099: mov      edi, dword ptr [rbp + 0x20]                 
  00014076809c: shl      eax, cl                                     
  00014076809e: or       r15d, eax                                   
  0001407680a1: xor      sil, sil                                    
  0001407680a4: nop      dword ptr [rax]                             
  0001407680a8: nop      dword ptr [rax + rax]                       
  0001407680b0: movzx    ecx, sil                                    
  0001407680b4: mov      r14d, r13d                                  
  0001407680b7: shl      r14d, cl                                    
  0001407680ba: test     r12d, r14d                                  
  0001407680bd: je       0x1407680e3                                 
  0001407680bf: cmp      byte ptr [rip + 0x3b3eb74], 0                 ; 0x1442a6c3a DAT_1442a6c3a (.bss)
  0001407680c6: jne      0x1407680cc                                 
  0001407680c8: xor      eax, eax                                    
  0001407680ca: jmp      0x1407680d3                                 
  0001407680cc: xor      edx, edx                                    
  0001407680ce: call     0x140629510                                   ; FUN_140629510 (580B)
  0001407680d3: inc      edi                                         
  0001407680d5: mov      dword ptr [rbp + 0x20], edi                 
  0001407680d8: or       r15d, r14d                                  
  0001407680db: mov      qword ptr [rbp + rdi*8 + 0x20], rax         
  0001407680e0: mov      edi, dword ptr [rbp + 0x20]                 
  0001407680e3: inc      sil                                         
  0001407680e6: cmp      sil, 0x10                                   
  0001407680ea: jb       0x1407680b0                                 
  0001407680ec: mov      edx, dword ptr [rip + 0x3a713f6]              ; 0x1441d94e8 DAT_1441d94e8 (.bss)
  0001407680f2: cmp      edx, -1                                     
  0001407680f5: je       0x140768144                                 
  0001407680f7: mov      ecx, dword ptr [rip + 0x3a71413]              ; 0x1441d9510 DAT_1441d9510 (.bss)
  0001407680fd: add      ecx, dword ptr [rip + 0x37434bd]              ; 0x143eab5c0 DAT_143eab5c0 (.bss)
  000140768103: mov      eax, dword ptr [rip + 0x3a7140b]              ; 0x1441d9514 DAT_1441d9514 (.bss)
  000140768109: mov      dword ptr [rbp + 0x110], ecx                
  00014076810f: add      eax, 0x8736e0f4                             
  000140768114: mov      ecx, dword ptr [rip + 0x374509e]              ; 0x143ead1b8 DAT_143ead1b8 (.bss)
  00014076811a: add      ecx, eax                                    
  00014076811c: mov      dword ptr [rbp + 0x114], ecx                
  000140768122: mov      ecx, edx                                    
  000140768124: mov      rax, qword ptr [rbp + 0x110]                
  00014076812b: and      ecx, 7                                      
  00014076812e: shl      r13d, cl                                    
  000140768131: mov      ecx, edx                                    
  000140768133: shr      rcx, 3                                      
  000140768137: movzx    ecx, byte ptr [rcx + rax]                   
  00014076813b: test     cl, r13b                                    
  00014076813e: jne      0x140768144                                 
  000140768140: xor      eax, eax                                    
  000140768142: jmp      0x140768177                                 
  000140768144: mov      eax, dword ptr [rip + 0x3a713ce]              ; 0x1441d9518 DAT_1441d9518 (.bss)
  00014076814a: xor      eax, dword ptr [rip + 0x37433b8]              ; 0x143eab508 DAT_143eab508 (.bss)
  000140768150: mov      dword ptr [rbp + 0x110], eax                
  000140768156: mov      eax, dword ptr [rip + 0x3a713c0]              ; 0x1441d951c DAT_1441d951c (.bss)
  00014076815c: xor      eax, dword ptr [rip + 0x37449ae]              ; 0x143eacb10 DAT_143eacb10 (.bss)
  000140768162: xor      eax, 0x7f69e0c6                             
  000140768167: mov      dword ptr [rbp + 0x114], eax                
  00014076816d: mov      rax, qword ptr [rbp + 0x110]                
  000140768174: mov      eax, dword ptr [rax + 0x18]                 
  000140768177: test     r15d, eax                                   
  00014076817a: jne      0x140768393                                 
  000140768180: mov      eax, dword ptr [rsp + 0x70]                 
  000140768184: xor      ecx, ecx                                    
  000140768186: mov      dword ptr [rbp], eax                        
  000140768189: test     eax, eax                                    
  00014076818b: jle      0x140768193                                 
  00014076818d: bts      ecx, 0                                      
  000140768191: jmp      0x140768197                                 
  000140768193: btr      ecx, 0                                      
  000140768197: mov      eax, dword ptr [rsp + 0x74]                 
  00014076819b: mov      dword ptr [rbp + 4], eax                    
  00014076819e: movzx    ecx, cl                                     
  0001407681a1: test     eax, eax                                    
  0001407681a3: jle      0x1407681ab                                 
  0001407681a5: bts      ecx, 1                                      
  0001407681a9: jmp      0x1407681af                                 
  0001407681ab: btr      ecx, 1                                      
  0001407681af: mov      eax, dword ptr [rsp + 0x78]                 
  0001407681b3: mov      dword ptr [rbp + 8], eax                    
  0001407681b6: movzx    edx, cl                                     
  0001407681b9: test     eax, eax                                    
  0001407681bb: jle      0x1407681c3                                 
  0001407681bd: bts      edx, 2                                      
  0001407681c1: jmp      0x1407681c7                                 
  0001407681c3: btr      edx, 2                                      
  0001407681c7: mov      eax, dword ptr [rsp + 0x7c]                 
  0001407681cb: mov      dword ptr [rbp + 0xc], eax                  
  0001407681ce: movzx    ecx, dl                                     
  0001407681d1: test     eax, eax                                    
  0001407681d3: jle      0x1407681db                                 
  0001407681d5: bts      ecx, 3                                      
  0001407681d9: jmp      0x1407681df                                 
  0001407681db: btr      ecx, 3                                      
  0001407681df: mov      byte ptr [rbp + 0x110], cl                  
  0001407681e5: test     edi, edi                                    
  0001407681e7: je       0x140768393                                 
  0001407681ed: mov      r11d, dword ptr [rip + 0x382ab84]             ; 0x143f92d78 DAT_143f92d78 (.bss)
  0001407681f4: lea      r13, [rbp + 0x28]                           
  0001407681f8: mov      eax, edi                                    
  0001407681fa: lea      rbx, [rip - 0x768201]                         ; 0x140000000 
  000140768201: mov      qword ptr [rbp - 0x10], rax                 
  000140768205: nop      word ptr [rax + rax]                        
  000140768210: xor      esi, esi                                    
  000140768212: mov      r12b, 1                                     
  000140768215: nop      word ptr [rax + rax]                        
  000140768220: mov      rdx, qword ptr [r13]                        
  000140768224: mov      ecx, esi                                    
  000140768226: mov      eax, 0x100000                               
  00014076822b: shl      eax, cl                                     
  00014076822d: test     dword ptr [rdx + 0x8ec], eax                
  000140768233: jne      0x14076836f                                 
  000140768239: mov      eax, esi                                    
  00014076823b: shr      rax, 3                                      
  00014076823f: test     byte ptr [rbp + rax + 0x110], r12b          
  000140768247: je       0x140768330                                 
  00014076824d: lea      r10d, [rsi + 0x68]                          
  000140768251: lea      r10, [r10 + 1]                              
  000140768255: lea      r10, [rdx + r10*8]                          
  000140768259: test     r11b, 1                                     
  00014076825d: jne      0x140768293                                 
  00014076825f: mov      eax, dword ptr [rip + 0x374595b]              ; 0x143eadbc0 DAT_143eadbc0 (.bss)
  000140768265: or       r11d, 1                                     
  000140768269: mov      ecx, eax                                    
  00014076826b: mov      dword ptr [rip + 0x382aaff], eax              ; 0x143f92d70 DAT_143f92d70 (.bss)
  000140768271: shr      ecx, 0xc                                    
  000140768274: add      ecx, eax                                    
  000140768276: mov      dword ptr [rip + 0x382aafb], r11d             ; 0x143f92d78 DAT_143f92d78 (.bss)
  00014076827d: mov      eax, ecx                                    
  00014076827f: and      eax, 0xfff                                  
  000140768284: mov      eax, dword ptr [rbx + rax*4 + 0x3eab1f0]    
  00014076828b: neg      eax                                         
  00014076828d: mov      dword ptr [rip + 0x382aae1], eax              ; 0x143f92d74 DAT_143f92d74 (.bss)
  000140768293: xor      edx, edx                                    
  000140768295: lea      r8, [rip + 0x382aad4]                         ; 0x143f92d70 DAT_143f92d70 (.bss)
  00014076829c: sub      r8, r10                                     
  00014076829f: mov      rax, r10                                    
  0001407682a2: mov      ecx, dword ptr [r8 + rax]                   
  0001407682a6: cmp      dword ptr [rax], ecx                        
  0001407682a8: jne      0x1407682bb                                 
  0001407682aa: inc      rdx                                         
  0001407682ad: add      rax, 4                                      
  0001407682b1: cmp      rdx, 2                                      
  0001407682b5: jl       0x1407682a2                                 
  0001407682b7: xor      eax, eax                                    
  0001407682b9: jmp      0x140768319                                 
  0001407682bb: mov      r8d, dword ptr [r10]                        
  0001407682be: mov      eax, r8d                                    
  0001407682c1: mov      edx, dword ptr [r10 + 4]                    
  0001407682c5: shr      eax, 0xc                                    
  0001407682c8: add      eax, r8d                                    
  0001407682cb: and      eax, 0xfff                                  
  0001407682d0: mov      eax, dword ptr [rbx + rax*4 + 0x3eab1f0]    
  0001407682d7: add      edx, eax                                    
  0001407682d9: mov      eax, edx                                    
  0001407682db: shr      eax, 0xc                                    
  0001407682de: lea      ecx, [rdx - 0x2ad9058c]                     
  0001407682e4: xor      eax, ecx                                    
  0001407682e6: and      eax, 0xfff                                  
  0001407682eb: sub      r8d, dword ptr [rbx + rax*4 + 0x3eab1f0]    
  0001407682f3: mov      eax, edx                                    
  0001407682f5: xor      eax, r8d                                    
  0001407682f8: and      eax, 0x55555555                             
  0001407682fd: xor      eax, r8d                                    
  000140768300: mov      dword ptr [rsp + 0x58], eax                 
  000140768304: mov      eax, edx                                    
  000140768306: xor      eax, r8d                                    
  000140768309: and      eax, 0x55555555                             
  00014076830e: xor      eax, edx                                    
  000140768310: mov      dword ptr [rsp + 0x5c], eax                 
  000140768314: mov      rax, qword ptr [rsp + 0x58]                 
  000140768319: lea      r15, [rbp]                                  
  00014076831d: mov      r14d, dword ptr [r15 + rsi*4]               
  000140768321: lea      r15, [r15 + rsi*4]                          
  000140768325: cmp      eax, r14d                                   
  000140768328: mov      edi, r14d                                   
  00014076832b: cmovl    edi, eax                                    
  00014076832e: jmp      0x14076833f                                 
  000140768330: lea      r15, [rbp]                                  
  000140768334: mov      edi, dword ptr [r15 + rsi*4]                
  000140768338: lea      r15, [r15 + rsi*4]                          
  00014076833c: mov      r14d, edi                                   
  00014076833f: test     edi, edi                                    
  000140768341: je       0x14076836f                                 
  000140768343: mov      rcx, qword ptr [r13]                        
  000140768347: mov      r8d, edi                                    
  00014076834a: neg      r8d                                         
  00014076834d: mov      edx, esi                                    
  00014076834f: call     0x140632df0                                   ; FUN_140632df0 (82B)
  000140768354: mov      rcx, qword ptr [r13]                        
  000140768358: mov      r8d, edi                                    
  00014076835b: mov      edx, esi                                    
  00014076835d: call     0x140633380                                   ; FUN_140633380 (82B)
  000140768362: mov      r11d, dword ptr [rip + 0x382aa0f]             ; 0x143f92d78 DAT_143f92d78 (.bss)
  000140768369: sub      r14d, edi                                   
  00014076836c: mov      dword ptr [r15], r14d                       
  00014076836f: inc      esi                                         
  000140768371: rol      r12b, 1                                     
  000140768374: cmp      esi, 4                                      
  000140768377: jb       0x140768220                                 
  00014076837d: add      r13, 8                                      
  000140768381: sub      qword ptr [rbp - 0x10], 1                   
  000140768386: jne      0x140768210                                 
  00014076838c: movzx    ebx, byte ptr [rbp + 0x118]                 
  000140768393: mov      r14, qword ptr [rsp + 0x60]                 
  000140768398: mov      r12d, 4                                     
  00014076839e: movzx    r15d, byte ptr [rbp + 0x100]                
  0001407683a6: mov      r8d, dword ptr [rsp + 0x44]                 
  0001407683ab: mov      r9d, dword ptr [rsp + 0x40]                 

=== 0x350 [no .pdata, showing=256B] ===
  <unmapped>
