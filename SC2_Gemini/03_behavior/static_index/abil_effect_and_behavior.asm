
=== FUN_1407c29a0 @ 0x1407c29a0 [0x1407c29a0..0x1407c2cab, total=779B, showing=779B] ===
  0001407c29a0: mov      qword ptr [rsp + 0x10], rbx                 
  0001407c29a5: mov      qword ptr [rsp + 0x18], rsi                 
  0001407c29aa: mov      qword ptr [rsp + 0x20], rdi                 
  0001407c29af: push     rbp                                         
  0001407c29b0: mov      rbp, rsp                                    
  0001407c29b3: sub      rsp, 0x50                                   
  0001407c29b7: mov      rax, qword ptr [rcx + 0xa8]                 
  0001407c29be: mov      rdi, rcx                                    
  0001407c29c1: shl      rax, 5                                      
  0001407c29c5: test     byte ptr [rax + 0x180], 1                   
  0001407c29cc: je       0x1407c2a23                                 
  0001407c29ce: movzx    esi, byte ptr [rcx + 0x1d]                  
  0001407c29d2: add      rcx, 0x50                                   
  0001407c29d6: movzx    eax, word ptr [rdi + 0x70]                  
  0001407c29da: test     al, 0x30                                    
  0001407c29dc: je       0x1407c2a07                                 
  0001407c29de: shr      al, 5                                       
  0001407c29e1: test     al, 1                                       
  0001407c29e3: je       0x1407c2a07                                 
  0001407c29e5: mov      rbx, qword ptr [rdi + 0x10]                 
  0001407c29e9: call     0x14054c2a0                                   ; FUN_14054c2a0 (39B)
  0001407c29ee: xor      r9d, r9d                                    
  0001407c29f1: movzx    r8d, al                                     
  0001407c29f5: xor      edx, edx                                    
  0001407c29f7: mov      rcx, rbx                                    
  0001407c29fa: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  0001407c29ff: test     al, al                                      
  0001407c2a01: jne      0x1407c2a07                                 
  0001407c2a03: mov      al, 1                                       
  0001407c2a05: jmp      0x1407c2a09                                 
  0001407c2a07: xor      al, al                                      
  0001407c2a09: shr      sil, 6                                      
  0001407c2a0d: and      sil, 1                                      
  0001407c2a11: cmp      sil, al                                     
  0001407c2a14: je       0x1407c2a23                                 
  0001407c2a16: mov      rcx, rdi                                    
  0001407c2a19: call     0x1407be4f0                                   ; FUN_1407be4f0 (124B)
  0001407c2a1e: jmp      0x1407c2c96                                 
  0001407c2a23: mov      rdx, qword ptr [rdi + 0xa8]                 
  0001407c2a2a: mov      rax, rdx                                    
  0001407c2a2d: shl      rax, 5                                      
  0001407c2a31: test     byte ptr [rax + 0x181], 8                   
  0001407c2a38: je       0x1407c2a9b                                 
  0001407c2a3a: mov      rax, qword ptr [rdi + 0x10]                 
  0001407c2a3e: mov      r8, qword ptr [rax + 0x68]                  
  0001407c2a42: and      r8, 0xfffffffffffffffc                      
  0001407c2a46: je       0x1407c2a9b                                 
  0001407c2a48: movzx    r9d, byte ptr [r8 + 0x30]                   
  0001407c2a4d: cmp      r9b, byte ptr [r8 + 0x33]                   
  0001407c2a51: jae      0x1407c2a9b                                 
  0001407c2a53: mov      eax, dword ptr [r8 + 0x20]                  
  0001407c2a57: bt       eax, r9d                                    
  0001407c2a5b: jae      0x1407c2a9b                                 
  0001407c2a5d: mov      eax, dword ptr [r8 + r9*8 + 0x38]           
  0001407c2a62: lea      rcx, [r8 + r9*8]                            
  0001407c2a66: not      eax                                         
  0001407c2a68: add      eax, dword ptr [rip + 0x36ea896]              ; 0x143ead304 DAT_143ead304 (.bss)
  0001407c2a6e: mov      dword ptr [rbp + 0x10], eax                 
  0001407c2a71: mov      eax, dword ptr [rcx + 0x3c]                 
  0001407c2a74: sub      eax, dword ptr [rip + 0x36e8da6]              ; 0x143eab820 DAT_143eab820 (.bss)
  0001407c2a7a: sub      eax, 0x316af845                             
  0001407c2a7f: mov      dword ptr [rbp + 0x14], eax                 
  0001407c2a82: mov      rcx, qword ptr [rbp + 0x10]                 
  0001407c2a86: test     rcx, rcx                                    
  0001407c2a89: je       0x1407c2a9b                                 
  0001407c2a8b: mov      rax, qword ptr [rcx]                        
  0001407c2a8e: call     qword ptr [rax + 0x160]                     
  0001407c2a94: mov      rdx, qword ptr [rdi + 0xa8]                 
  0001407c2a9b: shl      rdx, 5                                      
  0001407c2a9f: test     byte ptr [rdx + 0x181], 0x10                
  0001407c2aa6: je       0x1407c2b01                                 
  0001407c2aa8: mov      rax, qword ptr [rdi + 0x10]                 
  0001407c2aac: mov      rdx, qword ptr [rax + 0x68]                 
  0001407c2ab0: and      rdx, 0xfffffffffffffffc                     
  0001407c2ab4: je       0x1407c2b01                                 
  0001407c2ab6: movzx    r8d, byte ptr [rdx + 0x32]                  
  0001407c2abb: cmp      r8b, byte ptr [rdx + 0x33]                  
  0001407c2abf: jae      0x1407c2b01                                 
  0001407c2ac1: mov      eax, dword ptr [rdx + 0x20]                 
  0001407c2ac4: bt       eax, r8d                                    
  0001407c2ac8: jae      0x1407c2b01                                 
  0001407c2aca: mov      eax, dword ptr [rdx + r8*8 + 0x38]          
  0001407c2acf: lea      rcx, [rdx + r8*8]                           
  0001407c2ad3: not      eax                                         
  0001407c2ad5: add      eax, dword ptr [rip + 0x36ea829]              ; 0x143ead304 DAT_143ead304 (.bss)
  0001407c2adb: mov      dword ptr [rbp + 0x10], eax                 
  0001407c2ade: mov      eax, dword ptr [rcx + 0x3c]                 
  0001407c2ae1: sub      eax, dword ptr [rip + 0x36e8d39]              ; 0x143eab820 DAT_143eab820 (.bss)
  0001407c2ae7: sub      eax, 0x316af845                             
  0001407c2aec: mov      dword ptr [rbp + 0x14], eax                 
  0001407c2aef: mov      rcx, qword ptr [rbp + 0x10]                 
  0001407c2af3: test     rcx, rcx                                    
  0001407c2af6: je       0x1407c2b01                                 
  0001407c2af8: mov      rax, qword ptr [rcx]                        
  0001407c2afb: call     qword ptr [rax + 0x160]                     
  0001407c2b01: test     byte ptr [rdi + 0x70], 0x30                 
  0001407c2b05: jne      0x1407c2ba8                                 
  0001407c2b0b: mov      rax, qword ptr [rdi]                        
  0001407c2b0e: mov      rcx, rdi                                    
  0001407c2b11: call     qword ptr [rax + 0x138]                     
  0001407c2b17: mov      rbx, rax                                    
  0001407c2b1a: test     rax, rax                                    
  0001407c2b1d: je       0x1407c2a16                                 
  0001407c2b23: movabs   rax, 0x8000000000000000                     
  0001407c2b2d: lea      rcx, [rbp - 0x20]                           
  0001407c2b31: xor      esi, esi                                    
  0001407c2b33: mov      qword ptr [rbp - 0x28], rax                 
  0001407c2b37: mov      dword ptr [rbp - 0x30], esi                 
  0001407c2b3a: call     0x14054bfe0                                   ; FUN_14054bfe0 (512B)
  0001407c2b3f: mov      rdx, rbx                                    
  0001407c2b42: mov      word ptr [rbp - 0x14], si                   
  0001407c2b46: lea      rcx, [rbp - 0x30]                           
  0001407c2b4a: mov      dword ptr [rbp - 0x12], 0xf0010             
  0001407c2b51: mov      byte ptr [rbp - 0xd], sil                   
  0001407c2b55: call     0x14054da80                                 
  0001407c2b5a: test     byte ptr [rbx + 0x30], 6                    
  0001407c2b5e: je       0x1407c2b7d                                 
  0001407c2b60: mov      rax, qword ptr [rdi + 0xa8]                 
  0001407c2b67: shl      rax, 5                                      
  0001407c2b6b: cmp      byte ptr [rax + 0x183], sil                 
  0001407c2b72: jge      0x1407c2b7d                                 
  0001407c2b74: mov      eax, 0xfffe                                 
  0001407c2b79: and      word ptr [rbp - 0x10], ax                   
  0001407c2b7d: mov      rax, qword ptr [rdi]                        
  0001407c2b80: lea      rdx, [rbp - 0x30]                           
  0001407c2b84: mov      rcx, rdi                                    
  0001407c2b87: call     qword ptr [rax + 0xb8]                      
  0001407c2b8d: mov      rcx, rdi                                    
  0001407c2b90: call     0x1407c4b90                                   ; FUN_1407c4b90 (19B)
  0001407c2b95: movzx    ecx, byte ptr [rdi + 0x1d]                  
  0001407c2b99: test     al, al                                      
  0001407c2b9b: je       0x1407c2ba2                                 
  0001407c2b9d: or       cl, 0x40                                    
  0001407c2ba0: jmp      0x1407c2ba5                                 
  0001407c2ba2: and      cl, 0xbf                                    
  0001407c2ba5: mov      byte ptr [rdi + 0x1d], cl                   
  0001407c2ba8: mov      rax, qword ptr [rdi + 0xa8]                 
  0001407c2baf: shl      rax, 5                                      
  0001407c2bb3: test     byte ptr [rax + 0x182], 0x40                
  0001407c2bba: jne      0x1407c2c24                                 
  0001407c2bbc: mov      eax, dword ptr [rdi + 0x50]                 
  0001407c2bbf: lea      rdx, [rdi + 0x60]                           
  0001407c2bc3: mov      dword ptr [rbp - 0x30], eax                 
  0001407c2bc6: lea      rcx, [rbp - 0x20]                           
  0001407c2bca: mov      rax, qword ptr [rdi + 0x58]                 
  0001407c2bce: mov      r8d, 0xc                                    
  0001407c2bd4: mov      qword ptr [rbp - 0x28], rax                 
  0001407c2bd8: call     0x14012fb50                                 
  0001407c2bdd: movzx    eax, word ptr [rdi + 0x6c]                  
  0001407c2be1: mov      ecx, 0xfff5                                 
  0001407c2be6: mov      word ptr [rbp - 0x14], ax                   
  0001407c2bea: movzx    eax, byte ptr [rdi + 0x6e]                  
  0001407c2bee: mov      byte ptr [rbp - 0x12], al                   
  0001407c2bf1: movzx    eax, byte ptr [rdi + 0x72]                  
  0001407c2bf5: mov      byte ptr [rbp - 0xe], al                    
  0001407c2bf8: movzx    eax, word ptr [rdi + 0x70]                  
  0001407c2bfc: and      ax, cx                                      
  0001407c2bff: mov      byte ptr [rbp - 0x11], 0                    
  0001407c2c03: lea      rcx, [rbp - 0x30]                           
  0001407c2c07: mov      word ptr [rbp - 0x10], ax                   
  0001407c2c0b: mov      byte ptr [rbp - 0xd], 0                     
  0001407c2c0f: call     0x14054dc70                                   ; FUN_14054dc70 (81B)
  0001407c2c14: mov      rax, qword ptr [rdi]                        
  0001407c2c17: lea      rdx, [rbp - 0x30]                           
  0001407c2c1b: mov      rcx, rdi                                    
  0001407c2c1e: call     qword ptr [rax + 0xb8]                      
  0001407c2c24: mov      rcx, rdi                                    
  0001407c2c27: call     0x1407c5770                                   ; FUN_1407c5770 (84B)
  0001407c2c2c: mov      rcx, rdi                                    
  0001407c2c2f: call     0x1407c4e90                                   ; FUN_1407c4e90 (164B)
  0001407c2c34: mov      rax, qword ptr [rdi + 0xa8]                 
  0001407c2c3b: shl      rax, 5                                      
  0001407c2c3f: movzx    ecx, byte ptr [rax + 0x182]                 
  0001407c2c46: test     cl, 8                                       
  0001407c2c49: je       0x1407c2c56                                 
  0001407c2c4b: or       byte ptr [rdi + 0x1d], 8                    
  0001407c2c4f: movzx    ecx, byte ptr [rax + 0x182]                 
  0001407c2c56: test     cl, 4                                       
  0001407c2c59: je       0x1407c2c5f                                 
  0001407c2c5b: or       byte ptr [rdi + 0x1f], 1                    
  0001407c2c5f: test     byte ptr [rdi + 0x1e], 0x20                 
  0001407c2c63: je       0x1407c2c84                                 
  0001407c2c65: test     byte ptr [rax + 0x183], 2                   
  0001407c2c6c: je       0x1407c2c84                                 
  0001407c2c6e: mov      rcx, qword ptr [rdi + 0x10]                 
  0001407c2c72: lea      rdx, [rip - 0x3c49]                           ; 0x1407bf030 FUN_1407bf030 (size=64)
  0001407c2c79: xor      r9d, r9d                                    
  0001407c2c7c: mov      r8, rdi                                     
  0001407c2c7f: call     0x14073fbc0                                   ; FUN_14073fbc0 (193B)
  0001407c2c84: mov      rcx, rdi                                    
  0001407c2c87: mov      dword ptr [rdi + 0xbc], 0xffffffff          
  0001407c2c91: call     0x1407c5a20                                   ; FUN_1407c5a20 (171B)
  0001407c2c96: mov      rbx, qword ptr [rsp + 0x68]                 
  0001407c2c9b: mov      rsi, qword ptr [rsp + 0x70]                 
  0001407c2ca0: mov      rdi, qword ptr [rsp + 0x78]                 
  0001407c2ca5: add      rsp, 0x50                                   
  0001407c2ca9: pop      rbp                                         
  0001407c2caa: ret                                                  

=== FUN_1407c4bf0 @ 0x1407c4bf0 [0x1407c4bf0..0x1407c4c7c, total=140B, showing=140B] ===
  0001407c4bf0: push     rbx                                         
  0001407c4bf2: sub      rsp, 0x20                                   
  0001407c4bf6: test     byte ptr [rcx + 0x1e], 2                    
  0001407c4bfa: mov      rbx, rcx                                    
  0001407c4bfd: jne      0x1407c4c74                                 
  0001407c4bff: mov      r9d, dword ptr [rcx + 0xbc]                 
  0001407c4c06: mov      edx, 1                                      
  0001407c4c0b: mov      r8, qword ptr [rcx + 0xa8]                  
  0001407c4c12: mov      eax, r9d                                    
  0001407c4c15: mov      ecx, r9d                                    
  0001407c4c18: shr      rax, 3                                      
  0001407c4c1c: and      ecx, 7                                      
  0001407c4c1f: shl      r8, 5                                       
  0001407c4c23: shl      edx, cl                                     
  0001407c4c25: test     byte ptr [rax + r8 + 0x2ed], dl             
  0001407c4c2d: jne      0x1407c4c74                                 
  0001407c4c2f: test     r9d, r9d                                    
  0001407c4c32: jne      0x1407c4c6c                                 
  0001407c4c34: mov      rax, qword ptr [rbx + 0x10]                 
  0001407c4c38: cmp      byte ptr [rax + 0x48], r9b                  
  0001407c4c3c: jg       0x1407c4c6c                                 
  0001407c4c3e: test     byte ptr [rax + 0x34], 4                    
  0001407c4c42: jne      0x1407c4c6c                                 
  0001407c4c44: test     byte ptr [r8 + 0x184], 1                    
  0001407c4c4c: je       0x1407c4c6c                                 
  0001407c4c4e: mov      rcx, rbx                                    
  0001407c4c51: call     0x1407beb10                                   ; FUN_1407beb10 (99B)
  0001407c4c56: test     al, al                                      
  0001407c4c58: je       0x1407c4c6c                                 
  0001407c4c5a: mov      edx, dword ptr [rbx + 0xb4]                 
  0001407c4c60: mov      rcx, rbx                                    
  0001407c4c63: call     0x1407c4a20                                   ; FUN_1407c4a20 (60B)
  0001407c4c68: test     al, al                                      
  0001407c4c6a: jne      0x1407c4c74                                 
  0001407c4c6c: xor      al, al                                      
  0001407c4c6e: add      rsp, 0x20                                   
  0001407c4c72: pop      rbx                                         
  0001407c4c73: ret                                                  
  0001407c4c74: mov      al, 1                                       
  0001407c4c76: add      rsp, 0x20                                   
  0001407c4c7a: pop      rbx                                         
  0001407c4c7b: ret                                                  

=== FUN_1407bebb0 @ 0x1407bebb0 [0x1407bebb0..0x1407bedb8, total=520B, showing=520B] ===
  0001407bebb0: mov      qword ptr [rsp + 0x10], rbx                 
  0001407bebb5: push     rdi                                         
  0001407bebb6: sub      rsp, 0x20                                   
  0001407bebba: xor      edx, edx                                    
  0001407bebbc: mov      rbx, rcx                                    
  0001407bebbf: call     0x1407bc660                                   ; FUN_1407bc660 (52B)
  0001407bebc4: mov      rax, qword ptr [rbx]                        
  0001407bebc7: mov      rcx, rbx                                    
  0001407bebca: call     qword ptr [rax + 0x158]                     
  0001407bebd0: test     al, al                                      
  0001407bebd2: je       0x1407bebf5                                 
  0001407bebd4: movzx    eax, byte ptr [rbx + 0x1f]                  
  0001407bebd8: test     al, 2                                       
  0001407bebda: je       0x1407bebf5                                 
  0001407bebdc: and      al, 0xfd                                    
  0001407bebde: lea      rdx, [rbx + 0x40]                           
  0001407bebe2: mov      byte ptr [rbx + 0x1f], al                   
  0001407bebe5: mov      rcx, qword ptr [rbx + 0x10]                 
  0001407bebe9: mov      rcx, qword ptr [rcx + 0x190]                
  0001407bebf0: call     0x141ccf8c0                                   ; FUN_141ccf8c0 (119B)
  0001407bebf5: mov      r8d, dword ptr [rbx + 0xbc]                 
  0001407bebfc: cmp      r8d, 2                                      
  0001407bec00: jle      0x1407bec11                                 
  0001407bec02: mov      rcx, rbx                                    
  0001407bec05: call     0x1407c58e0                                   ; FUN_1407c58e0 (87B)
  0001407bec0a: mov      r8d, dword ptr [rbx + 0xbc]                 
  0001407bec11: mov      r9, qword ptr [rbx + 0xa8]                  
  0001407bec18: mov      edi, 1                                      
  0001407bec1d: mov      rax, r9                                     
  0001407bec20: mov      ecx, r8d                                    
  0001407bec23: shl      rax, 5                                      
  0001407bec27: shr      rcx, 3                                      
  0001407bec2b: movzx    edx, byte ptr [rcx + rax + 0x185]           
  0001407bec33: mov      ecx, r8d                                    
  0001407bec36: and      ecx, 7                                      
  0001407bec39: mov      eax, edi                                    
  0001407bec3b: shl      eax, cl                                     
  0001407bec3d: test     al, dl                                      
  0001407bec3f: je       0x1407bec57                                 
  0001407bec41: mov      rcx, rbx                                    
  0001407bec44: call     0x1407c50c0                                   ; FUN_1407c50c0 (40B)
  0001407bec49: mov      r8d, dword ptr [rbx + 0xbc]                 
  0001407bec50: mov      r9, qword ptr [rbx + 0xa8]                  
  0001407bec57: mov      eax, r8d                                    
  0001407bec5a: mov      ecx, r8d                                    
  0001407bec5d: and      ecx, 7                                      
  0001407bec60: shr      rax, 3                                      
  0001407bec64: shl      r9, 5                                       
  0001407bec68: shl      edi, cl                                     
  0001407bec6a: test     byte ptr [rax + r9 + 0x1b8], dil            
  0001407bec72: je       0x1407bec8d                                 
  0001407bec74: lea      rdx, [r9 + 0x1c0]                           
  0001407bec7b: mov      byte ptr [rsp + 0x30], 0x3f                 
  0001407bec80: lea      r8, [rsp + 0x30]                            
  0001407bec85: mov      rcx, rbx                                    
  0001407bec88: call     0x1407c5620                                   ; FUN_1407c5620 (330B)
  0001407bec8d: lea      rcx, [rbx + 0xd8]                           
  0001407bec94: call     0x140611650                                   ; FUN_140611650 (31B)
  0001407bec99: cmp      qword ptr [rbx + 0xc8], 0                   
  0001407beca1: je       0x1407becd6                                 
  0001407beca3: movzx    eax, byte ptr [rbx + 0x70]                  
  0001407beca7: shr      al, 5                                       
  0001407becaa: test     al, 1                                       
  0001407becac: je       0x1407becd6                                 
  0001407becae: movzx    eax, byte ptr [rbx + 0x70]                  
  0001407becb2: lea      rcx, [rbx + 0x50]                           
  0001407becb6: shr      al, 6                                       
  0001407becb9: test     al, 1                                       
  0001407becbb: je       0x1407becd6                                 
  0001407becbd: call     0x14054de10                                   ; FUN_14054de10 (103B)
  0001407becc2: test     rax, rax                                    
  0001407becc5: je       0x1407becd6                                 
  0001407becc7: mov      rdx, qword ptr [rbx + 0xc8]                 
  0001407becce: mov      rcx, rax                                    
  0001407becd1: call     0x14057b9a0                                 
  0001407becd6: test     byte ptr [rbx + 0x1c], 2                    
  0001407becda: jne      0x1407bed95                                 
  0001407bece0: mov      ecx, dword ptr [rbx + 0xbc]                 
  0001407bece6: test     ecx, ecx                                    
  0001407bece8: jle      0x1407bed06                                 
  0001407becea: movzx    eax, byte ptr [rbx + 0x1d]                  
  0001407becee: shr      al, 7                                       
  0001407becf1: not      al                                          
  0001407becf3: test     al, 1                                       
  0001407becf5: jne      0x1407bed06                                 
  0001407becf7: mov      rcx, qword ptr [rbx + 0x10]                 
  0001407becfb: call     0x14073cdf0                                 
  0001407bed00: mov      ecx, dword ptr [rbx + 0xbc]                 
  0001407bed06: cmp      ecx, 5                                      
  0001407bed09: ja       0x1407bed3d                                 
  0001407bed0b: movsxd   rax, ecx                                    
  0001407bed0e: lea      rdx, [rip - 0x7bed15]                         ; 0x140000000 
  0001407bed15: mov      ecx, dword ptr [rdx + rax*4 + 0x7beda0]     
  0001407bed1c: add      rcx, rdx                                    
  0001407bed1f: jmp      rcx                                         
  0001407bed21: mov      rcx, rbx                                    
  0001407bed24: call     0x1407c6560                                   ; FUN_1407c6560 (41B)
  0001407bed29: jmp      0x1407bed3d                                 
  0001407bed2b: mov      rcx, rbx                                    
  0001407bed2e: call     0x1407c6590                                   ; FUN_1407c6590 (100B)
  0001407bed33: jmp      0x1407bed3d                                 
  0001407bed35: mov      rcx, rbx                                    
  0001407bed38: call     0x1407c6600                                   ; FUN_1407c6600 (265B)
  0001407bed3d: mov      edx, dword ptr [rbx + 0x48]                 
  0001407bed40: lea      eax, [rdx - 1]                              
  0001407bed43: cmp      eax, -3                                     
  0001407bed46: ja       0x1407bed95                                 
  0001407bed48: shr      edx, 0x12                                   
  0001407bed4b: cmp      edx, dword ptr [rip + 0x37d40f3]              ; 0x143f92e44 DAT_143f92e44 (.bss)
  0001407bed51: jae      0x1407bed95                                 
  0001407bed53: lea      rcx, [rip + 0x37d40e6]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  0001407bed5a: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  0001407bed5f: xor      edi, edi                                    
  0001407bed61: mov      ecx, dword ptr [rax]                        
  0001407bed63: cmp      dword ptr [rbx + 0x48], ecx                 
  0001407bed66: cmove    rdi, rax                                    
  0001407bed6a: test     rdi, rdi                                    
  0001407bed6d: je       0x1407bed95                                 
  0001407bed6f: mov      rbx, qword ptr [rbx + 0x38]                 
  0001407bed73: test     rbx, rbx                                    
  0001407bed76: je       0x1407bed95                                 
  0001407bed78: lea      rcx, [rbx + 0x20]                           
  0001407bed7c: mov      edx, 0x12                                   
  0001407bed81: call     0x142384760                                 
  0001407bed86: test     al, al                                      
  0001407bed88: je       0x1407bed95                                 
  0001407bed8a: mov      rdx, rdi                                    
  0001407bed8d: mov      rcx, rbx                                    
  0001407bed90: call     0x1407dad00                                   ; FUN_1407dad00 (173B)
  0001407bed95: mov      rbx, qword ptr [rsp + 0x38]                 
  0001407bed9a: add      rsp, 0x20                                   
  0001407bed9e: pop      rdi                                         
  0001407bed9f: ret                                                  
  0001407beda0: and      ebp, ebp                                    
  0001407beda2: jnp      0x1407beda4                                 
  0001407beda4: xor      eax, 0x35007bed                             
  0001407beda9: in       eax, dx                                     
  0001407bedaa: jnp      0x1407bedac                                 
  0001407bedac: xor      eax, 0x2b007bed                             
  0001407bedb1: in       eax, dx                                     
  0001407bedb2: jnp      0x1407bedb4                                 

=== FUN_1407c32d0 @ 0x1407c32d0 [0x1407c32d0..0x1407c350a, total=570B, showing=570B] ===
  0001407c32d0: push     rbx                                         
  0001407c32d2: push     rbp                                         
  0001407c32d3: push     rsi                                         
  0001407c32d4: push     rdi                                         
  0001407c32d5: push     r15                                         
  0001407c32d7: sub      rsp, 0xd0                                   
  0001407c32de: mov      rsi, r8                                     
  0001407c32e1: mov      rbp, rdx                                    
  0001407c32e4: mov      rdi, rcx                                    
  0001407c32e7: call     0x1405a2bd0                                   ; FUN_1405a2bd0 (140B)
  0001407c32ec: movzx    ecx, byte ptr [rbp + 0x40]                  
  0001407c32f0: xor      r15d, r15d                                  
  0001407c32f3: test     ecx, ecx                                    
  0001407c32f5: je       0x1407c3343                                 
  0001407c32f7: cmp      ecx, 1                                      
  0001407c32fa: jne      0x1407c3463                                 
  0001407c3300: mov      rax, qword ptr [rdi + 0x20]                 
  0001407c3304: mov      r8d, dword ptr [rdi + 0x74]                 
  0001407c3308: mov      rdx, rax                                    
  0001407c330b: shl      rax, 5                                      
  0001407c330f: shr      rdx, 0x3b                                   
  0001407c3313: mov      rcx, qword ptr [rax + 0x18]                 
  0001407c3317: mov      r9, qword ptr [rcx + rdx*8]                 
  0001407c331b: mov      eax, dword ptr [r9 + 0xb8]                  
  0001407c3322: test     eax, eax                                    
  0001407c3324: je       0x1407c3463                                 
  0001407c332a: dec      eax                                         
  0001407c332c: cmp      eax, r8d                                    
  0001407c332f: cmovb    r8d, eax                                    
  0001407c3333: mov      eax, r8d                                    
  0001407c3336: imul     rbx, rax, 0x78                              
  0001407c333a: add      rbx, qword ptr [r9 + 0xc8]                  
  0001407c3341: jmp      0x1407c337e                                 
  0001407c3343: mov      rax, qword ptr [rdi + 0x20]                 
  0001407c3347: mov      r8d, dword ptr [rdi + 0x74]                 
  0001407c334b: mov      rdx, rax                                    
  0001407c334e: shl      rax, 5                                      
  0001407c3352: shr      rdx, 0x3b                                   
  0001407c3356: mov      rcx, qword ptr [rax + 0x18]                 
  0001407c335a: mov      r9, qword ptr [rcx + rdx*8]                 
  0001407c335e: mov      eax, dword ptr [r9 + 0x38]                  
  0001407c3362: test     eax, eax                                    
  0001407c3364: je       0x1407c3463                                 
  0001407c336a: dec      eax                                         
  0001407c336c: cmp      eax, r8d                                    
  0001407c336f: cmovb    r8d, eax                                    
  0001407c3373: mov      eax, r8d                                    
  0001407c3376: imul     rbx, rax, 0x78                              
  0001407c337a: add      rbx, qword ptr [r9 + 0x48]                  
  0001407c337e: test     rbx, rbx                                    
  0001407c3381: je       0x1407c3463                                 
  0001407c3387: cmp      dword ptr [rdi + 0x6c], r15d                
  0001407c338b: jne      0x1407c3463                                 
  0001407c3391: lea      rcx, [rsp + 0x20]                           
  0001407c3396: call     0x1404fe6c0                                   ; FUN_1404fe6c0 (142B)
  0001407c339b: xorps    xmm0, xmm0                                  
  0001407c339e: mov      qword ptr [rsp + 0x98], r15                 
  0001407c33a6: mov      rdx, rbx                                    
  0001407c33a9: movdqa   xmmword ptr [rsp + 0xa0], xmm0              
  0001407c33b2: lea      rcx, [rsp + 0x20]                           
  0001407c33b7: movdqa   xmmword ptr [rsp + 0xc0], xmm0              
  0001407c33c0: mov      qword ptr [rsp + 0xb0], r15                 
  0001407c33c8: mov      word ptr [rsp + 0xb8], 0x1010               
  0001407c33d2: mov      byte ptr [rsp + 0xba], 0x3f                 
  0001407c33da: call     0x14023b790                                   ; FUN_14023b790 (228B)
  0001407c33df: mov      rax, qword ptr [rdi + 0x18]                 
  0001407c33e3: mov      rcx, rdi                                    
  0001407c33e6: mov      qword ptr [rsp + 0xa8], rax                 
  0001407c33ee: mov      qword ptr [rsp + 0x98], rdi                 
  0001407c33f6: movzx    eax, byte ptr [rax + 0x44]                  
  0001407c33fa: mov      byte ptr [rsp + 0xb8], al                   
  0001407c3401: movzx    eax, byte ptr [rbp + 0x42]                  
  0001407c3405: mov      byte ptr [rsp + 0xb9], al                   
  0001407c340c: mov      rax, qword ptr [rdi]                        
  0001407c340f: call     qword ptr [rax + 0x1f0]                     
  0001407c3415: test     al, al                                      
  0001407c3417: je       0x1407c3423                                 
  0001407c3419: or       byte ptr [rsp + 0xba], 0x40                 
  0001407c3421: jmp      0x1407c342b                                 
  0001407c3423: and      byte ptr [rsp + 0xba], 0xbf                 
  0001407c342b: mov      rdx, rsi                                    
  0001407c342e: lea      rcx, [rsp + 0x20]                           
  0001407c3433: call     0x140769a20                                   ; FUN_140769a20 (3050B)
  0001407c3438: mov      rcx, qword ptr [rsp + 0x80]                 
  0001407c3440: test     rcx, rcx                                    
  0001407c3443: je       0x1407c3453                                 
  0001407c3445: mov      rax, qword ptr [rcx]                        
  0001407c3448: call     qword ptr [rax + 0x18]                      
  0001407c344b: mov      qword ptr [rsp + 0x80], r15                 
  0001407c3453: mov      rcx, qword ptr [rsp + 0x60]                 
  0001407c3458: test     rcx, rcx                                    
  0001407c345b: je       0x1407c3463                                 
  0001407c345d: mov      rax, qword ptr [rcx]                        
  0001407c3460: call     qword ptr [rax + 0x18]                      
  0001407c3463: movzx    eax, byte ptr [rbp + 0x40]                  
  0001407c3467: test     al, al                                      
  0001407c3469: jne      0x1407c34fe                                 
  0001407c346f: mov      eax, dword ptr [rdi + 0x10]                 
  0001407c3472: shr      eax, 7                                      
  0001407c3475: test     al, 1                                       
  0001407c3477: je       0x1407c34a1                                 
  0001407c3479: mov      edx, dword ptr [rsi]                        
  0001407c347b: mov      eax, edx                                    
  0001407c347d: shr      eax, 0x11                                   
  0001407c3480: not      al                                          
  0001407c3482: test     al, 1                                       
  0001407c3484: je       0x1407c34a1                                 
  0001407c3486: or       edx, 4                                      
  0001407c3489: mov      dword ptr [rsi], edx                        
  0001407c348b: mov      eax, edx                                    
  0001407c348d: mov      ecx, dword ptr [rdi + 0x10]                 
  0001407c3490: and      eax, 0xfffffff7                             
  0001407c3493: or       edx, 8                                      
  0001407c3496: shr      ecx, 8                                      
  0001407c3499: and      cl, 1                                       
  0001407c349c: cmove    edx, eax                                    
  0001407c349f: mov      dword ptr [rsi], edx                        
  0001407c34a1: mov      rcx, qword ptr [rdi + 0x20]                 
  0001407c34a5: shl      rcx, 5                                      
  0001407c34a9: add      rcx, 0x360                                  
  0001407c34b0: cmp      qword ptr [rcx], r15                        
  0001407c34b3: je       0x1407c35d5                                 
  0001407c34b9: call     0x1401fcfc0                                   ; FUN_1401fcfc0 (54B)
  0001407c34be: test     rax, rax                                    
  0001407c34c1: je       0x1407c35d5                                 
  0001407c34c7: mov      rcx, qword ptr [rdi + 0x18]                 
  0001407c34cb: call     0x140584c70                                 
  0001407c34d0: mov      rdx, qword ptr [rdi + 0x20]                 
  0001407c34d4: mov      rcx, rax                                    
  0001407c34d7: shl      rdx, 5                                      
  0001407c34db: add      rdx, 0x360                                  
  0001407c34e2: call     0x1406352a0                                   ; FUN_1406352a0 (28B)
  0001407c34e7: shl      eax, 0xc                                    
  0001407c34ea: mov      dword ptr [rsi + 0x24], eax                 
  0001407c34ed: or       dword ptr [rsi], 0x30                       
  0001407c34f0: add      rsp, 0xd0                                   
  0001407c34f7: pop      r15                                         
  0001407c34f9: pop      rdi                                         
  0001407c34fa: pop      rsi                                         
  0001407c34fb: pop      rbp                                         
  0001407c34fc: pop      rbx                                         
  0001407c34fd: ret                                                  
  0001407c34fe: cmp      al, 1                                       
  0001407c3500: jne      0x1407c35d5                                 
  0001407c3506: mov      rax, qword ptr [rdi + 0x18]                 

=== FUN_1407c4f40 @ 0x1407c4f40 [0x1407c4f40..0x1407c5068, total=296B, showing=296B] ===
  0001407c4f40: push     rbx                                         
  0001407c4f42: sub      rsp, 0x20                                   
  0001407c4f46: mov      rbx, rcx                                    
  0001407c4f49: mov      ecx, dword ptr [rcx + 0xbc]                 
  0001407c4f4f: cmp      ecx, 2                                      
  0001407c4f52: jle      0x1407c4f62                                 
  0001407c4f54: mov      rcx, rbx                                    
  0001407c4f57: call     0x1407c58e0                                   ; FUN_1407c58e0 (87B)
  0001407c4f5c: mov      ecx, dword ptr [rbx + 0xbc]                 
  0001407c4f62: test     ecx, ecx                                    
  0001407c4f64: jle      0x1407c4f82                                 
  0001407c4f66: movzx    eax, byte ptr [rbx + 0x1d]                  
  0001407c4f6a: shr      al, 7                                       
  0001407c4f6d: not      al                                          
  0001407c4f6f: test     al, 1                                       
  0001407c4f71: jne      0x1407c4f82                                 
  0001407c4f73: mov      rcx, qword ptr [rbx + 0x10]                 
  0001407c4f77: call     0x14073cdf0                                 
  0001407c4f7c: mov      ecx, dword ptr [rbx + 0xbc]                 
  0001407c4f82: mov      rax, qword ptr [rbx + 0xa8]                 
  0001407c4f89: shl      rax, 5                                      
  0001407c4f8d: mov      edx, ecx                                    
  0001407c4f8f: and      ecx, 7                                      
  0001407c4f92: shr      rdx, 3                                      
  0001407c4f96: movzx    r8d, byte ptr [rdx + rax + 0x2ec]           
  0001407c4f9f: mov      eax, 1                                      
  0001407c4fa4: shl      eax, cl                                     
  0001407c4fa6: test     al, r8b                                     
  0001407c4fa9: je       0x1407c5048                                 
  0001407c4faf: mov      rax, qword ptr [rbx]                        
  0001407c4fb2: mov      rcx, rbx                                    
  0001407c4fb5: call     qword ptr [rax + 0x158]                     
  0001407c4fbb: test     al, al                                      
  0001407c4fbd: je       0x1407c4fe0                                 
  0001407c4fbf: movzx    eax, byte ptr [rbx + 0x1f]                  
  0001407c4fc3: test     al, 2                                       
  0001407c4fc5: je       0x1407c4fe0                                 
  0001407c4fc7: and      al, 0xfd                                    
  0001407c4fc9: lea      rdx, [rbx + 0x40]                           
  0001407c4fcd: mov      byte ptr [rbx + 0x1f], al                   
  0001407c4fd0: mov      rcx, qword ptr [rbx + 0x10]                 
  0001407c4fd4: mov      rcx, qword ptr [rcx + 0x190]                
  0001407c4fdb: call     0x141ccf8c0                                   ; FUN_141ccf8c0 (119B)
  0001407c4fe0: movsxd   rcx, dword ptr [rbx + 0xbc]                 
  0001407c4fe7: cmp      ecx, 4                                      
  0001407c4fea: jl       0x1407c5000                                 
  0001407c4fec: mov      rax, qword ptr [rbx + 0xa8]                 
  0001407c4ff3: shl      rax, 5                                      
  0001407c4ff7: test     byte ptr [rax + 0x182], 0x20                
  0001407c4ffe: je       0x1407c5048                                 
  0001407c5000: cmp      ecx, 5                                      
  0001407c5003: ja       0x1407c5048                                 
  0001407c5005: lea      rdx, [rip - 0x7c500c]                         ; 0x140000000 
  0001407c500c: mov      ecx, dword ptr [rdx + rcx*4 + 0x7c5050]     
  0001407c5013: add      rcx, rdx                                    
  0001407c5016: jmp      rcx                                         
  0001407c5018: mov      rcx, rbx                                    
  0001407c501b: call     0x1407c6560                                   ; FUN_1407c6560 (41B)
  0001407c5020: xor      al, al                                      
  0001407c5022: add      rsp, 0x20                                   
  0001407c5026: pop      rbx                                         
  0001407c5027: ret                                                  
  0001407c5028: mov      rcx, rbx                                    
  0001407c502b: call     0x1407c6590                                   ; FUN_1407c6590 (100B)
  0001407c5030: xor      al, al                                      
  0001407c5032: add      rsp, 0x20                                   
  0001407c5036: pop      rbx                                         
  0001407c5037: ret                                                  
  0001407c5038: mov      rcx, rbx                                    
  0001407c503b: call     0x1407c6600                                   ; FUN_1407c6600 (265B)
  0001407c5040: xor      al, al                                      
  0001407c5042: add      rsp, 0x20                                   
  0001407c5046: pop      rbx                                         
  0001407c5047: ret                                                  
  0001407c5048: mov      al, 1                                       
  0001407c504a: add      rsp, 0x20                                   
  0001407c504e: pop      rbx                                         
  0001407c504f: ret                                                  
  0001407c5050: sbb      byte ptr [rax + 0x7c], dl                   
  0001407c5053: add      byte ptr [rax], bh                          
  0001407c5055: push     rax                                         
  0001407c5056: jl       0x1407c5058                                 
  0001407c5058: cmp      byte ptr [rax + 0x7c], dl                   
  0001407c505b: add      byte ptr [rax], bh                          
  0001407c505d: push     rax                                         
  0001407c505e: jl       0x1407c5060                                 
  0001407c5060: sub      byte ptr [rax + 0x7c], dl                   
  0001407c5063: add      byte ptr [rax], bh                          
  0001407c5065: push     rax                                         
  0001407c5066: jl       0x1407c5068                                 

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
