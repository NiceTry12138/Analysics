
=== FUN_140735840 @ 0x140735840 [0x140735840..0x140737a70, total=8752B, showing=8752B] ===
  000140735840: mov      qword ptr [rsp + 8], rcx                    
  000140735845: push     rbp                                         
  000140735846: push     rbx                                         
  000140735847: push     rsi                                         
  000140735848: push     rdi                                         
  000140735849: push     r12                                         
  00014073584b: push     r13                                         
  00014073584d: push     r14                                         
  00014073584f: push     r15                                         
  000140735851: lea      rbp, [rsp - 0x1b8]                          
  000140735859: sub      rsp, 0x2b8                                  
  000140735860: movzx    eax, byte ptr [rcx + 0x93]                  
  000140735867: mov      r13, rcx                                    
  00014073586a: mov      byte ptr [rbp + 0x208], al                  
  000140735870: cmp      al, 9                                       
  000140735872: jae      0x14073587b                                 
  000140735874: mov      byte ptr [rcx + 0x93], 9                    
  00014073587b: and      byte ptr [rcx + 0x33], 0xdf                 
  00014073587f: xor      r12d, r12d                                  
  000140735882: movzx    edx, word ptr [rcx + 0xb8]                  
  000140735889: mov      edi, dword ptr [rcx + 0xf4]                 
  00014073588f: movzx    eax, dl                                     
  000140735892: shr      al, 5                                       
  000140735895: mov      dword ptr [rbp + 0x218], edi                
  00014073589b: test     al, 1                                       
  00014073589d: je       0x1407358f9                                 
  00014073589f: add      rcx, 0x98                                   
  0001407358a6: movzx    eax, byte ptr [rcx + 0x20]                  
  0001407358aa: shr      al, 6                                       
  0001407358ad: test     al, 1                                       
  0001407358af: je       0x1407358c3                                 
  0001407358b1: call     0x14054de10                                   ; FUN_14054de10 (103B)
  0001407358b6: movzx    edx, word ptr [r13 + 0xb8]                  
  0001407358be: mov      r14, rax                                    
  0001407358c1: jmp      0x1407358c6                                 
  0001407358c3: mov      r14, r12                                    
  0001407358c6: mov      qword ptr [rsp + 0x50], r14                 
  0001407358cb: test     r14, r14                                    
  0001407358ce: je       0x140735901                                 
  0001407358d0: cmp      byte ptr [r13 + 0x3a], r12b                 
  0001407358d4: jge      0x1407358ed                                 
  0001407358d6: lea      rdx, [rbp + 0x210]                          
  0001407358dd: mov      rcx, r13                                    
  0001407358e0: call     0x14057c630                                   ; FUN_14057c630 (239B)
  0001407358e5: add      edi, dword ptr [rax]                        
  0001407358e7: mov      dword ptr [rbp + 0x218], edi                
  0001407358ed: test     byte ptr [r14 + 0x31], 2                    
  0001407358f2: jne      0x14073593f                                 
  0001407358f4: mov      rcx, r14                                    
  0001407358f7: jmp      0x14073592b                                 
  0001407358f9: mov      r14, r12                                    
  0001407358fc: mov      qword ptr [rsp + 0x50], r12                 
  000140735901: shr      dl, 5                                       
  000140735904: test     dl, 1                                       
  000140735907: je       0x14073591d                                 
  000140735909: cmp      edi, 0x16b000                               
  00014073590f: jge      0x14073591d                                 
  000140735911: mov      edi, r12d                                   
  000140735914: mov      dword ptr [rbp + 0x218], r12d               
  00014073591b: jmp      0x14073593f                                 
  00014073591d: test     edi, edi                                    
  00014073591f: je       0x14073593f                                 
  000140735921: cmp      byte ptr [r13 + 0x3a], 0                    
  000140735926: jge      0x14073593f                                 
  000140735928: mov      rcx, r13                                    
  00014073592b: lea      rdx, [rbp + 0x210]                          
  000140735932: call     0x14057c630                                   ; FUN_14057c630 (239B)
  000140735937: add      edi, dword ptr [rax]                        
  000140735939: mov      dword ptr [rbp + 0x218], edi                
  00014073593f: sub      edi, dword ptr [r13 + 0xf4]                 
  000140735946: lea      rcx, [rbp - 0x68]                           
  00014073594a: add      edi, dword ptr [r13 + 0xf8]                 
  000140735951: mov      rdx, r13                                    
  000140735954: mov      qword ptr [rbp - 0x68], 0                   
  00014073595c: call     0x140905bf0                                   ; FUN_140905bf0 (149B)
  000140735961: mov      rax, qword ptr [r13 + 0x198]                
  000140735968: lea      rbx, [rip - 0x73596f]                         ; 0x140000000 
  00014073596f: mov      r15d, dword ptr [rbp - 0x64]                
  000140735973: mov      dword ptr [rbp - 0x80], r15d                
  000140735977: test     rax, rax                                    
  00014073597a: je       0x1407359fc                                 
  000140735980: mov      eax, dword ptr [rax + 8]                    
  000140735983: shr      eax, 2                                      
  000140735986: test     al, 1                                       
  000140735988: je       0x1407359fc                                 
  00014073598a: mov      rcx, r13                                    
  00014073598d: call     0x141e9d320                                   ; FUN_141e9d320 (110B)
  000140735992: test     al, al                                      
  000140735994: jne      0x1407359fc                                 
  000140735996: mov      rcx, qword ptr [rip + 0x3aa3b9b]              ; 0x1441d9538 DAT_1441d9538 (.bss)
  00014073599d: lea      rdx, [rbp + 0x40]                           
  0001407359a1: mov      r8d, r15d                                   
  0001407359a4: call     0x140791890                                 
  0001407359a9: movzx    eax, byte ptr [r13 + 0x44]                  
  0001407359ae: lea      rcx, [rbp + 0x40]                           
  0001407359b2: mov      edx, dword ptr [rbx + rax*4 + 0x40469a0]    
  0001407359b9: not      edx                                         
  0001407359bb: call     0x1407a0990                                   ; FUN_1407a0990 (86B)
  0001407359c0: lea      rcx, [rbp + 0x40]                           
  0001407359c4: call     0x1407928d0                                   ; FUN_1407928d0 (29B)
  0001407359c9: mov      r15d, eax                                   
  0001407359cc: mov      dword ptr [rbp - 0x80], eax                 
  0001407359cf: mov      esi, 0xb                                    
  0001407359d4: lea      rbx, [rbp + 0x1c0]                          
  0001407359db: nop      dword ptr [rax + rax]                       
  0001407359e0: sub      rbx, 0x20                                   
  0001407359e4: xor      r8d, r8d                                    
  0001407359e7: xor      edx, edx                                    
  0001407359e9: mov      rcx, rbx                                    
  0001407359ec: call     qword ptr [rbx - 8]                         
  0001407359ef: sub      rsi, 1                                      
  0001407359f3: jne      0x1407359e0                                 
  0001407359f5: lea      rbx, [rip - 0x7359fc]                         ; 0x140000000 
  0001407359fc: movzx    eax, byte ptr [r13 + 0x93]                  
  000140735a04: lea      rcx, [rbp + 0x218]                          
  000140735a0b: movzx    r9d, byte ptr [rbp + 0x208]                 
  000140735a13: mov      r8, r14                                     
  000140735a16: mov      qword ptr [rsp + 0x20], rcx                 
  000140735a1b: mov      edx, r15d                                   
  000140735a1e: mov      rcx, r13                                    
  000140735a21: mov      byte ptr [rbp + 0x210], al                  
  000140735a27: call     0x140737b10                                   ; FUN_140737b10 (4708B)
  000140735a2c: mov      eax, dword ptr [rip + 0x3859a6e]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140735a32: lea      rdx, [r13 + 0xc0]                           
  000140735a39: mov      qword ptr [rsp + 0x30], 0                   
  000140735a42: cmp      eax, 0xf                                    
  000140735a45: ja       0x140735b24                                 
  000140735a4b: mov      ecx, dword ptr [rbx + rax*4 + 0x7377b0]     
  000140735a52: add      rcx, rbx                                    
  000140735a55: jmp      rcx                                         
  000140735a57: lea      rcx, [rsp + 0x30]                           
  000140735a5c: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140735b24: mov      edx, dword ptr [r13 + 0xc8]                 
  000140735b2b: mov      ecx, edx                                    
  000140735b2d: mov      r8d, dword ptr [r13 + 0xcc]                 
  000140735b34: shr      ecx, 0xc                                    
  000140735b37: add      ecx, edx                                    
  000140735b39: and      ecx, 0xfff                                  
  000140735b3f: xor      r8d, dword ptr [rbx + rcx*4 + 0x3eab1f0]    
  000140735b47: mov      eax, r8d                                    
  000140735b4a: mov      ecx, r8d                                    
  000140735b4d: shr      eax, 0xc                                    
  000140735b50: mov      r14d, r8d                                   
  000140735b53: sub      ecx, eax                                    
  000140735b55: mov      r15d, r8d                                   
  000140735b58: not      ecx                                         
  000140735b5a: mov      eax, ecx                                    
  000140735b5c: and      eax, 0xfff                                  
  000140735b61: mov      ecx, dword ptr [rbx + rax*4 + 0x3eab1f0]    
  000140735b68: mov      rax, qword ptr [r13 + 0x7c]                 
  000140735b6c: add      ecx, edx                                    
  000140735b6e: xor      r14d, ecx                                   
  000140735b71: mov      qword ptr [rsp + 0x60], rax                 
  000140735b76: xor      r15d, ecx                                   
  000140735b79: and      r14d, 0x55555555                            
  000140735b80: xor      r14d, ecx                                   
  000140735b83: and      r15d, 0x55555555                            
  000140735b8a: xor      r15d, r8d                                   
  000140735b8d: mov      dword ptr [rsp + 0x68], r14d                
  000140735b92: lea      rcx, [rsp + 0x60]                           
  000140735b97: mov      dword ptr [rsp + 0x6c], r15d                
  000140735b9c: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  000140735ba1: mov      ebx, eax                                    
  000140735ba3: mov      eax, dword ptr [r13 + 0x104]                
  000140735baa: mov      dword ptr [rsp + 0x48], eax                 
  000140735bae: cmp      ebx, 0x40                                   
  000140735bb1: jge      0x140735bca                                 
  000140735bb3: mov      qword ptr [rbp + 0x218], 0                  
  000140735bbe: mov      rcx, qword ptr [rbp + 0x218]                
  000140735bc5: mov      qword ptr [rsp + 0x60], rcx                 
  000140735bca: movsxd   rsi, dword ptr [r13 + 0x10c]                
  000140735bd1: cmp      ebx, eax                                    
  000140735bd3: cmovg    ebx, eax                                    
  000140735bd6: mov      eax, dword ptr [r13 + 0x108]                
  000140735bdd: mov      dword ptr [rbp + 0x218], eax                
  000140735be3: test     esi, esi                                    
  000140735be5: je       0x140735c02                                 
  000140735be7: test     byte ptr [r13 + 0x33], 2                    
  000140735bec: jne      0x140735c02                                 
  000140735bee: movsxd   rax, ebx                                    
  000140735bf1: shl      rax, 0xc                                    
  000140735bf5: cqo                                                  
  000140735bf7: idiv     rsi                                         
  000140735bfa: mov      rcx, rax                                    
  000140735bfd: sar      ecx, 0xc                                    
  000140735c00: jmp      0x140735c07                                 
  000140735c02: mov      ecx, 1                                      
  000140735c07: cmp      byte ptr [rbp + 0x210], 0xa                 
  000140735c0e: mov      qword ptr [rsp + 0x40], rcx                 
  000140735c13: jne      0x140735c2e                                 
  000140735c15: cmp      byte ptr [r13 + 0x93], 0xa                  
  000140735c1d: jne      0x140735c27                                 
  000140735c1f: mov      byte ptr [r13 + 0x93], 9                    
  000140735c27: inc      ecx                                         
  000140735c29: mov      qword ptr [rsp + 0x40], rcx                 
  000140735c2e: movzx    eax, byte ptr [r13 + 0xb8]                  
  000140735c36: shr      al, 5                                       
  000140735c39: test     al, 1                                       
  000140735c3b: je       0x140735c7e                                 
  000140735c3d: lea      r12d, [rcx + 1]                             
  000140735c41: lea      rcx, [r13 + 0x98]                           
  000140735c48: lea      rdx, [rbp - 0x58]                           
  000140735c4c: call     0x14054e440                                   ; FUN_14054e440 (52B)
  000140735c51: mov      ecx, r12d                                   
  000140735c54: imul     ecx, dword ptr [rax]                        
  000140735c57: imul     r12d, dword ptr [rax + 4]                   
  000140735c5c: mov      dword ptr [rbp + 0x210], ecx                
  000140735c62: mov      dword ptr [rbp + 0x214], r12d               
  000140735c69: mov      r8, qword ptr [rbp + 0x210]                 
  000140735c70: mov      qword ptr [rsp + 0x78], r8                  
  000140735c75: mov      qword ptr [rbp + 0x210], r8                 
  000140735c7c: jmp      0x140735c9c                                 
  000140735c7e: mov      qword ptr [rbp + 0x210], 0                  
  000140735c89: mov      rax, qword ptr [rbp + 0x210]                
  000140735c90: mov      qword ptr [rsp + 0x78], rax                 
  000140735c95: mov      qword ptr [rbp + 0x210], rax                
  000140735c9c: mov      rcx, qword ptr [rsp + 0x40]                 
  000140735ca1: mov      eax, ecx                                    
  000140735ca3: imul     ecx, dword ptr [r13 + 0x80]                 
  000140735cab: imul     eax, dword ptr [r13 + 0x7c]                 
  000140735cb0: cdq                                                  
  000140735cb1: sub      eax, edx                                    
  000140735cb3: sar      eax, 1                                      
  000140735cb5: mov      r12d, eax                                   
  000140735cb8: mov      eax, ecx                                    
  000140735cba: cdq                                                  
  000140735cbb: sub      eax, edx                                    
  000140735cbd: mov      rdx, qword ptr [rbp + 0x200]                
  000140735cc4: sar      eax, 1                                      
  000140735cc6: add      rdx, 0x110                                  
  000140735ccd: mov      r13d, eax                                   
  000140735cd0: xor      eax, eax                                    
  000140735cd2: mov      qword ptr [rsp + 0x38], rax                 
  000140735cd7: mov      eax, dword ptr [rip + 0x38597c3]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140735cdd: cmp      eax, 0xf                                    
  000140735ce0: ja       0x140735dc7                                 
  000140735ce6: lea      r8, [rip - 0x735ced]                          ; 0x140000000 
  000140735ced: mov      ecx, dword ptr [r8 + rax*4 + 0x7377f0]      
  000140735cf5: add      rcx, r8                                     
  000140735cf8: jmp      rcx                                         
  000140735cfa: lea      rcx, [rsp + 0x38]                           
  000140735cff: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140735dc7: sub      r14d, dword ptr [rsp + 0x38]                
  000140735dcc: mov      ecx, r12d                                   
  000140735dcf: mov      rax, qword ptr [rsp + 0x78]                 
  000140735dd4: mov      r8d, r13d                                   
  000140735dd7: sub      r15d, dword ptr [rsp + 0x3c]                
  000140735ddc: sub      ecx, eax                                    
  000140735dde: movsxd   r9, ecx                                     
  000140735de1: mov      dword ptr [rsp + 0x58], r14d                
  000140735de6: lea      edx, [r14 + rax]                            
  000140735dea: mov      dword ptr [rsp + 0x5c], r15d                
  000140735def: mov      r14d, dword ptr [rbp + 0x214]               
  000140735df6: mov      eax, edx                                    
  000140735df8: sub      eax, ecx                                    
  000140735dfa: mov      dword ptr [rsp + 0x70], edx                 
  000140735dfe: mov      dword ptr [rbp - 0x70], edx                 
  000140735e01: sub      r8d, r14d                                   
  000140735e04: movsxd   rdx, eax                                    
  000140735e07: lea      r11d, [r15 + r14]                           
  000140735e0b: movsxd   r10, r8d                                    
  000140735e0e: mov      eax, r11d                                   
  000140735e11: mov      dword ptr [rsp + 0x74], r11d                
  000140735e16: sub      eax, r8d                                    
  000140735e19: mov      dword ptr [rbp + 0x210], r11d               
  000140735e20: movsxd   rcx, eax                                    
  000140735e23: mov      rax, qword ptr [rsp + 0x70]                 
  000140735e28: imul     rcx, r10                                    
  000140735e2c: imul     rdx, r9                                     
  000140735e30: sar      rcx, 0xc                                    
  000140735e34: mov      qword ptr [rbp - 0x58], r10                 
  000140735e38: mov      qword ptr [rbp - 0x50], r9                  
  000140735e3c: sar      rdx, 0xc                                    
  000140735e40: add      edx, ecx                                    
  000140735e42: lea      rcx, [rsp + 0x70]                           
  000140735e47: cmovs    rax, qword ptr [rsp + 0x58]                 
  000140735e4d: mov      qword ptr [rsp + 0x70], rax                 
  000140735e52: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  000140735e57: mov      ecx, dword ptr [rsp + 0x38]                 
  000140735e5b: mov      r15d, eax                                   
  000140735e5e: mov      eax, dword ptr [rsp + 0x3c]                 
  000140735e62: sub      r15d, edi                                   
  000140735e65: sub      eax, dword ptr [rsp + 0x34]                 
  000140735e69: sub      ecx, dword ptr [rsp + 0x30]                 
  000140735e6d: mov      r8, qword ptr [rsp + 0x50]                  
  000140735e72: test     r8, r8                                      
  000140735e75: je       0x140735fbd                                 
  000140735e7b: test     byte ptr [r8 + 0x31], 2                     
  000140735e80: je       0x140735fbd                                 
  000140735e86: mov      rcx, r8                                     
  000140735e89: call     0x140577a80                                   ; FUN_140577a80 (71B)
  000140735e8e: mov      rdx, qword ptr [rsp + 0x50]                 
  000140735e93: mov      ecx, dword ptr [rip + 0x3859607]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140735e99: add      rdx, 0x110                                  
  000140735ea0: mov      qword ptr [rbp - 0x60], rax                 
  000140735ea4: xor      eax, eax                                    
  000140735ea6: mov      qword ptr [rsp + 0x40], rax                 
  000140735eab: cmp      ecx, 0xf                                    
  000140735eae: ja       0x140735f96                                 
  000140735eb4: lea      rax, [rip - 0x735ebb]                         ; 0x140000000 
  000140735ebb: mov      r8d, dword ptr [rax + rcx*4 + 0x737830]     
  000140735ec3: add      r8, rax                                     
  000140735ec6: jmp      r8                                          
  000140735ec9: lea      rcx, [rsp + 0x40]                           
  000140735ece: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140735f96: mov      rcx, qword ptr [rbp - 0x60]                 
  000140735f9a: lea      r8, [rsp + 0x38]                            
  000140735f9f: add      rcx, 0x409c                                 
  000140735fa6: lea      rdx, [rsp + 0x40]                           
  000140735fab: mov      r9d, edi                                    
  000140735fae: call     0x14056abf0                                   ; FUN_14056abf0 (393B)
  000140735fb3: mov      r8, qword ptr [rsp + 0x50]                  
  000140735fb8: movsxd   rdx, edi                                    
  000140735fbb: jmp      0x140735fdd                                 
  000140735fbd: cdqe                                                 
  000140735fbf: imul     rax, rax                                    
  000140735fc3: movsxd   rcx, ecx                                    
  000140735fc6: imul     rcx, rcx                                    
  000140735fca: movsxd   rdx, edi                                    
  000140735fcd: add      rcx, rax                                    
  000140735fd0: mov      rax, rdx                                    
  000140735fd3: imul     rax, rdx                                    
  000140735fd7: cmp      rcx, rax                                    
  000140735fda: setbe    al                                          
  000140735fdd: test     al, al                                      
  000140735fdf: je       0x140736034                                 
  000140735fe1: mov      rdx, qword ptr [rbp + 0x200]                
  000140735fe8: sub      ebx, esi                                    
  000140735fea: test     ebx, ebx                                    
  000140735fec: mov      eax, 0                                      
  000140735ff1: cmovg    eax, ebx                                    
  000140735ff4: movsxd   rcx, eax                                    
  000140735ff7: movsxd   rax, dword ptr [rsp + 0x60]                 
  000140735ffc: imul     rax, rcx                                    
  000140736000: mov      byte ptr [rdx + 0x93], 0xa                  
  000140736007: sar      rax, 0xc                                    
  00014073600b: mov      dword ptr [rbp + 0x200], eax                
  000140736011: movsxd   rax, dword ptr [rsp + 0x64]                 
  000140736016: imul     rax, rcx                                    
  00014073601a: sar      rax, 0xc                                    
  00014073601e: mov      dword ptr [rbp + 0x204], eax                
  000140736024: mov      rax, qword ptr [rbp + 0x200]                
  00014073602b: mov      qword ptr [rdx + 0x7c], rax                 
  00014073602f: jmp      0x140737799                                 
  000140736034: test     r8, r8                                      
  000140736037: je       0x140736203                                 
  00014073603d: test     byte ptr [r8 + 0x31], 2                     
  000140736042: je       0x140736203                                 
  000140736048: mov      rcx, r8                                     
  00014073604b: call     0x140577a80                                   ; FUN_140577a80 (71B)
  000140736050: mov      ecx, dword ptr [rsp + 0x38]                 
  000140736054: sub      ecx, dword ptr [rsp + 0x78]                 
  000140736058: mov      rdx, qword ptr [rsp + 0x50]                 
  00014073605d: add      ecx, r12d                                   
  000140736060: mov      dword ptr [rsp + 0x78], ecx                 
  000140736064: xor      r12d, r12d                                  
  000140736067: mov      ecx, dword ptr [rsp + 0x3c]                 
  00014073606b: add      rdx, 0x110                                  
  000140736072: sub      ecx, r14d                                   
  000140736075: mov      qword ptr [rbp - 0x60], rax                 
  000140736079: add      ecx, r13d                                   
  00014073607c: mov      qword ptr [rbp + 0x210], r12                
  000140736083: mov      dword ptr [rsp + 0x7c], ecx                 
  000140736087: mov      ecx, dword ptr [rip + 0x3859413]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073608d: cmp      ecx, 0xf                                    
  000140736090: ja       0x14073619a                                 
  000140736096: lea      r8, [rip - 0x73609d]                          ; 0x140000000 
  00014073609d: mov      ecx, dword ptr [r8 + rcx*4 + 0x737870]      
  0001407360a5: add      rcx, r8                                     
  0001407360a8: jmp      rcx                                         
  0001407360aa: lea      rcx, [rbp + 0x210]                          
  0001407360b1: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073619a: mov      rcx, qword ptr [rbp - 0x60]                 
  00014073619e: lea      r8, [rsp + 0x78]                            
  0001407361a3: add      rcx, 0x409c                                 
  0001407361aa: lea      rdx, [rbp + 0x210]                          
  0001407361b1: mov      r9d, edi                                    
  0001407361b4: call     0x14056abf0                                   ; FUN_14056abf0 (393B)
  0001407361b9: test     al, al                                      
  0001407361bb: je       0x1407361ec                                 
  0001407361bd: mov      rax, qword ptr [rbp + 0x200]                
  0001407361c4: mov      byte ptr [rax + 0x93], 0xa                  
  0001407361cb: mov      eax, dword ptr [rbp + 0x218]                
  0001407361d1: lea      ecx, [rsi + rax]                            
  0001407361d4: sub      ebx, ecx                                    
  0001407361d6: jns      0x1407361f2                                 
  0001407361d8: mov      r14d, dword ptr [rsp + 0x68]                
  0001407361dd: mov      ebx, r12d                                   
  0001407361e0: mov      r13, qword ptr [rbp + 0x200]                
  0001407361e7: jmp      0x1407362c4                                 
  0001407361ec: mov      eax, dword ptr [rbp + 0x218]                
  0001407361f2: mov      r14d, dword ptr [rsp + 0x68]                
  0001407361f7: mov      r13, qword ptr [rbp + 0x200]                
  0001407361fe: jmp      0x1407362c4                                 
  000140736203: mov      r14d, dword ptr [rsp + 0x68]                
  000140736208: mov      ecx, r14d                                   
  00014073620b: mov      eax, dword ptr [rsp + 0x6c]                 
  00014073620f: xor      ecx, dword ptr [rsp + 0x30]                 
  000140736213: xor      eax, dword ptr [rsp + 0x34]                 
  000140736217: or       ecx, eax                                    
  000140736219: jne      0x1407362b4                                 
  00014073621f: test     edi, edi                                    
  000140736221: jne      0x140736266                                 
  000140736223: mov      rcx, qword ptr [rbp - 0x50]                 
  000140736227: mov      rdx, qword ptr [rbp - 0x58]                 
  00014073622b: mov      r13, qword ptr [rbp + 0x200]                
  000140736232: imul     rcx, rcx                                    
  000140736236: imul     rdx, rdx                                    
  00014073623a: movsxd   rax, r15d                                   
  00014073623d: imul     rax, rax                                    
  000140736241: add      rcx, rdx                                    
  000140736244: cmp      rcx, rax                                    
  000140736247: mov      eax, dword ptr [rbp + 0x218]                
  00014073624d: jbe      0x1407362c1                                 
  00014073624f: lea      ecx, [rsi + rax]                            
  000140736252: mov      byte ptr [r13 + 0x93], 0xa                  
  00014073625a: sub      ebx, ecx                                    
  00014073625c: jns      0x1407362c1                                 
  00014073625e: xor      r12d, r12d                                  
  000140736261: mov      ebx, r12d                                   
  000140736264: jmp      0x1407362c4                                 
  000140736266: mov      eax, dword ptr [rbp + 0x210]                
  00014073626c: mov      ecx, dword ptr [rbp - 0x70]                 
  00014073626f: sub      eax, r13d                                   
  000140736272: mov      r13, qword ptr [rbp + 0x200]                
  000140736279: sub      ecx, r12d                                   
  00014073627c: cdqe                                                 
  00014073627e: imul     rax, rax                                    
  000140736282: imul     rdx, rdx                                    
  000140736286: movsxd   rcx, ecx                                    
  000140736289: imul     rcx, rcx                                    
  00014073628d: add      rcx, rax                                    
  000140736290: mov      eax, dword ptr [rbp + 0x218]                
  000140736296: cmp      rcx, rdx                                    
  000140736299: ja       0x1407362c1                                 
  00014073629b: lea      ecx, [rsi + rax]                            
  00014073629e: mov      byte ptr [r13 + 0x93], 0xa                  
  0001407362a6: sub      ebx, ecx                                    
  0001407362a8: mov      r12d, 0                                     
  0001407362ae: cmovs    ebx, r12d                                   
  0001407362b2: jmp      0x1407362c4                                 
  0001407362b4: mov      eax, dword ptr [rbp + 0x218]                
  0001407362ba: mov      r13, qword ptr [rbp + 0x200]                
  0001407362c1: xor      r12d, r12d                                  
  0001407362c4: movzx    edx, byte ptr [r13 + 0x33]                  
  0001407362c9: add      ebx, eax                                    
  0001407362cb: movzx    ecx, dl                                     
  0001407362ce: and      cl, 0xc                                     
  0001407362d1: cmp      ebx, dword ptr [rsp + 0x48]                 
  0001407362d5: mov      byte ptr [rbp + 0x200], cl                  
  0001407362db: cmovg    ebx, dword ptr [rsp + 0x48]                 
  0001407362e0: mov      rcx, qword ptr [rsp + 0x70]                 
  0001407362e5: cmp      r15d, ebx                                   
  0001407362e8: jg       0x1407362f6                                 
  0001407362ea: and      dl, 0xfd                                    
  0001407362ed: mov      rax, rcx                                    
  0001407362f0: mov      byte ptr [r13 + 0x33], dl                   
  0001407362f4: jmp      0x1407362fb                                 
  0001407362f6: mov      rax, qword ptr [rsp + 0x60]                 
  0001407362fb: cmp      byte ptr [rbp + 0x208], 8                   
  000140736302: mov      esi, dword ptr [rsp + 0x6c]                 
  000140736306: cmove    rax, rcx                                    
  00014073630a: mov      qword ptr [rsp + 0x60], rax                 
  00014073630f: cmp      r15d, ebx                                   
  000140736312: jg       0x140736333                                 
  000140736314: test     edi, edi                                    
  000140736316: jne      0x140736333                                 
  000140736318: mov      edx, r14d                                   
  00014073631b: mov      ecx, esi                                    
  00014073631d: xor      edx, dword ptr [rsp + 0x30]                 
  000140736321: xor      ecx, dword ptr [rsp + 0x34]                 
  000140736325: or       edx, ecx                                    
  000140736327: jne      0x140736333                                 
  000140736329: mov      rax, qword ptr [rsp + 0x58]                 
  00014073632e: jmp      0x1407365ab                                 
  000140736333: mov      ecx, dword ptr [rsp + 0x70]                 
  000140736337: imul     edx, eax, 0xf                               
  00014073633a: shl      ecx, 4                                      
  00014073633d: shr      rax, 0x20                                   
  000140736341: add      edx, ecx                                    
  000140736343: imul     ecx, eax, 0xf                               
  000140736346: mov      eax, dword ptr [rsp + 0x74]                 
  00014073634a: shl      eax, 4                                      
  00014073634d: mov      dword ptr [rbp + 0x218], edx                
  000140736353: add      ecx, eax                                    
  000140736355: mov      dword ptr [rbp + 0x21c], ecx                
  00014073635b: lea      rcx, [rbp + 0x218]                          
  000140736362: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  000140736367: mov      rax, qword ptr [r13 + 0x7c]                 
  00014073636b: mov      r8, qword ptr [rsp + 0x50]                  
  000140736370: mov      qword ptr [rbp + 0x210], rax                
  000140736377: movsxd   rax, dword ptr [rbp + 0x218]                
  00014073637e: movsxd   rcx, ebx                                    
  000140736381: imul     rax, rcx                                    
  000140736385: mov      qword ptr [rsp + 0x40], 0                   
  00014073638e: cqo                                                  
  000140736390: and      edx, 0xfff                                  
  000140736396: add      rax, rdx                                    
  000140736399: sar      rax, 0xc                                    
  00014073639d: mov      dword ptr [r13 + 0x7c], eax                 
  0001407363a1: movsxd   rax, dword ptr [rbp + 0x21c]                
  0001407363a8: imul     rax, rcx                                    
  0001407363ac: mov      rcx, r13                                    
  0001407363af: cqo                                                  
  0001407363b1: and      edx, 0xfff                                  
  0001407363b7: add      rax, rdx                                    
  0001407363ba: lea      rdx, [rsp + 0x40]                           
  0001407363bf: sar      rax, 0xc                                    
  0001407363c3: mov      dword ptr [r13 + 0x80], eax                 
  0001407363ca: call     0x14072fb20                                   ; FUN_14072fb20 (160B)
  0001407363cf: test     al, al                                      
  0001407363d1: je       0x140736468                                 
  0001407363d7: cmp      byte ptr [rbp + 0x200], 0                   
  0001407363de: je       0x1407363ea                                 
  0001407363e0: lea      rcx, [rsp + 0x40]                           
  0001407363e5: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  0001407363ea: mov      ecx, dword ptr [rsp + 0x60]                 
  0001407363ee: mov      eax, ecx                                    
  0001407363f0: add      eax, dword ptr [rbp + 0x218]                
  0001407363f6: lea      ecx, [rax + rcx*4]                          
  0001407363f9: mov      eax, dword ptr [rsp + 0x40]                 
  0001407363fd: lea      ecx, [rcx + rax*4]                          
  000140736400: mov      dword ptr [rsp + 0x58], ecx                 
  000140736404: mov      ecx, dword ptr [rsp + 0x64]                 
  000140736408: mov      eax, ecx                                    
  00014073640a: add      eax, dword ptr [rbp + 0x21c]                
  000140736410: lea      ecx, [rax + rcx*4]                          
  000140736413: mov      eax, dword ptr [rsp + 0x44]                 
  000140736417: lea      ecx, [rcx + rax*4]                          
  00014073641a: mov      dword ptr [rsp + 0x5c], ecx                 
  00014073641e: lea      rcx, [rbp + 0x218]                          
  000140736425: mov      rax, qword ptr [rsp + 0x58]                 
  00014073642a: mov      qword ptr [rbp + 0x218], rax                
  000140736431: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  000140736436: movsxd   rax, dword ptr [rbp + 0x218]                
  00014073643d: movsxd   rcx, ebx                                    
  000140736440: imul     rax, rcx                                    
  000140736444: sar      rax, 0xc                                    
  000140736448: mov      dword ptr [rsp + 0x58], eax                 
  00014073644c: movsxd   rax, dword ptr [rbp + 0x21c]                
  000140736453: imul     rax, rcx                                    
  000140736457: sar      rax, 0xc                                    
  00014073645b: mov      dword ptr [rsp + 0x5c], eax                 
  00014073645f: mov      rax, qword ptr [rsp + 0x58]                 
  000140736464: mov      qword ptr [r13 + 0x7c], rax                 
  000140736468: cmp      r15d, ebx                                   
  00014073646b: jg       0x140736482                                 
  00014073646d: mov      ecx, r14d                                   
  000140736470: mov      eax, esi                                    
  000140736472: xor      ecx, dword ptr [rsp + 0x30]                 
  000140736476: xor      eax, dword ptr [rsp + 0x34]                 
  00014073647a: or       ecx, eax                                    
  00014073647c: je       0x1407365af                                 
  000140736482: mov      eax, dword ptr [rsp + 0x64]                 
  000140736486: mov      r8d, 8                                      
  00014073648c: mov      r10d, dword ptr [r13 + 0x7c]                
  000140736490: neg      eax                                         
  000140736492: mov      ecx, dword ptr [rbp + 0x210]                
  000140736498: sub      r10d, ecx                                   
  00014073649b: mov      r11d, dword ptr [r13 + 0x80]                
  0001407364a2: mov      edx, dword ptr [rbp + 0x214]                
  0001407364a8: sub      r11d, edx                                   
  0001407364ab: movsxd   r15, dword ptr [rsp + 0x60]                 
  0001407364b0: cdqe                                                 
  0001407364b2: mov      qword ptr [rsp + 0x58], rax                 
  0001407364b7: movsxd   r9, r10d                                    
  0001407364ba: imul     r9, rax                                     
  0001407364be: movsxd   rax, r11d                                   
  0001407364c1: imul     rax, r15                                    
  0001407364c5: sar      r9, 0xc                                     
  0001407364c9: sar      rax, 0xc                                    
  0001407364cd: add      r9d, eax                                    
  0001407364d0: mov      eax, 0x10                                   
  0001407364d5: test     byte ptr [r13 + 0x32], 0x10                 
  0001407364da: cmove    eax, r8d                                    
  0001407364de: mov      rax, qword ptr [rax + r13]                  
  0001407364e2: mov      r8, rax                                     
  0001407364e5: shl      rax, 5                                      
  0001407364e9: shr      r8, 0x3b                                    
  0001407364ed: mov      rax, qword ptr [rax + 0x18]                 
  0001407364f1: mov      r8, qword ptr [rax + r8*8]                  
  0001407364f5: mov      eax, dword ptr [r8 + 0x1dc]                 
  0001407364fc: shl      eax, 2                                      
  0001407364ff: cmp      r9d, eax                                    
  000140736502: jle      0x14073652c                                 
  000140736504: sub      eax, r9d                                    
  000140736507: movsxd   r8, eax                                     
  00014073650a: mov      rax, r8                                     
  00014073650d: imul     rax, qword ptr [rsp + 0x58]                 
  000140736513: imul     r8, r15                                     
  000140736517: sar      rax, 0xc                                    
  00014073651b: add      eax, r10d                                   
  00014073651e: add      ecx, eax                                    
  000140736520: sar      r8, 0xc                                     
  000140736524: add      r8d, r11d                                   
  000140736527: add      edx, r8d                                    
  00014073652a: jmp      0x14073655f                                 
  00014073652c: mov      r8d, eax                                    
  00014073652f: neg      r8d                                         
  000140736532: cmp      r9d, r8d                                    
  000140736535: jge      0x1407365af                                 
  000140736537: lea      r8d, [rax + r9]                             
  00014073653b: movsxd   r9, r8d                                     
  00014073653e: mov      rax, r9                                     
  000140736541: imul     rax, qword ptr [rsp + 0x58]                 
  000140736547: imul     r9, r15                                     
  00014073654b: sar      rax, 0xc                                    
  00014073654f: sub      r10d, eax                                   
  000140736552: add      ecx, r10d                                   
  000140736555: sar      r9, 0xc                                     
  000140736559: sub      r11d, r9d                                   
  00014073655c: add      edx, r11d                                   
  00014073655f: mov      dword ptr [rbp + 0x210], ecx                
  000140736565: lea      rcx, [rbp + 0x210]                          
  00014073656c: mov      dword ptr [rbp + 0x214], edx                
  000140736572: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  000140736577: movsxd   rax, dword ptr [rbp + 0x210]                
  00014073657e: movsxd   rcx, ebx                                    
  000140736581: imul     rax, rcx                                    
  000140736585: sar      rax, 0xc                                    
  000140736589: mov      dword ptr [rbp + 0x218], eax                
  00014073658f: movsxd   rax, dword ptr [rbp + 0x214]                
  000140736596: imul     rax, rcx                                    
  00014073659a: sar      rax, 0xc                                    
  00014073659e: mov      dword ptr [rbp + 0x21c], eax                
  0001407365a4: mov      rax, qword ptr [rbp + 0x218]                
  0001407365ab: mov      qword ptr [r13 + 0x7c], rax                 
  0001407365af: mov      edx, dword ptr [rbp - 0x80]                 
  0001407365b2: lea      rcx, [rbp - 0x48]                           
  0001407365b6: call     0x14078d210                                 
  0001407365bb: mov      edx, dword ptr [rbp - 0x80]                 
  0001407365be: lea      rcx, [rbp - 0x38]                           
  0001407365c2: call     0x14078d2c0                                 
  0001407365c7: inc      dword ptr [r13 + 0xf0]                      
  0001407365ce: lea      r10, [rip - 0x7365d5]                         ; 0x140000000 
  0001407365d5: mov      edx, dword ptr [r13 + 0xd0]                 
  0001407365dc: lea      r15, [r13 + 0xd8]                           
  0001407365e3: mov      r8d, dword ptr [r13 + 0xd4]                 
  0001407365ea: mov      ecx, edx                                    
  0001407365ec: mov      rbx, qword ptr [rsp + 0x68]                 
  0001407365f1: shr      ecx, 0xc                                    
  0001407365f4: add      ecx, edx                                    
  0001407365f6: mov      qword ptr [rbp + 0x210], 0                  
  000140736601: and      ecx, 0xfff                                  
  000140736607: xor      r8d, dword ptr [r10 + rcx*4 + 0x3eab1f0]    
  00014073660f: mov      eax, r8d                                    
  000140736612: mov      ecx, r8d                                    
  000140736615: shr      eax, 0xc                                    
  000140736618: sub      ecx, eax                                    
  00014073661a: not      ecx                                         
  00014073661c: mov      eax, ecx                                    
  00014073661e: and      eax, 0xfff                                  
  000140736623: mov      ecx, dword ptr [r10 + rax*4 + 0x3eab1f0]    
  00014073662b: mov      eax, r8d                                    
  00014073662e: add      ecx, edx                                    
  000140736630: mov      edx, r8d                                    
  000140736633: xor      eax, ecx                                    
  000140736635: xor      edx, ecx                                    
  000140736637: and      eax, 0x55555555                             
  00014073663c: and      edx, 0x55555555                             
  000140736642: xor      eax, r8d                                    
  000140736645: xor      edx, ecx                                    
  000140736647: xor      eax, dword ptr [rsp + 0x34]                 
  00014073664b: xor      edx, dword ptr [rsp + 0x30]                 
  00014073664f: or       edx, eax                                    
  000140736651: mov      eax, dword ptr [rip + 0x3858e49]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140736657: cmove    rbx, qword ptr [rsp + 0x30]                 
  00014073665d: mov      qword ptr [rbp + 0x218], rbx                
  000140736664: cmp      eax, 0xf                                    
  000140736667: ja       0x1407367a7                                 
  00014073666d: mov      ecx, dword ptr [r10 + rax*4 + 0x7378b0]     
  000140736675: add      rcx, r10                                    
  000140736678: jmp      rcx                                         
  00014073667a: mov      rdx, r15                                    
  00014073667d: lea      rcx, [rbp + 0x210]                          
  000140736684: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073668e: mov      rdx, r15                                    
  000140736691: lea      rcx, [rbp + 0x210]                          
  000140736698: ... [16-way coord transform switch -> 0x1401adf20] ...
  0001407366a2: mov      rdx, r15                                    
  0001407366a5: lea      rcx, [rbp + 0x210]                          
  0001407366ac: ... [16-way coord transform switch -> 0x1401adfd0] ...
  0001407366b6: mov      rdx, r15                                    
  0001407366b9: lea      rcx, [rbp + 0x210]                          
  0001407366c0: ... [16-way coord transform switch -> 0x1401ae090] ...
  0001407366ca: mov      rdx, r15                                    
  0001407366cd: lea      rcx, [rbp + 0x210]                          
  0001407366d4: ... [16-way coord transform switch -> 0x1401ae140] ...
  0001407366de: mov      rdx, r15                                    
  0001407366e1: lea      rcx, [rbp + 0x210]                          
  0001407366e8: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  0001407366f2: mov      rdx, r15                                    
  0001407366f5: lea      rcx, [rbp + 0x210]                          
  0001407366fc: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  000140736706: mov      rdx, r15                                    
  000140736709: lea      rcx, [rbp + 0x210]                          
  000140736710: ... [16-way coord transform switch -> 0x1401ae360] ...
  00014073671a: mov      rdx, r15                                    
  00014073671d: lea      rcx, [rbp + 0x210]                          
  000140736724: ... [16-way coord transform switch -> 0x1401ae420] ...
  00014073672b: mov      rdx, r15                                    
  00014073672e: lea      rcx, [rbp + 0x210]                          
  000140736735: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  00014073673c: mov      rdx, r15                                    
  00014073673f: lea      rcx, [rbp + 0x210]                          
  000140736746: ... [16-way coord transform switch -> 0x1401ae590] ...
  00014073674d: mov      rdx, r15                                    
  000140736750: lea      rcx, [rbp + 0x210]                          
  000140736757: ... [16-way coord transform switch -> 0x1401ae630] ...
  00014073675e: mov      rdx, r15                                    
  000140736761: lea      rcx, [rbp + 0x210]                          
  000140736768: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  00014073676f: mov      rdx, r15                                    
  000140736772: lea      rcx, [rbp + 0x210]                          
  000140736779: ... [16-way coord transform switch -> 0x1401ae780] ...
  000140736780: mov      rdx, r15                                    
  000140736783: lea      rcx, [rbp + 0x210]                          
  00014073678a: ... [16-way coord transform switch -> 0x1401ae830] ...
  000140736791: mov      rdx, r15                                    
  000140736794: lea      rcx, [rbp + 0x210]                          
  00014073679b: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  0001407367a0: lea      r10, [rip - 0x7367a7]                         ; 0x140000000 
  0001407367a7: mov      ecx, dword ptr [rbp + 0x214]                
  0001407367ad: sub      ecx, dword ptr [rbp + 0x21c]                
  0001407367b3: mov      eax, dword ptr [rsp + 0x38]                 
  0001407367b7: movsxd   r9, ecx                                     
  0001407367ba: sub      eax, ebx                                    
  0001407367bc: mov      ecx, dword ptr [rbp + 0x210]                
  0001407367c2: sub      ecx, ebx                                    
  0001407367c4: movsxd   r8, ecx                                     
  0001407367c7: mov      ecx, dword ptr [rsp + 0x3c]                 
  0001407367cb: sub      ecx, dword ptr [rbp + 0x21c]                
  0001407367d1: movsxd   rdx, ecx                                    
  0001407367d4: imul     rdx, rdx                                    
  0001407367d8: imul     r8, r8                                      
  0001407367dc: imul     r9, r9                                      
  0001407367e0: movsxd   rcx, eax                                    
  0001407367e3: imul     rcx, rcx                                    
  0001407367e7: add      r8, r9                                      
  0001407367ea: add      rcx, rdx                                    
  0001407367ed: cmp      rcx, r8                                     
  0001407367f0: jae      0x140736b07                                 
  0001407367f6: mov      eax, dword ptr [rip + 0x3858ca4]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001407367fc: cmp      eax, 0xf                                    
  0001407367ff: ja       0x140736915                                 
  000140736805: mov      ecx, dword ptr [r10 + rax*4 + 0x7378f0]     
  00014073680d: add      rcx, r10                                    
  000140736810: jmp      rcx                                         
  000140736812: lea      rdx, [rsp + 0x38]                           
  000140736817: mov      rcx, r15                                    
  00014073681a: ... [16-way coord transform switch -> 0x1401b0dd0] ...
  000140736824: lea      rdx, [rsp + 0x38]                           
  000140736829: mov      rcx, r15                                    
  00014073682c: ... [16-way coord transform switch -> 0x1401b0e40] ...
  000140736836: lea      rdx, [rsp + 0x38]                           
  00014073683b: mov      rcx, r15                                    
  00014073683e: ... [16-way coord transform switch -> 0x1401b0eb0] ...
  000140736848: lea      rdx, [rsp + 0x38]                           
  00014073684d: mov      rcx, r15                                    
  000140736850: ... [16-way coord transform switch -> 0x1401b0f30] ...
  00014073685a: lea      rdx, [rsp + 0x38]                           
  00014073685f: mov      rcx, r15                                    
  000140736862: ... [16-way coord transform switch -> 0x1401b0fa0] ...
  00014073686c: lea      rdx, [rsp + 0x38]                           
  000140736871: mov      rcx, r15                                    
  000140736874: ... [16-way coord transform switch -> 0x1401b1010] ...
  00014073687e: lea      rdx, [rsp + 0x38]                           
  000140736883: mov      rcx, r15                                    
  000140736886: ... [16-way coord transform switch -> 0x1401b1090] ...
  000140736890: lea      rdx, [rsp + 0x38]                           
  000140736895: mov      rcx, r15                                    
  000140736898: ... [16-way coord transform switch -> 0x1401b1100] ...
  00014073689f: lea      rdx, [rsp + 0x38]                           
  0001407368a4: mov      rcx, r15                                    
  0001407368a7: ... [16-way coord transform switch -> 0x1401b1170] ...
  0001407368ae: lea      rdx, [rsp + 0x38]                           
  0001407368b3: mov      rcx, r15                                    
  0001407368b6: ... [16-way coord transform switch -> 0x1401b11e0] ...
  0001407368bd: lea      rdx, [rsp + 0x38]                           
  0001407368c2: mov      rcx, r15                                    
  0001407368c5: ... [16-way coord transform switch -> 0x1401b1250] ...
  0001407368cc: lea      rdx, [rsp + 0x38]                           
  0001407368d1: mov      rcx, r15                                    
  0001407368d4: ... [16-way coord transform switch -> 0x1401b12b0] ...
  0001407368db: lea      rdx, [rsp + 0x38]                           
  0001407368e0: mov      rcx, r15                                    
  0001407368e3: ... [16-way coord transform switch -> 0x1401b1320] ...
  0001407368ea: lea      rdx, [rsp + 0x38]                           
  0001407368ef: mov      rcx, r15                                    
  0001407368f2: ... [16-way coord transform switch -> 0x1401b1380] ...
  0001407368f9: lea      rdx, [rsp + 0x38]                           
  0001407368fe: mov      rcx, r15                                    
  000140736901: ... [16-way coord transform switch -> 0x1401b13f0] ...
  000140736908: lea      rdx, [rsp + 0x38]                           
  00014073690d: mov      rcx, r15                                    
  000140736910: ... [16-way coord transform switch -> 0x1401b1460] ...
  000140736915: cmp      dword ptr [r13 + 0xf0], 1                   
  00014073691d: jne      0x140736afb                                 
  000140736923: mov      eax, dword ptr [r13 + 0xf4]                 
  00014073692a: cmp      dword ptr [r13 + 0xf8], eax                 
  000140736931: jle      0x140736afb                                 
  000140736937: movzx    ecx, byte ptr [r13 + 0x33]                  
  00014073693c: movzx    eax, cl                                     
  00014073693f: shr      al, 2                                       
  000140736942: not      al                                          
  000140736944: test     al, 1                                       
  000140736946: je       0x140736afb                                 
  00014073694c: shr      cl, 3                                       
  00014073694f: not      cl                                          
  000140736951: test     cl, 1                                       
  000140736954: je       0x140736afb                                 
  00014073695a: mov      rax, qword ptr [rsp + 0x50]                 
  00014073695f: test     rax, rax                                    
  000140736962: je       0x140736aaf                                 
  000140736968: test     byte ptr [rax + 0x31], 2                    
  00014073696c: je       0x140736aaf                                 
  000140736972: lea      rdx, [rax + 0x110]                          
  000140736979: mov      qword ptr [rbp + 0x210], 0                  
  000140736984: mov      eax, dword ptr [rip + 0x3858b16]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073698a: cmp      eax, 0xf                                    
  00014073698d: ja       0x140736a97                                 
  000140736993: lea      r8, [rip - 0x73699a]                          ; 0x140000000 
  00014073699a: mov      ecx, dword ptr [r8 + rax*4 + 0x737930]      
  0001407369a2: add      rcx, r8                                     
  0001407369a5: jmp      rcx                                         
  0001407369a7: lea      rcx, [rbp + 0x210]                          
  0001407369ae: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140736a97: mov      ecx, dword ptr [rbp + 0x210]                
  000140736a9d: mov      eax, dword ptr [rbp + 0x214]                
  000140736aa3: xor      ecx, dword ptr [rsp + 0x30]                 
  000140736aa7: xor      eax, dword ptr [rsp + 0x34]                 
  000140736aab: or       ecx, eax                                    
  000140736aad: je       0x140736acc                                 
  000140736aaf: mov      rcx, r13                                    
  000140736ab2: call     0x1406923b0                                 
  000140736ab7: mov      r8, rax                                     
  000140736aba: lea      rdx, [rsp + 0x30]                           
  000140736abf: lea      rcx, [rbp - 0x38]                           
  000140736ac3: call     0x140794610                                   ; FUN_140794610 (157B)
  000140736ac8: test     al, al                                      
  000140736aca: jne      0x140736afb                                 
  000140736acc: lea      rdx, [rbp + 0x210]                          
  000140736ad3: mov      rcx, r13                                    
  000140736ad6: call     0x14057c630                                   ; FUN_14057c630 (239B)
  000140736adb: mov      eax, dword ptr [rax]                        
  000140736add: sub      dword ptr [r13 + 0xf8], eax                 
  000140736ae4: mov      eax, dword ptr [r13 + 0xf4]                 
  000140736aeb: cmp      dword ptr [r13 + 0xf8], eax                 
  000140736af2: jge      0x140736afb                                 
  000140736af4: mov      dword ptr [r13 + 0xf8], eax                 
  000140736afb: mov      dword ptr [r13 + 0xf0], r12d                
  000140736b02: jmp      0x140736c8b                                 
  000140736b07: cmp      byte ptr [r13 + 0xe0], 0                    
  000140736b0f: je       0x140736b1e                                 
  000140736b11: mov      byte ptr [r13 + 0xe0], 0                    
  000140736b19: jmp      0x140736c8b                                 
  000140736b1e: mov      eax, dword ptr [rip + 0x385897c]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140736b24: mov      qword ptr [rbp + 0x210], 0                  
  000140736b2f: cmp      eax, 0xf                                    
  000140736b32: ja       0x140736c6b                                 
  000140736b38: mov      ecx, dword ptr [r10 + rax*4 + 0x737970]     
  000140736b40: add      rcx, r10                                    
  000140736b43: jmp      rcx                                         
  000140736b45: mov      rdx, r15                                    
  000140736b48: lea      rcx, [rbp + 0x210]                          
  000140736b4f: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140736b59: mov      rdx, r15                                    
  000140736b5c: lea      rcx, [rbp + 0x210]                          
  000140736b63: ... [16-way coord transform switch -> 0x1401adf20] ...
  000140736b6d: mov      rdx, r15                                    
  000140736b70: lea      rcx, [rbp + 0x210]                          
  000140736b77: ... [16-way coord transform switch -> 0x1401adfd0] ...
  000140736b81: mov      rdx, r15                                    
  000140736b84: lea      rcx, [rbp + 0x210]                          
  000140736b8b: ... [16-way coord transform switch -> 0x1401ae090] ...
  000140736b95: mov      rdx, r15                                    
  000140736b98: lea      rcx, [rbp + 0x210]                          
  000140736b9f: ... [16-way coord transform switch -> 0x1401ae140] ...
  000140736ba9: mov      rdx, r15                                    
  000140736bac: lea      rcx, [rbp + 0x210]                          
  000140736bb3: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  000140736bbd: mov      rdx, r15                                    
  000140736bc0: lea      rcx, [rbp + 0x210]                          
  000140736bc7: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  000140736bd1: mov      rdx, r15                                    
  000140736bd4: lea      rcx, [rbp + 0x210]                          
  000140736bdb: ... [16-way coord transform switch -> 0x1401ae360] ...
  000140736be5: mov      rdx, r15                                    
  000140736be8: lea      rcx, [rbp + 0x210]                          
  000140736bef: ... [16-way coord transform switch -> 0x1401ae420] ...
  000140736bf6: mov      rdx, r15                                    
  000140736bf9: lea      rcx, [rbp + 0x210]                          
  000140736c00: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  000140736c07: mov      rdx, r15                                    
  000140736c0a: lea      rcx, [rbp + 0x210]                          
  000140736c11: ... [16-way coord transform switch -> 0x1401ae590] ...
  000140736c18: mov      rdx, r15                                    
  000140736c1b: lea      rcx, [rbp + 0x210]                          
  000140736c22: ... [16-way coord transform switch -> 0x1401ae630] ...
  000140736c29: mov      rdx, r15                                    
  000140736c2c: lea      rcx, [rbp + 0x210]                          
  000140736c33: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  000140736c3a: mov      rdx, r15                                    
  000140736c3d: lea      rcx, [rbp + 0x210]                          
  000140736c44: ... [16-way coord transform switch -> 0x1401ae780] ...
  000140736c4b: mov      rdx, r15                                    
  000140736c4e: lea      rcx, [rbp + 0x210]                          
  000140736c55: ... [16-way coord transform switch -> 0x1401ae830] ...
  000140736c5c: mov      rdx, r15                                    
  000140736c5f: lea      rcx, [rbp + 0x210]                          
  000140736c66: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  000140736c6b: mov      ecx, dword ptr [rbp + 0x214]                
  000140736c71: mov      eax, dword ptr [rbp + 0x210]                
  000140736c77: xor      ecx, dword ptr [rsp + 0x3c]                 
  000140736c7b: xor      eax, dword ptr [rsp + 0x38]                 
  000140736c7f: or       ecx, eax                                    
  000140736c81: jne      0x140736c8b                                 
  000140736c83: add      dword ptr [r13 + 0xf0], 7                   
  000140736c8b: cmp      byte ptr [rbp + 0x200], 0                   
  000140736c92: mov      ebx, 0x80                                   
  000140736c97: jne      0x140736cdc                                 
  000140736c99: lea      rcx, [r13 + 0x98]                           
  000140736ca0: lea      rdx, [rbp + 0x200]                          
  000140736ca7: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  000140736cac: mov      edx, dword ptr [rsp + 0x34]                 
  000140736cb0: mov      ecx, dword ptr [rsp + 0x30]                 
  000140736cb4: xor      edx, dword ptr [rax + 4]                    
  000140736cb7: xor      ecx, dword ptr [rax]                        
  000140736cb9: mov      eax, 0x20                                   
  000140736cbe: or       edx, ecx                                    
  000140736cc0: cmove    eax, ebx                                    
  000140736cc3: cmp      dword ptr [r13 + 0xf0], eax                 
  000140736cca: jbe      0x140737630                                 
  000140736cd0: lea      rdx, [rbp + 0x200]                          
  000140736cd7: jmp      0x14073761f                                 
  000140736cdc: mov      rcx, r13                                    
  000140736cdf: mov      r15d, 0xffffffff                            
  000140736ce5: call     0x140725010                                 
  000140736cea: test     rax, rax                                    
  000140736ced: je       0x140736d03                                 
  000140736cef: mov      rdx, qword ptr [rax]                        
  000140736cf2: mov      rcx, rax                                    
  000140736cf5: call     qword ptr [rdx]                             
  000140736cf7: mov      r15d, eax                                   
  000140736cfa: cmp      eax, 1                                      
  000140736cfd: je       0x14073758b                                 
  000140736d03: mov      rcx, r13                                    
  000140736d06: call     0x140731e50                                 
  000140736d0b: test     al, al                                      
  000140736d0d: jne      0x14073758b                                 
  000140736d13: cmp      dword ptr [r13 + 0xf0], 0x40                
  000140736d1b: jbe      0x140736d35                                 
  000140736d1d: lea      rdx, [rbp + 0x210]                          
  000140736d24: mov      rcx, r13                                    
  000140736d27: call     0x14057c630                                   ; FUN_14057c630 (239B)
  000140736d2c: mov      eax, dword ptr [rax]                        
  000140736d2e: add      dword ptr [r13 + 0xf8], eax                 
  000140736d35: xor      r14d, dword ptr [rsp + 0x30]                
  000140736d3a: xor      esi, dword ptr [rsp + 0x34]                 
  000140736d3e: or       r14d, esi                                   
  000140736d41: jne      0x140737630                                 
  000140736d47: mov      rcx, r13                                    
  000140736d4a: call     0x14057b7d0                                   ; FUN_14057b7d0 (24B)
  000140736d4f: test     al, 7                                       
  000140736d51: jne      0x140737630                                 
  000140736d57: cmp      r15d, 0x15                                  
  000140736d5b: je       0x140737630                                 
  000140736d61: cmp      qword ptr [rsp + 0x50], 0                   
  000140736d67: je       0x140736d78                                 
  000140736d69: cmp      r15d, 0xd                                   
  000140736d6d: jne      0x140737630                                 
  000140736d73: jmp      0x14073725b                                 
  000140736d78: cmp      dword ptr [r13 + 0xf8], 0                   
  000140736d80: jne      0x14073725b                                 
  000140736d86: lea      r8, [rsp + 0x30]                            
  000140736d8b: lea      rdx, [rsp + 0x38]                           
  000140736d90: lea      rcx, [rbp - 0x48]                           
  000140736d94: call     0x14078ece0                                   ; FUN_14078ece0 (99B)
  000140736d99: test     al, al                                      
  000140736d9b: je       0x140737031                                 
  000140736da1: lea      r8, [rsp + 0x30]                            
  000140736da6: lea      rdx, [rsp + 0x38]                           
  000140736dab: lea      rcx, [rbp - 0x48]                           
  000140736daf: call     0x1407909b0                                   ; FUN_1407909b0 (83B)
  000140736db4: test     al, al                                      
  000140736db6: jne      0x140737031                                 
  000140736dbc: lea      r8, [rsp + 0x50]                            
  000140736dc1: mov      qword ptr [rbp + 0x218], 0                  
  000140736dcc: lea      rdx, [rbp + 0x218]                          
  000140736dd3: mov      qword ptr [rsp + 0x50], 0                   
  000140736ddc: lea      rcx, [rbp - 0x48]                           
  000140736de0: call     0x1407942b0                                 
  000140736de5: test     al, al                                      
  000140736de7: je       0x140737031                                 
  000140736ded: mov      ecx, dword ptr [rbp + 0x218]                
  000140736df3: mov      eax, dword ptr [rsp + 0x30]                 
  000140736df7: mov      r8d, dword ptr [rbp + 0x21c]                
  000140736dfe: sub      eax, ecx                                    
  000140736e00: mov      r9d, dword ptr [rsp + 0x50]                 
  000140736e05: mov      r10d, dword ptr [rsp + 0x54]                
  000140736e0a: sub      r9d, ecx                                    
  000140736e0d: movsxd   r11, eax                                    
  000140736e10: sub      r10d, r8d                                   
  000140736e13: sar      r9d, 8                                      
  000140736e17: movsxd   rax, r9d                                    
  000140736e1a: imul     r11, rax                                    
  000140736e1e: mov      eax, dword ptr [rsp + 0x34]                 
  000140736e22: sub      eax, r8d                                    
  000140736e25: sar      r10d, 8                                     
  000140736e29: movsxd   rdx, eax                                    
  000140736e2c: movsxd   rax, r10d                                   
  000140736e2f: imul     rdx, rax                                    
  000140736e33: add      r11, rdx                                    
  000140736e36: test     r11, r11                                    
  000140736e39: jg       0x140736e44                                 
  000140736e3b: mov      rax, qword ptr [rbp + 0x218]                
  000140736e42: jmp      0x140736e8c                                 
  000140736e44: mov      eax, r9d                                    
  000140736e47: mov      edx, r10d                                   
  000140736e4a: imul     eax, r9d                                    
  000140736e4e: imul     edx, r10d                                   
  000140736e52: add      edx, eax                                    
  000140736e54: mov      eax, edx                                    
  000140736e56: shl      rax, 8                                      
  000140736e5a: mov      ebx, edx                                    
  000140736e5c: cmp      r11, rax                                    
  000140736e5f: jl       0x140736e68                                 
  000140736e61: mov      rax, qword ptr [rsp + 0x50]                 
  000140736e66: jmp      0x140736e8c                                 
  000140736e68: mov      rax, r11                                    
  000140736e6b: cqo                                                  
  000140736e6d: idiv     rbx                                         
  000140736e70: mov      edx, eax                                    
  000140736e72: imul     eax, r10d                                   
  000140736e76: imul     edx, r9d                                    
  000140736e7a: add      edx, ecx                                    
  000140736e7c: add      eax, r8d                                    
  000140736e7f: mov      dword ptr [rsp + 0x58], edx                 
  000140736e83: mov      dword ptr [rsp + 0x5c], eax                 
  000140736e87: mov      rax, qword ptr [rsp + 0x58]                 
  000140736e8c: mov      qword ptr [rsp + 0x30], rax                 
  000140736e91: lea      rsi, [rip - 0x736e98]                         ; 0x140000000 
  000140736e98: mov      eax, dword ptr [rip + 0x3858602]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140736e9e: cmp      eax, 0xf                                    
  000140736ea1: ja       0x140737038                                 
  000140736ea7: mov      ecx, dword ptr [rsi + rax*4 + 0x7379b0]     
  000140736eae: add      rcx, rsi                                    
  000140736eb1: jmp      rcx                                         
  000140736eb3: lea      rbx, [r13 + 0xc0]                           
  000140736eba: mov      rcx, rbx                                    
  000140736ebd: lea      rdx, [rsp + 0x30]                           
  000140736ec2: ... [16-way coord transform switch -> 0x1401b0dd0] ...
  000140736ecc: lea      rbx, [r13 + 0xc0]                           
  000140736ed3: mov      rcx, rbx                                    
  000140736ed6: lea      rdx, [rsp + 0x30]                           
  000140736edb: ... [16-way coord transform switch -> 0x1401b0e40] ...
  000140736ee5: lea      rbx, [r13 + 0xc0]                           
  000140736eec: mov      rcx, rbx                                    
  000140736eef: lea      rdx, [rsp + 0x30]                           
  000140736ef4: ... [16-way coord transform switch -> 0x1401b0eb0] ...
  000140736efe: lea      rbx, [r13 + 0xc0]                           
  000140736f05: mov      rcx, rbx                                    
  000140736f08: lea      rdx, [rsp + 0x30]                           
  000140736f0d: ... [16-way coord transform switch -> 0x1401b0f30] ...
  000140736f17: lea      rbx, [r13 + 0xc0]                           
  000140736f1e: mov      rcx, rbx                                    
  000140736f21: lea      rdx, [rsp + 0x30]                           
  000140736f26: ... [16-way coord transform switch -> 0x1401b0fa0] ...
  000140736f30: lea      rbx, [r13 + 0xc0]                           
  000140736f37: mov      rcx, rbx                                    
  000140736f3a: lea      rdx, [rsp + 0x30]                           
  000140736f3f: ... [16-way coord transform switch -> 0x1401b1010] ...
  000140736f49: lea      rbx, [r13 + 0xc0]                           
  000140736f50: mov      rcx, rbx                                    
  000140736f53: lea      rdx, [rsp + 0x30]                           
  000140736f58: ... [16-way coord transform switch -> 0x1401b1090] ...
  000140736f62: lea      rbx, [r13 + 0xc0]                           
  000140736f69: mov      rcx, rbx                                    
  000140736f6c: lea      rdx, [rsp + 0x30]                           
  000140736f71: ... [16-way coord transform switch -> 0x1401b1100] ...
  000140736f7b: lea      rbx, [r13 + 0xc0]                           
  000140736f82: mov      rcx, rbx                                    
  000140736f85: lea      rdx, [rsp + 0x30]                           
  000140736f8a: ... [16-way coord transform switch -> 0x1401b1170] ...
  000140736f94: lea      rbx, [r13 + 0xc0]                           
  000140736f9b: mov      rcx, rbx                                    
  000140736f9e: lea      rdx, [rsp + 0x30]                           
  000140736fa3: ... [16-way coord transform switch -> 0x1401b11e0] ...
  000140736fad: lea      rbx, [r13 + 0xc0]                           
  000140736fb4: mov      rcx, rbx                                    
  000140736fb7: lea      rdx, [rsp + 0x30]                           
  000140736fbc: ... [16-way coord transform switch -> 0x1401b1250] ...
  000140736fc3: lea      rbx, [r13 + 0xc0]                           
  000140736fca: mov      rcx, rbx                                    
  000140736fcd: lea      rdx, [rsp + 0x30]                           
  000140736fd2: ... [16-way coord transform switch -> 0x1401b12b0] ...
  000140736fd9: lea      rbx, [r13 + 0xc0]                           
  000140736fe0: mov      rcx, rbx                                    
  000140736fe3: lea      rdx, [rsp + 0x30]                           
  000140736fe8: ... [16-way coord transform switch -> 0x1401b1320] ...
  000140736fef: lea      rbx, [r13 + 0xc0]                           
  000140736ff6: mov      rcx, rbx                                    
  000140736ff9: lea      rdx, [rsp + 0x30]                           
  000140736ffe: ... [16-way coord transform switch -> 0x1401b1380] ...
  000140737005: lea      rbx, [r13 + 0xc0]                           
  00014073700c: mov      rcx, rbx                                    
  00014073700f: lea      rdx, [rsp + 0x30]                           
  000140737014: ... [16-way coord transform switch -> 0x1401b13f0] ...
  00014073701b: lea      rbx, [r13 + 0xc0]                           
  000140737022: mov      rcx, rbx                                    
  000140737025: lea      rdx, [rsp + 0x30]                           
  00014073702a: ... [16-way coord transform switch -> 0x1401b1460] ...
  000140737031: lea      rsi, [rip - 0x737038]                         ; 0x140000000 
  000140737038: lea      rbx, [r13 + 0xc0]                           
  00014073703f: mov      rax, qword ptr [rsp + 0x30]                 
  000140737044: mov      rcx, r13                                    
  000140737047: mov      qword ptr [rbp + 0x210], rax                
  00014073704e: call     0x1406923b0                                 
  000140737053: mov      r8, rax                                     
  000140737056: lea      r9, [rbp + 0x210]                           
  00014073705d: lea      rdx, [rsp + 0x30]                           
  000140737062: lea      rcx, [rbp - 0x38]                           
  000140737066: call     0x140792dc0                                 
  00014073706b: test     al, al                                      
  00014073706d: je       0x14073725b                                 
  000140737073: mov      ecx, dword ptr [rbp + 0x210]                
  000140737079: mov      eax, dword ptr [rbp + 0x214]                
  00014073707f: xor      ecx, dword ptr [rsp + 0x30]                 
  000140737083: xor      eax, dword ptr [rsp + 0x34]                 
  000140737087: or       ecx, eax                                    
  000140737089: je       0x14073725b                                 
  00014073708f: mov      eax, dword ptr [rip + 0x385840b]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140737095: cmp      eax, 0xf                                    
  000140737098: ja       0x1407371d0                                 
  00014073709e: mov      edx, dword ptr [rsi + rax*4 + 0x7379f0]     
  0001407370a5: add      rdx, rsi                                    
  0001407370a8: jmp      rdx                                         
  0001407370aa: lea      rdx, [rbp + 0x210]                          
  0001407370b1: mov      rcx, rbx                                    
  0001407370b4: ... [16-way coord transform switch -> 0x1401b0dd0] ...
  0001407370be: lea      rdx, [rbp + 0x210]                          
  0001407370c5: mov      rcx, rbx                                    
  0001407370c8: ... [16-way coord transform switch -> 0x1401b0e40] ...
  0001407370d2: lea      rdx, [rbp + 0x210]                          
  0001407370d9: mov      rcx, rbx                                    
  0001407370dc: ... [16-way coord transform switch -> 0x1401b0eb0] ...
  0001407370e6: lea      rdx, [rbp + 0x210]                          
  0001407370ed: mov      rcx, rbx                                    
  0001407370f0: ... [16-way coord transform switch -> 0x1401b0f30] ...
  0001407370fa: lea      rdx, [rbp + 0x210]                          
  000140737101: mov      rcx, rbx                                    
  000140737104: ... [16-way coord transform switch -> 0x1401b0fa0] ...
  00014073710e: lea      rdx, [rbp + 0x210]                          
  000140737115: mov      rcx, rbx                                    
  000140737118: ... [16-way coord transform switch -> 0x1401b1010] ...
  000140737122: lea      rdx, [rbp + 0x210]                          
  000140737129: mov      rcx, rbx                                    
  00014073712c: ... [16-way coord transform switch -> 0x1401b1090] ...
  000140737136: lea      rdx, [rbp + 0x210]                          
  00014073713d: mov      rcx, rbx                                    
  000140737140: ... [16-way coord transform switch -> 0x1401b1100] ...
  00014073714a: lea      rdx, [rbp + 0x210]                          
  000140737151: mov      rcx, rbx                                    
  000140737154: ... [16-way coord transform switch -> 0x1401b1170] ...
  00014073715b: lea      rdx, [rbp + 0x210]                          
  000140737162: mov      rcx, rbx                                    
  000140737165: ... [16-way coord transform switch -> 0x1401b11e0] ...
  00014073716c: lea      rdx, [rbp + 0x210]                          
  000140737173: mov      rcx, rbx                                    
  000140737176: ... [16-way coord transform switch -> 0x1401b1250] ...
  00014073717d: lea      rdx, [rbp + 0x210]                          
  000140737184: mov      rcx, rbx                                    
  000140737187: ... [16-way coord transform switch -> 0x1401b12b0] ...
  00014073718e: lea      rdx, [rbp + 0x210]                          
  000140737195: mov      rcx, rbx                                    
  000140737198: ... [16-way coord transform switch -> 0x1401b1320] ...
  00014073719f: lea      rdx, [rbp + 0x210]                          
  0001407371a6: mov      rcx, rbx                                    
  0001407371a9: ... [16-way coord transform switch -> 0x1401b1380] ...
  0001407371b0: lea      rdx, [rbp + 0x210]                          
  0001407371b7: mov      rcx, rbx                                    
  0001407371ba: ... [16-way coord transform switch -> 0x1401b13f0] ...
  0001407371c1: lea      rdx, [rbp + 0x210]                          
  0001407371c8: mov      rcx, rbx                                    
  0001407371cb: ... [16-way coord transform switch -> 0x1401b1460] ...
  0001407371d0: mov      ecx, dword ptr [rbp + 0x214]                
  0001407371d6: mov      rax, qword ptr [rbp + 0x210]                
  0001407371dd: mov      r9d, eax                                    
  0001407371e0: mov      qword ptr [rsp + 0x30], rax                 
  0001407371e5: xor      r9d, ecx                                    
  0001407371e8: mov      r8d, eax                                    
  0001407371eb: xor      r8d, ecx                                    
  0001407371ee: and      r9d, 0x55555555                             
  0001407371f5: xor      r9d, ecx                                    
  0001407371f8: and      r8d, 0x55555555                             
  0001407371ff: mov      ecx, r9d                                    
  000140737202: xor      r8d, eax                                    
  000140737205: shr      ecx, 0xc                                    
  000140737208: mov      edx, r9d                                    
  00014073720b: sub      edx, ecx                                    
  00014073720d: not      edx                                         
  00014073720f: mov      ecx, edx                                    
  000140737211: and      ecx, 0xfff                                  
  000140737217: sub      r8d, dword ptr [rsi + rcx*4 + 0x3eab1f0]    
  00014073721f: mov      ecx, r8d                                    
  000140737222: shr      ecx, 0xc                                    
  000140737225: add      ecx, r8d                                    
  000140737228: and      ecx, 0xfff                                  
  00014073722e: mov      edx, dword ptr [rsi + rcx*4 + 0x3eab1f0]    
  000140737235: mov      dword ptr [r13 + 0xc8], r8d                 
  00014073723c: xor      edx, r9d                                    
  00014073723f: mov      dword ptr [r13 + 0xcc], edx                 
  000140737246: mov      dword ptr [r13 + 0xd0], r8d                 
  00014073724d: mov      ecx, dword ptr [r13 + 0xcc]                 
  000140737254: mov      dword ptr [r13 + 0xd4], ecx                 
  00014073725b: lea      rdx, [rbp + 0x200]                          
  000140737262: mov      rcx, r13                                    
  000140737265: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073726a: mov      eax, dword ptr [rsp + 0x34]                 
  00014073726e: sub      eax, dword ptr [rsp + 0x3c]                 
  000140737272: movsxd   r8, eax                                     
  000140737275: mov      eax, dword ptr [rsp + 0x30]                 
  000140737279: sub      eax, dword ptr [rsp + 0x38]                 
  00014073727d: movsxd   r9, eax                                     
  000140737280: mov      eax, dword ptr [rbp + 0x200]                
  000140737286: imul     r9, r9                                      
  00014073728a: imul     r8, r8                                      
  00014073728e: lea      ecx, [rax + rax*4]                          
  000140737291: lea      edx, [rdi + rcx*2]                          
  000140737294: movsxd   rcx, edx                                    
  000140737297: imul     rcx, rcx                                    
  00014073729b: add      r9, r8                                      
  00014073729e: cmp      r9, rcx                                     
  0001407372a1: ja       0x140737630                                 
  0001407372a7: lea      r8d, [rax + rdi]                            
  0001407372ab: lea      rdx, [rsp + 0x30]                           
  0001407372b0: lea      rcx, [rbp - 0x20]                           
  0001407372b4: call     0x1405934a0                                   ; FUN_1405934a0 (205B)
  0001407372b9: movsxd   rsi, dword ptr [rbp + 0x200]                
  0001407372c0: lea      rcx, [rbp - 0x20]                           
  0001407372c4: or       dword ptr [rbp + 0xc], 0x70000000           
  0001407372cb: mov      rdx, r13                                    
  0001407372ce: and      dword ptr [rbp + 0x10], 0x8fffffff          
  0001407372d5: movsxd   rax, edi                                    
  0001407372d8: imul     rax, rax                                    
  0001407372dc: imul     rsi, rsi                                    
  0001407372e0: sar      rax, 0xc                                    
  0001407372e4: mov      byte ptr [rbp + 0x24], 1                    
  0001407372e8: sar      rsi, 0xc                                    
  0001407372ec: cmp      eax, esi                                    
  0001407372ee: mov      edi, esi                                    
  0001407372f0: cmovge   edi, eax                                    
  0001407372f3: mov      dword ptr [rbp + 0x218], edi                
  0001407372f9: call     0x140593cc0                                 
  0001407372fe: test     byte ptr [r13 + 0x32], 4                    
  000140737303: mov      ecx, 8                                      
  000140737308: mov      eax, 0x10                                   
  00014073730d: cmove    eax, ecx                                    
  000140737310: mov      rax, qword ptr [rax + r13]                  
  000140737314: mov      rcx, rax                                    
  000140737317: shl      rax, 5                                      
  00014073731b: shr      rcx, 0x3b                                   
  00014073731f: mov      rax, qword ptr [rax + 0x18]                 
  000140737323: mov      rcx, qword ptr [rax + rcx*8]                
  000140737327: mov      r14d, dword ptr [rcx + 0x48]                
  00014073732b: lea      rcx, [rbp - 0x20]                           
  00014073732f: call     0x1405941e0                                   ; FUN_1405941e0 (112B)
  000140737334: test     al, al                                      
  000140737336: je       0x14073755f                                 
  00014073733c: lea      rdi, [rip - 0x737343]                         ; 0x140000000 
  000140737343: lea      rcx, [rbp - 0x20]                           
  000140737347: call     0x140594db0                                 
  00014073734c: mov      rbx, rax                                    
  00014073734f: test     rax, rax                                    
  000140737352: je       0x140737548                                 
  000140737358: cmp      byte ptr [rax + 0x45], 0                    
  00014073735c: jg       0x140737548                                 
  000140737362: cmp      byte ptr [rax + 0x34], 0                    
  000140737366: jl       0x140737548                                 
  00014073736c: test     byte ptr [rax + 0x3a], 2                    
  000140737370: jne      0x140737548                                 
  000140737376: test     byte ptr [rax + 0x32], 4                    
  00014073737a: je       0x140737382                                 
  00014073737c: add      rax, 0x10                                   
  000140737380: jmp      0x140737386                                 
  000140737382: add      rax, 8                                      
  000140737386: mov      rax, qword ptr [rax]                        
  000140737389: mov      rcx, rax                                    
  00014073738c: shl      rax, 5                                      
  000140737390: shr      rcx, 0x3b                                   
  000140737394: mov      rax, qword ptr [rax + 0x18]                 
  000140737398: mov      rcx, qword ptr [rax + rcx*8]                
  00014073739c: test     dword ptr [rcx + 0x48], r14d                
  0001407373a0: je       0x140737548                                 
  0001407373a6: lea      rdx, [rbp + 0x210]                          
  0001407373ad: mov      rcx, rbx                                    
  0001407373b0: call     0x14057c630                                   ; FUN_14057c630 (239B)
  0001407373b5: cmp      byte ptr [rbx + 0x93], 8                    
  0001407373bc: jae      0x1407373fd                                 
  0001407373be: movzx    r8d, byte ptr [r13 + 0x44]                  
  0001407373c3: xor      r9d, r9d                                    
  0001407373c6: mov      rcx, rbx                                    
  0001407373c9: lea      edx, [r9 + 9]                               
  0001407373cd: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  0001407373d2: test     al, al                                      
  0001407373d4: je       0x1407373f2                                 
  0001407373d6: mov      rcx, rbx                                    
  0001407373d9: call     0x140724940                                 
  0001407373de: test     al, al                                      
  0001407373e0: jne      0x1407373f2                                 
  0001407373e2: cmp      byte ptr [rbx + 0x47], al                   
  0001407373e5: jg       0x1407373f2                                 
  0001407373e7: cmp      byte ptr [rbx + 0x46], al                   
  0001407373ea: jg       0x1407373f2                                 
  0001407373ec: test     byte ptr [rbx + 0x34], 2                    
  0001407373f0: je       0x1407373fd                                 
  0001407373f2: mov      eax, dword ptr [rbp + 0x210]                
  0001407373f8: jmp      0x140737530                                 
  0001407373fd: mov      eax, dword ptr [rip + 0x385809d]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140737403: lea      rdx, [rbx + 0xc0]                           
  00014073740a: mov      qword ptr [rsp + 0x48], 0                   
  000140737413: cmp      eax, 0xf                                    
  000140737416: ja       0x1407374f5                                 
  00014073741c: mov      ecx, dword ptr [rdi + rax*4 + 0x737a30]     
  000140737423: add      rcx, rdi                                    
  000140737426: jmp      rcx                                         
  000140737428: lea      rcx, [rsp + 0x48]                           
  00014073742d: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001407374f5: mov      eax, dword ptr [rsp + 0x34]                 
  0001407374f9: sub      eax, dword ptr [rsp + 0x4c]                 
  0001407374fd: mov      edx, dword ptr [rbp + 0x200]                
  000140737503: movsxd   r8, eax                                     
  000140737506: mov      eax, dword ptr [rsp + 0x30]                 
  00014073750a: sub      eax, dword ptr [rsp + 0x48]                 
  00014073750e: movsxd   r9, eax                                     
  000140737511: mov      eax, dword ptr [rbp + 0x210]                
  000140737517: add      edx, eax                                    
  000140737519: imul     r9, r9                                      
  00014073751d: imul     r8, r8                                      
  000140737521: movsxd   rcx, edx                                    
  000140737524: imul     rcx, rcx                                    
  000140737528: add      r9, r8                                      
  00014073752b: cmp      r9, rcx                                     
  00014073752e: jae      0x140737548                                 
  000140737530: add      eax, 0x200                                  
  000140737535: movsxd   rcx, eax                                    
  000140737538: imul     rcx, rcx                                    
  00014073753c: mov      dword ptr [rbp + 0x210], eax                
  000140737542: sar      rcx, 0xc                                    
  000140737546: add      esi, ecx                                    
  000140737548: lea      rcx, [rbp - 0x20]                           
  00014073754c: call     0x1405941e0                                   ; FUN_1405941e0 (112B)
  000140737551: test     al, al                                      
  000140737553: jne      0x140737343                                 
  000140737559: mov      edi, dword ptr [rbp + 0x218]                
  00014073755f: cmp      esi, edi                                    
  000140737561: jle      0x14073757d                                 
  000140737563: mov      eax, dword ptr [rbp + 0x200]                
  000140737569: nop      dword ptr [rax]                             
  000140737570: add      dword ptr [r13 + 0xf8], eax                 
  000140737577: sub      esi, edi                                    
  000140737579: cmp      esi, edi                                    
  00014073757b: jg       0x140737570                                 
  00014073757d: lea      rcx, [rbp - 0x20]                           
  000140737581: call     0x1405937f0                                   ; FUN_1405937f0 (80B)
  000140737586: jmp      0x140737630                                 
  00014073758b: lea      rcx, [r13 + 0x98]                           
  000140737592: lea      rdx, [rbp + 0x210]                          
  000140737599: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  00014073759e: mov      edx, dword ptr [rsp + 0x34]                 
  0001407375a2: mov      ecx, dword ptr [rsp + 0x30]                 
  0001407375a6: xor      edx, dword ptr [rax + 4]                    
  0001407375a9: xor      ecx, dword ptr [rax]                        
  0001407375ab: or       edx, ecx                                    
  0001407375ad: jne      0x1407375f1                                 
  0001407375af: mov      eax, dword ptr [rsp + 0x3c]                 
  0001407375b3: lea      rdx, [rbp + 0x210]                          
  0001407375ba: sub      eax, esi                                    
  0001407375bc: mov      rcx, r13                                    
  0001407375bf: movsxd   rbx, eax                                    
  0001407375c2: mov      eax, dword ptr [rsp + 0x38]                 
  0001407375c6: sub      eax, r14d                                   
  0001407375c9: movsxd   rdi, eax                                    
  0001407375cc: call     0x14057c630                                   ; FUN_14057c630 (239B)
  0001407375d1: imul     rdi, rdi                                    
  0001407375d5: imul     rbx, rbx                                    
  0001407375d9: mov      eax, dword ptr [rax]                        
  0001407375db: shl      eax, 2                                      
  0001407375de: cdqe                                                 
  0001407375e0: imul     rax, rax                                    
  0001407375e4: add      rdi, rbx                                    
  0001407375e7: cmp      rdi, rax                                    
  0001407375ea: jae      0x14073760a                                 
  0001407375ec: mov      ebx, 0x80                                   
  0001407375f1: cmp      r15d, 1                                     
  0001407375f5: mov      eax, 0xc                                    
  0001407375fa: mov      ecx, 0x18                                   
  0001407375ff: cmove    ecx, eax                                    
  000140737602: xor      edx, edx                                    
  000140737604: mov      eax, ebx                                    
  000140737606: div      ecx                                         
  000140737608: jmp      0x14073760f                                 
  00014073760a: mov      eax, 0x80                                   
  00014073760f: cmp      dword ptr [r13 + 0xf0], eax                 
  000140737616: jbe      0x140737630                                 
  000140737618: lea      rdx, [rbp + 0x210]                          
  00014073761f: mov      rcx, r13                                    
  000140737622: call     0x14057c630                                   ; FUN_14057c630 (239B)
  000140737627: mov      eax, dword ptr [rax]                        
  000140737629: add      dword ptr [r13 + 0xf8], eax                 
  000140737630: mov      ecx, dword ptr [r13 + 0x7c]                 
  000140737634: add      ecx, dword ptr [rsp + 0x38]                 
  000140737638: mov      dword ptr [rbp - 0x78], ecx                 
  00014073763b: mov      ecx, dword ptr [r13 + 0x80]                 
  000140737642: add      ecx, dword ptr [rsp + 0x3c]                 
  000140737646: mov      dword ptr [rbp - 0x74], ecx                 
  000140737649: lea      rcx, [rbp - 0x78]                           
  00014073764d: call     0x140562e00                                 
  000140737652: mov      eax, dword ptr [rbp - 0x78]                 
  000140737655: mov      ecx, 8                                      
  00014073765a: sub      eax, dword ptr [rsp + 0x38]                 
  00014073765e: mov      dword ptr [rbp + 0x200], eax                
  000140737664: mov      eax, dword ptr [rbp - 0x74]                 
  000140737667: sub      eax, dword ptr [rsp + 0x3c]                 
  00014073766b: mov      dword ptr [rbp + 0x204], eax                
  000140737671: mov      rax, qword ptr [rbp + 0x200]                
  000140737678: mov      qword ptr [r13 + 0x7c], rax                 
  00014073767c: mov      eax, 0x10                                   
  000140737681: test     byte ptr [r13 + 0x32], 4                    
  000140737686: cmove    eax, ecx                                    
  000140737689: mov      rax, qword ptr [rax + r13]                  
  00014073768d: shl      rax, 5                                      
  000140737691: test     byte ptr [rax + 0xec], 2                    
  000140737698: je       0x140737799                                 
  00014073769e: cmp      byte ptr [rbp + 0x208], cl                  
  0001407376a4: jne      0x140737799                                 
  0001407376aa: movsxd   rcx, dword ptr [r13 + 0x7c]                 
  0001407376ae: movsxd   rax, dword ptr [r13 + 0x80]                 
  0001407376b5: mov      rdx, rcx                                    
  0001407376b8: imul     rdx, rdx                                    
  0001407376bc: imul     rax, rax                                    
  0001407376c0: add      rax, rdx                                    
  0001407376c3: je       0x140737799                                 
  0001407376c9: mov      edx, dword ptr [r13 + 0x80]                 
  0001407376d0: mov      ebx, dword ptr [r13 + 0x84]                 
  0001407376d7: neg      edx                                         
  0001407376d9: call     0x1401d6cd0                                   ; FUN_1401d6cd0 (863B)
  0001407376de: mov      r10d, dword ptr [r13 + 0x84]                
  0001407376e5: lea      rdx, [r13 + 0x10]                           
  0001407376e9: mov      ecx, eax                                    
  0001407376eb: mov      r8d, eax                                    
  0001407376ee: sub      ecx, r10d                                   
  0001407376f1: dec      ecx                                         
  0001407376f3: shl      ecx, 0x11                                   
  0001407376f6: sar      ecx, 0x11                                   
  0001407376f9: inc      ecx                                         
  0001407376fb: movsxd   r9, ecx                                     
  0001407376fe: shr      r9, 0x20                                    
  000140737702: mov      eax, r9d                                    
  000140737705: xor      eax, ecx                                    
  000140737707: lea      rcx, [r13 + 8]                              
  00014073770b: sub      eax, r9d                                    
  00014073770e: test     byte ptr [r13 + 0x32], 0x10                 
  000140737713: cmove    rdx, rcx                                    
  000140737717: mov      rcx, qword ptr [rdx]                        
  00014073771a: mov      rdx, rcx                                    
  00014073771d: shl      rcx, 5                                      
  000140737721: shr      rdx, 0x3b                                   
  000140737725: mov      rcx, qword ptr [rcx + 0x18]                 
  000140737729: mov      rdx, qword ptr [rcx + rdx*8]                
  00014073772d: mov      ecx, dword ptr [rdx + 0x1e0]                
  000140737733: cmp      eax, ecx                                    
  000140737735: jle      0x140737788                                 
  000140737737: lea      edx, [rcx + rcx]                            
  00014073773a: cmp      eax, edx                                    
  00014073773c: jge      0x140737745                                 
  00014073773e: cdq                                                  
  00014073773f: sub      eax, edx                                    
  000140737741: sar      eax, 1                                      
  000140737743: mov      ecx, eax                                    
  000140737745: mov      r8d, r9d                                    
  000140737748: mov      qword ptr [rbp + 0x200], 0                  
  000140737753: mov      rax, qword ptr [rbp + 0x200]                
  00014073775a: xor      r8d, ecx                                    
  00014073775d: sub      r8d, r9d                                    
  000140737760: mov      qword ptr [r13 + 0x7c], rax                 
  000140737764: add      r8d, r10d                                   
  000140737767: mov      byte ptr [r13 + 0x93], 4                    
  00014073776f: shl      r8d, 0x11                                   
  000140737773: sub      r8d, 0x20000                                
  00014073777a: mov      dword ptr [r13 + 0xf0], r12d                
  000140737781: sar      r8d, 0x11                                   
  000140737785: inc      r8d                                         
  000140737788: mov      dword ptr [r13 + 0x84], r8d                 
  00014073778f: cmp      r8d, ebx                                    
  000140737792: je       0x140737799                                 
  000140737794: or       byte ptr [r13 + 0x31], 0x80                 
  000140737799: add      rsp, 0x2b8                                  
  0001407377a0: pop      r15                                         
  0001407377a2: pop      r14                                         
  0001407377a4: pop      r13                                         
  0001407377a6: pop      r12                                         
  0001407377a8: pop      rdi                                         
  0001407377a9: pop      rsi                                         
  0001407377aa: pop      rbx                                         
  0001407377ab: pop      rbp                                         
  0001407377ac: ret                                                  
  0001407377ad: nop      dword ptr [rax]                             
  0001407377b0: push     rdi                                         
  0001407377b1: pop      rdx                                         
  0001407377b2: jae      0x1407377b4                                 
  0001407377b4: pop      dx                                          
  0001407377b6: jae      0x1407377b8                                 
  0001407377b8: jne      0x140737814                                 
  0001407377ba: jae      0x1407377bc                                 
  0001407377bc: test     byte ptr [rdx + 0x73], bl                   
  0001407377bf: add      byte ptr [rbx - 0x5dff8ca6], dl             
  0001407377c5: pop      rdx                                         
  0001407377c6: jae      0x1407377c8                                 
  0001407377c8: scasb    al, byte ptr [rdi]                          
  0001407377c9: pop      rdx                                         
  0001407377ca: jae      0x1407377cc                                 
  0001407377cc: mov      edx, 0xc600735a                             
  0001407377d1: pop      rdx                                         
  0001407377d2: jae      0x1407377d4                                 
  0001407377d4: rcr      byte ptr [rdx + 0x73], cl                   
  0001407377d7: add      dh, bl                                      
  0001407377d9: pop      rdx                                         
  0001407377da: jae      0x1407377dc                                 

=== FUN_140737b10 @ 0x140737b10 [0x140737b10..0x140738d74, total=4708B, showing=4708B] ===
  000140737b10: mov      qword ptr [rsp + 0x18], rbx                 
  000140737b15: mov      dword ptr [rsp + 0x10], edx                 
  000140737b19: push     rbp                                         
  000140737b1a: push     rsi                                         
  000140737b1b: push     rdi                                         
  000140737b1c: push     r12                                         
  000140737b1e: push     r13                                         
  000140737b20: push     r14                                         
  000140737b22: push     r15                                         
  000140737b24: lea      rbp, [rsp - 0x2c90]                         
  000140737b2c: mov      eax, 0x2d90                                 
  000140737b31: call     0x141bba710                                   ; FUN_141bba710 (78B)
  000140737b36: sub      rsp, rax                                    
  000140737b39: mov      eax, dword ptr [rip + 0x3857961]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140737b3f: lea      r12, [rip - 0x737b46]                         ; 0x140000000 
  000140737b46: xor      esi, esi                                    
  000140737b48: mov      edi, edx                                    
  000140737b4a: mov      qword ptr [rsp + 0x38], rsi                 
  000140737b4f: movzx    ebx, r9b                                    
  000140737b53: lea      rdx, [rcx + 0x110]                          
  000140737b5a: mov      r13, r8                                     
  000140737b5d: mov      r14, rcx                                    
  000140737b60: cmp      eax, 0xf                                    
  000140737b63: ja       0x140737c43                                 
  000140737b69: mov      ecx, dword ptr [r12 + rax*4 + 0x738c74]     
  000140737b71: add      rcx, r12                                    
  000140737b74: jmp      rcx                                         
  000140737b76: lea      rcx, [rsp + 0x38]                           
  000140737b7b: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140737c43: mov      eax, dword ptr [rip + 0x3857857]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140737c49: lea      r15, [r14 + 0xc0]                           
  000140737c50: mov      qword ptr [rsp + 0x30], rsi                 
  000140737c55: cmp      eax, 0xf                                    
  000140737c58: ja       0x140737d6e                                 
  000140737c5e: mov      ecx, dword ptr [r12 + rax*4 + 0x738cb4]     
  000140737c66: add      rcx, r12                                    
  000140737c69: jmp      rcx                                         
  000140737c6b: mov      rdx, r15                                    
  000140737c6e: lea      rcx, [rsp + 0x30]                           
  000140737c73: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140737c7d: mov      rdx, r15                                    
  000140737c80: lea      rcx, [rsp + 0x30]                           
  000140737c85: ... [16-way coord transform switch -> 0x1401adf20] ...
  000140737c8f: mov      rdx, r15                                    
  000140737c92: lea      rcx, [rsp + 0x30]                           
  000140737c97: ... [16-way coord transform switch -> 0x1401adfd0] ...
  000140737ca1: mov      rdx, r15                                    
  000140737ca4: lea      rcx, [rsp + 0x30]                           
  000140737ca9: ... [16-way coord transform switch -> 0x1401ae090] ...
  000140737cb3: mov      rdx, r15                                    
  000140737cb6: lea      rcx, [rsp + 0x30]                           
  000140737cbb: ... [16-way coord transform switch -> 0x1401ae140] ...
  000140737cc5: mov      rdx, r15                                    
  000140737cc8: lea      rcx, [rsp + 0x30]                           
  000140737ccd: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  000140737cd7: mov      rdx, r15                                    
  000140737cda: lea      rcx, [rsp + 0x30]                           
  000140737cdf: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  000140737ce9: mov      rdx, r15                                    
  000140737cec: lea      rcx, [rsp + 0x30]                           
  000140737cf1: ... [16-way coord transform switch -> 0x1401ae360] ...
  000140737cf8: mov      rdx, r15                                    
  000140737cfb: lea      rcx, [rsp + 0x30]                           
  000140737d00: ... [16-way coord transform switch -> 0x1401ae420] ...
  000140737d07: mov      rdx, r15                                    
  000140737d0a: lea      rcx, [rsp + 0x30]                           
  000140737d0f: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  000140737d16: mov      rdx, r15                                    
  000140737d19: lea      rcx, [rsp + 0x30]                           
  000140737d1e: ... [16-way coord transform switch -> 0x1401ae590] ...
  000140737d25: mov      rdx, r15                                    
  000140737d28: lea      rcx, [rsp + 0x30]                           
  000140737d2d: ... [16-way coord transform switch -> 0x1401ae630] ...
  000140737d34: mov      rdx, r15                                    
  000140737d37: lea      rcx, [rsp + 0x30]                           
  000140737d3c: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  000140737d43: mov      rdx, r15                                    
  000140737d46: lea      rcx, [rsp + 0x30]                           
  000140737d4b: ... [16-way coord transform switch -> 0x1401ae780] ...
  000140737d52: mov      rdx, r15                                    
  000140737d55: lea      rcx, [rsp + 0x30]                           
  000140737d5a: ... [16-way coord transform switch -> 0x1401ae830] ...
  000140737d61: mov      rdx, r15                                    
  000140737d64: lea      rcx, [rsp + 0x30]                           
  000140737d69: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  000140737d6e: mov      edx, edi                                    
  000140737d70: lea      rcx, [rsp + 0x50]                           
  000140737d75: call     0x14078d210                                 
  000140737d7a: mov      edx, edi                                    
  000140737d7c: lea      rcx, [rbp + 0xc70]                          
  000140737d83: call     0x14078d300                                 
  000140737d88: cmp      bl, 9                                       
  000140737d8b: jae      0x140737f6b                                 
  000140737d91: mov      rax, qword ptr [rbp + 0x2cf0]               
  000140737d98: cmp      dword ptr [rax], esi                        
  000140737d9a: jne      0x140737f6b                                 
  000140737da0: movzx    eax, byte ptr [r14 + 0xb8]                  
  000140737da8: shr      al, 5                                       
  000140737dab: test     al, 1                                       
  000140737dad: jne      0x140737f6b                                 
  000140737db3: lea      rdx, [rsp + 0x38]                           
  000140737db8: lea      rcx, [rsp + 0x50]                           
  000140737dbd: call     0x140790890                                   ; FUN_140790890 (62B)
  000140737dc2: test     al, al                                      
  000140737dc4: je       0x140737f6b                                 
  000140737dca: mov      rax, qword ptr [rsp + 0x30]                 
  000140737dcf: mov      rcx, r14                                    
  000140737dd2: mov      qword ptr [rbp + 0x2cd0], rax               
  000140737dd9: call     0x1406923b0                                 
  000140737dde: mov      r8, rax                                     
  000140737de1: lea      r9, [rbp + 0x2cd0]                          
  000140737de8: lea      rdx, [rsp + 0x30]                           
  000140737ded: lea      rcx, [rbp + 0xc70]                          
  000140737df4: call     0x140792dc0                                 
  000140737df9: test     al, al                                      
  000140737dfb: je       0x140737f6b                                 
  000140737e01: mov      ecx, dword ptr [rbp + 0x2cd4]               
  000140737e07: mov      eax, dword ptr [rsp + 0x30]                 
  000140737e0b: xor      ecx, dword ptr [rsp + 0x34]                 
  000140737e0f: xor      eax, dword ptr [rbp + 0x2cd0]               
  000140737e15: or       ecx, eax                                    
  000140737e17: je       0x140737f6b                                 
  000140737e1d: mov      eax, dword ptr [rip + 0x385767d]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140737e23: cmp      eax, 0xf                                    
  000140737e26: ja       0x140737f5f                                 
  000140737e2c: mov      ecx, dword ptr [r12 + rax*4 + 0x738cf4]     
  000140737e34: add      rcx, r12                                    
  000140737e37: jmp      rcx                                         
  000140737e39: lea      rdx, [rbp + 0x2cd0]                         
  000140737e40: mov      rcx, r15                                    
  000140737e43: ... [16-way coord transform switch -> 0x1401b0dd0] ...
  000140737e4d: lea      rdx, [rbp + 0x2cd0]                         
  000140737e54: mov      rcx, r15                                    
  000140737e57: ... [16-way coord transform switch -> 0x1401b0e40] ...
  000140737e61: lea      rdx, [rbp + 0x2cd0]                         
  000140737e68: mov      rcx, r15                                    
  000140737e6b: ... [16-way coord transform switch -> 0x1401b0eb0] ...
  000140737e75: lea      rdx, [rbp + 0x2cd0]                         
  000140737e7c: mov      rcx, r15                                    
  000140737e7f: ... [16-way coord transform switch -> 0x1401b0f30] ...
  000140737e89: lea      rdx, [rbp + 0x2cd0]                         
  000140737e90: mov      rcx, r15                                    
  000140737e93: ... [16-way coord transform switch -> 0x1401b0fa0] ...
  000140737e9d: lea      rdx, [rbp + 0x2cd0]                         
  000140737ea4: mov      rcx, r15                                    
  000140737ea7: ... [16-way coord transform switch -> 0x1401b1010] ...
  000140737eb1: lea      rdx, [rbp + 0x2cd0]                         
  000140737eb8: mov      rcx, r15                                    
  000140737ebb: ... [16-way coord transform switch -> 0x1401b1090] ...
  000140737ec5: lea      rdx, [rbp + 0x2cd0]                         
  000140737ecc: mov      rcx, r15                                    
  000140737ecf: ... [16-way coord transform switch -> 0x1401b1100] ...
  000140737ed9: lea      rdx, [rbp + 0x2cd0]                         
  000140737ee0: mov      rcx, r15                                    
  000140737ee3: ... [16-way coord transform switch -> 0x1401b1170] ...
  000140737eea: lea      rdx, [rbp + 0x2cd0]                         
  000140737ef1: mov      rcx, r15                                    
  000140737ef4: ... [16-way coord transform switch -> 0x1401b11e0] ...
  000140737efb: lea      rdx, [rbp + 0x2cd0]                         
  000140737f02: mov      rcx, r15                                    
  000140737f05: ... [16-way coord transform switch -> 0x1401b1250] ...
  000140737f0c: lea      rdx, [rbp + 0x2cd0]                         
  000140737f13: mov      rcx, r15                                    
  000140737f16: ... [16-way coord transform switch -> 0x1401b12b0] ...
  000140737f1d: lea      rdx, [rbp + 0x2cd0]                         
  000140737f24: mov      rcx, r15                                    
  000140737f27: ... [16-way coord transform switch -> 0x1401b1320] ...
  000140737f2e: lea      rdx, [rbp + 0x2cd0]                         
  000140737f35: mov      rcx, r15                                    
  000140737f38: ... [16-way coord transform switch -> 0x1401b1380] ...
  000140737f3f: lea      rdx, [rbp + 0x2cd0]                         
  000140737f46: mov      rcx, r15                                    
  000140737f49: ... [16-way coord transform switch -> 0x1401b13f0] ...
  000140737f50: lea      rdx, [rbp + 0x2cd0]                         
  000140737f57: mov      rcx, r15                                    
  000140737f5a: ... [16-way coord transform switch -> 0x1401b1460] ...
  000140737f5f: mov      rax, qword ptr [rbp + 0x2cd0]               
  000140737f66: mov      qword ptr [rsp + 0x30], rax                 
  000140737f6b: movabs   rax, 0x8000000000000000                     
  000140737f75: lea      rdx, [rsp + 0x48]                           
  000140737f7a: mov      qword ptr [rsp + 0x60], rax                 
  000140737f7f: movzx    eax, byte ptr [r14 + 0x58]                  
  000140737f84: mov      byte ptr [rbp + 0x2ce8], al                 
  000140737f8a: movzx    eax, byte ptr [r14 + 0x32]                  
  000140737f8f: and      eax, 1                                      
  000140737f92: lea      rax, [rax + 1]                              
  000140737f96: lea      rcx, [r14 + rax*8]                          
  000140737f9a: call     0x142380b90                                   ; FUN_142380b90 (59B)
  000140737f9f: xor      r9d, r9d                                    
  000140737fa2: lea      r8, [rbp + 0x2ce8]                          
  000140737fa9: lea      rdx, [rsp + 0x48]                           
  000140737fae: lea      rcx, [rsp + 0x60]                           
  000140737fb3: call     0x142380c70                                   ; FUN_142380c70 (135B)
  000140737fb8: mov      rax, qword ptr [rsp + 0x60]                 
  000140737fbd: lea      r9, [rbp + 0x2cd0]                          
  000140737fc4: mov      r8d, dword ptr [r14 + 0xd4]                 
  000140737fcb: mov      rdx, rax                                    
  000140737fce: shl      rax, 5                                      
  000140737fd2: shr      rdx, 0x3b                                   
  000140737fd6: mov      rcx, qword ptr [rax + 0x18]                 
  000140737fda: mov      rax, qword ptr [rcx + rdx*8]                
  000140737fde: mov      ecx, 0x200                                  
  000140737fe3: mov      edx, dword ptr [r14 + 0xd0]                 
  000140737fea: mov      eax, dword ptr [rax + 0x258]                
  000140737ff0: cmp      eax, ecx                                    
  000140737ff2: cmovl    eax, ecx                                    
  000140737ff5: mov      ecx, edx                                    
  000140737ff7: mov      dword ptr [rbp + 0x2cd0], eax               
  000140737ffd: shr      ecx, 0xc                                    
  000140738000: add      ecx, edx                                    
  000140738002: and      ecx, 0xfff                                  
  000140738008: xor      r8d, dword ptr [r12 + rcx*4 + 0x3eab1f0]    
  000140738010: mov      eax, r8d                                    
  000140738013: mov      ecx, r8d                                    
  000140738016: shr      eax, 0xc                                    
  000140738019: sub      ecx, eax                                    
  00014073801b: not      ecx                                         
  00014073801d: mov      eax, ecx                                    
  00014073801f: and      eax, 0xfff                                  
  000140738024: mov      ecx, dword ptr [r12 + rax*4 + 0x3eab1f0]    
  00014073802c: mov      eax, r8d                                    
  00014073802f: add      ecx, edx                                    
  000140738031: lea      rdx, [rsp + 0x38]                           
  000140738036: xor      eax, ecx                                    
  000140738038: and      eax, 0x55555555                             
  00014073803d: xor      eax, ecx                                    
  00014073803f: mov      dword ptr [rsp + 0x40], eax                 
  000140738043: mov      eax, r8d                                    
  000140738046: xor      eax, ecx                                    
  000140738048: lea      rcx, [rsp + 0x50]                           
  00014073804d: and      eax, 0x55555555                             
  000140738052: xor      eax, r8d                                    
  000140738055: lea      r8, [rsp + 0x40]                            
  00014073805a: mov      dword ptr [rsp + 0x44], eax                 
  00014073805e: call     0x14079cca0                                   ; FUN_14079cca0 (32B)
  000140738063: test     al, al                                      
  000140738065: je       0x140738116                                 
  00014073806b: mov      eax, dword ptr [r14 + 0xd0]                 
  000140738072: mov      edx, dword ptr [rsp + 0x34]                 
  000140738076: mov      r8d, edx                                    
  000140738079: mov      dword ptr [r14 + 0xc8], eax                 
  000140738080: mov      eax, dword ptr [r14 + 0xd4]                 
  000140738087: mov      dword ptr [r14 + 0xcc], eax                 
  00014073808e: mov      eax, dword ptr [rsp + 0x30]                 
  000140738092: xor      r8d, eax                                    
  000140738095: and      r8d, 0x55555555                             
  00014073809c: xor      r8d, edx                                    
  00014073809f: xor      edx, eax                                    
  0001407380a1: and      edx, 0x55555555                             
  0001407380a7: mov      ecx, r8d                                    
  0001407380aa: xor      edx, eax                                    
  0001407380ac: mov      eax, r8d                                    
  0001407380af: shr      eax, 0xc                                    
  0001407380b2: sub      ecx, eax                                    
  0001407380b4: not      ecx                                         
  0001407380b6: mov      eax, ecx                                    
  0001407380b8: and      eax, 0xfff                                  
  0001407380bd: sub      edx, dword ptr [r12 + rax*4 + 0x3eab1f0]    
  0001407380c5: mov      eax, edx                                    
  0001407380c7: shr      eax, 0xc                                    
  0001407380ca: add      eax, edx                                    
  0001407380cc: and      eax, 0xfff                                  
  0001407380d1: mov      ecx, dword ptr [r12 + rax*4 + 0x3eab1f0]    
  0001407380d9: xor      ecx, r8d                                    
  0001407380dc: mov      dword ptr [r14 + 0xd0], edx                 
  0001407380e3: mov      dword ptr [r14 + 0xd4], ecx                 
  0001407380ea: cmp      byte ptr [r14 + 0x93], 9                    
  0001407380f2: je       0x140738c56                                 
  0001407380f8: mov      eax, dword ptr [r14 + 0x80]                 
  0001407380ff: or       eax, dword ptr [r14 + 0x7c]                 
  000140738103: je       0x140738c56                                 
  000140738109: mov      byte ptr [r14 + 0x93], 9                    
  000140738111: jmp      0x140738c56                                 
  000140738116: mov      edx, dword ptr [r14 + 0xd0]                 
  00014073811d: mov      ecx, edx                                    
  00014073811f: mov      r8d, dword ptr [r14 + 0xd4]                 
  000140738126: shr      ecx, 0xc                                    
  000140738129: add      ecx, edx                                    
  00014073812b: and      ecx, 0xfff                                  
  000140738131: xor      r8d, dword ptr [r12 + rcx*4 + 0x3eab1f0]    
  000140738139: mov      eax, r8d                                    
  00014073813c: mov      ecx, r8d                                    
  00014073813f: shr      eax, 0xc                                    
  000140738142: sub      ecx, eax                                    
  000140738144: not      ecx                                         
  000140738146: mov      eax, ecx                                    
  000140738148: and      eax, 0xfff                                  
  00014073814d: mov      ecx, dword ptr [r12 + rax*4 + 0x3eab1f0]    
  000140738155: mov      eax, r8d                                    
  000140738158: add      ecx, edx                                    
  00014073815a: xor      eax, ecx                                    
  00014073815c: and      eax, 0x55555555                             
  000140738161: xor      eax, dword ptr [rsp + 0x34]                 
  000140738165: xor      eax, r8d                                    
  000140738168: xor      r8d, ecx                                    
  00014073816b: and      r8d, 0x55555555                             
  000140738172: xor      r8d, dword ptr [rsp + 0x30]                 
  000140738177: xor      r8d, ecx                                    
  00014073817a: or       eax, r8d                                    
  00014073817d: je       0x140738277                                 
  000140738183: mov      edx, dword ptr [r14 + 0xc8]                 
  00014073818a: mov      ecx, edx                                    
  00014073818c: mov      r8d, dword ptr [r14 + 0xcc]                 
  000140738193: movsxd   r10, dword ptr [r14 + 0x80]                 
  00014073819a: movsxd   rdi, dword ptr [r14 + 0x7c]                 
  00014073819e: shr      ecx, 0xc                                    
  0001407381a1: add      ecx, edx                                    
  0001407381a3: and      ecx, 0xfff                                  
  0001407381a9: xor      r8d, dword ptr [r12 + rcx*4 + 0x3eab1f0]    
  0001407381b1: mov      eax, r8d                                    
  0001407381b4: mov      ecx, r8d                                    
  0001407381b7: shr      eax, 0xc                                    
  0001407381ba: mov      ebx, r8d                                    
  0001407381bd: sub      ecx, eax                                    
  0001407381bf: mov      r11d, r8d                                   
  0001407381c2: not      ecx                                         
  0001407381c4: mov      eax, ecx                                    
  0001407381c6: and      eax, 0xfff                                  
  0001407381cb: mov      ecx, dword ptr [r12 + rax*4 + 0x3eab1f0]    
  0001407381d3: mov      eax, dword ptr [rsp + 0x3c]                 
  0001407381d7: add      ecx, edx                                    
  0001407381d9: xor      ebx, ecx                                    
  0001407381db: xor      r11d, ecx                                   
  0001407381de: and      ebx, 0x55555555                             
  0001407381e4: and      r11d, 0x55555555                            
  0001407381eb: xor      ebx, r8d                                    
  0001407381ee: xor      r11d, ecx                                   
  0001407381f1: mov      ecx, ebx                                    
  0001407381f3: mov      edx, r11d                                   
  0001407381f6: sub      ecx, eax                                    
  0001407381f8: movsxd   r9, ecx                                     
  0001407381fb: mov      ecx, dword ptr [rsp + 0x38]                 
  0001407381ff: sub      edx, ecx                                    
  000140738201: imul     r9, r10                                     
  000140738205: movsxd   r8, edx                                     
  000140738208: imul     r8, rdi                                     
  00014073820c: sar      r9, 0xc                                     
  000140738210: sar      r8, 0xc                                     
  000140738214: add      r9d, r8d                                    
  000140738217: test     r9d, r9d                                    
  00014073821a: jle      0x140738277                                 
  00014073821c: mov      r8, r10                                     
  00014073821f: mov      edx, r11d                                   
  000140738222: sub      edx, ecx                                    
  000140738224: mov      r10, rdi                                    
  000140738227: imul     r10, r10                                    
  00014073822b: imul     r8, r8                                      
  00014073822f: mov      ecx, ebx                                    
  000140738231: movsxd   r9, edx                                     
  000140738234: sub      ecx, eax                                    
  000140738236: imul     r9, r9                                      
  00014073823a: movsxd   rax, ecx                                    
  00014073823d: add      r10, r8                                     
  000140738240: imul     rax, rax                                    
  000140738244: add      rax, r9                                     
  000140738247: cmp      rax, r10                                    
  00014073824a: jbe      0x140738277                                 
  00014073824c: lea      r8, [rbp + 0x2cd0]                          
  000140738253: mov      dword ptr [rbp + 0x2cd0], r11d              
  00014073825a: lea      rdx, [rsp + 0x38]                           
  00014073825f: mov      dword ptr [rbp + 0x2cd4], ebx               
  000140738265: lea      rcx, [rsp + 0x50]                           
  00014073826a: call     0x14078ece0                                   ; FUN_14078ece0 (99B)
  00014073826f: test     al, al                                      
  000140738271: jne      0x140738109                                 
  000140738277: mov      edi, dword ptr [r14 + 0xf8]                 
  00014073827e: lea      rbx, [rip + 0x3a6f20b]                        ; 0x1441a7490 DAT_1441a7490 (.bss)
  000140738285: cmp      edi, 0x1000                                 
  00014073828b: jl       0x140738392                                 
  000140738291: cmp      edi, 0x16b000                               
  000140738297: jge      0x140738394                                 
  00014073829d: test     byte ptr [r14 + 0x38], 1                    
  0001407382a2: jne      0x140738392                                 
  0001407382a8: test     r13, r13                                    
  0001407382ab: jne      0x140738394                                 
  0001407382b1: movzx    eax, byte ptr [r14 + 0xb8]                  
  0001407382b9: shr      al, 5                                       
  0001407382bc: test     al, 1                                       
  0001407382be: je       0x140738394                                 
  0001407382c4: lea      rdx, [rbp + 0x2cd0]                         
  0001407382cb: lea      rcx, [r14 + 0x98]                           
  0001407382d2: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  0001407382d7: mov      r9d, dword ptr [rip + 0x3a8f1da]              ; 0x1441c74b8 DAT_1441c74b8 (.bss)
  0001407382de: sub      r9d, dword ptr [rip + 0x3a8f1cb]              ; 0x1441c74b0 DAT_1441c74b0 (.bss)
  0001407382e5: mov      r8d, dword ptr [rip + 0x3a8f1d0]              ; 0x1441c74bc DAT_1441c74bc (.bss)
  0001407382ec: dec      r9d                                         
  0001407382ef: mov      ecx, dword ptr [rax]                        
  0001407382f1: mov      r11d, r9d                                   
  0001407382f4: mov      edx, dword ptr [rax + 4]                    
  0001407382f7: mov      eax, dword ptr [rsp + 0x38]                 
  0001407382fb: sar      ecx, 0xc                                    
  0001407382fe: sar      edx, 0xc                                    
  000140738301: cmp      ecx, r9d                                    
  000140738304: cmovle   r11d, ecx                                   
  000140738308: sub      r8d, dword ptr [rip + 0x3a8f1a5]              ; 0x1441c74b4 DAT_1441c74b4 (.bss)
  00014073830f: mov      ecx, dword ptr [rsp + 0x3c]                 
  000140738313: dec      r8d                                         
  000140738316: cmp      edx, r8d                                    
  000140738319: mov      r10d, r8d                                   
  00014073831c: cmovle   r10d, edx                                   
  000140738320: sar      eax, 0xc                                    
  000140738323: sar      ecx, 0xc                                    
  000140738326: cmp      eax, r9d                                    
  000140738329: cmovle   r9d, eax                                    
  00014073832d: cmp      ecx, r8d                                    
  000140738330: mov      eax, esi                                    
  000140738332: cmovle   r8d, ecx                                    
  000140738336: test     r8d, r8d                                    
  000140738339: cmovns   eax, r8d                                    
  00014073833d: movsxd   rcx, eax                                    
  000140738340: mov      eax, esi                                    
  000140738342: shl      rcx, 8                                      
  000140738346: test     r9d, r9d                                    
  000140738349: cmovns   eax, r9d                                    
  00014073834d: cdqe                                                 
  00014073834f: add      rcx, rax                                    
  000140738352: mov      eax, esi                                    
  000140738354: movzx    edx, byte ptr [rcx + rbx + 0x20030]         
  00014073835c: add      edx, 3                                      
  00014073835f: shl      edx, 0xa                                    
  000140738362: test     r10d, r10d                                  
  000140738365: cmovns   eax, r10d                                   
  000140738369: movsxd   rcx, eax                                    
  00014073836c: mov      eax, esi                                    
  00014073836e: shl      rcx, 8                                      
  000140738372: test     r11d, r11d                                  
  000140738375: cmovns   eax, r11d                                   
  000140738379: cdqe                                                 
  00014073837b: add      rcx, rax                                    
  00014073837e: movzx    eax, byte ptr [rcx + rbx + 0x20030]         
  000140738386: shl      eax, 0xa                                    
  000140738389: cmp      edx, eax                                    
  00014073838b: jae      0x140738402                                 
  00014073838d: or       byte ptr [r14 + 0x38], 1                    
  000140738392: mov      edi, esi                                    
  000140738394: cmp      byte ptr [r14 + 0x93], 0xb                  
  00014073839c: jne      0x1407383ae                                 
  00014073839e: mov      rcx, r14                                    
  0001407383a1: call     0x14057b7d0                                   ; FUN_14057b7d0 (24B)
  0001407383a6: test     al, 7                                       
  0001407383a8: jne      0x140738c56                                 
  0001407383ae: lea      rcx, [r14 + 0x98]                           
  0001407383b5: call     0x14054c460                                   ; FUN_14054c460 (140B)
  0001407383ba: mov      rbx, rax                                    
  0001407383bd: test     rax, rax                                    
  0001407383c0: je       0x1407384da                                 
  0001407383c6: movzx    edx, word ptr [r14 + 0xb8]                  
  0001407383ce: movzx    ecx, dl                                     
  0001407383d1: shr      cl, 5                                       
  0001407383d4: test     cl, 1                                       
  0001407383d7: je       0x1407383fa                                 
  0001407383d9: shr      dl, 6                                       
  0001407383dc: test     dl, 1                                       
  0001407383df: je       0x1407383fa                                 
  0001407383e1: lea      rcx, [r14 + 0x98]                           
  0001407383e8: call     0x14054de10                                   ; FUN_14054de10 (103B)
  0001407383ed: test     rax, rax                                    
  0001407383f0: je       0x1407383fa                                 
  0001407383f2: test     edi, edi                                    
  0001407383f4: jle      0x1407384ef                                 
  0001407383fa: add      edi, dword ptr [rbx + 0x48]                 
  0001407383fd: jmp      0x1407384ef                                 
  000140738402: cmp      byte ptr [r14 + 0x3a], sil                  
  000140738406: jge      0x140738419                                 
  000140738408: lea      rdx, [rbp + 0x2ce8]                         
  00014073840f: mov      rcx, r14                                    
  000140738412: call     0x14057c630                                   ; FUN_14057c630 (239B)
  000140738417: mov      esi, dword ptr [rax]                        
  000140738419: lea      rcx, [r14 + 0x98]                           
  000140738420: call     0x14054c460                                   ; FUN_14054c460 (140B)
  000140738425: mov      qword ptr [rbp + 0x2cd0], rax               
  00014073842c: lea      rcx, [r14 + 0x98]                           
  000140738433: test     rax, rax                                    
  000140738436: je       0x140738479                                 
  000140738438: lea      rdx, [rsp + 0x48]                           
  00014073843d: lea      ebx, [rdi + rsi]                            
  000140738440: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  000140738445: mov      rcx, qword ptr [rbp + 0x2cd0]               
  00014073844c: lea      r8, [rsp + 0x38]                            
  000140738451: add      rcx, 0x409c                                 
  000140738458: mov      r9d, ebx                                    
  00014073845b: mov      rdx, rax                                    
  00014073845e: call     0x14056abf0                                   ; FUN_14056abf0 (393B)
  000140738463: test     al, al                                      
  000140738465: je       0x140738394                                 
  00014073846b: xor      eax, eax                                    
  00014073846d: or       byte ptr [r14 + 0x38], 1                    
  000140738472: mov      edi, eax                                    
  000140738474: jmp      0x140738394                                 
  000140738479: lea      rdx, [rbp + 0x2ce8]                         
  000140738480: call     0x14054d170                                   ; FUN_14054d170 (121B)
  000140738485: lea      rdx, [rbp + 0x2cd0]                         
  00014073848c: lea      rcx, [r14 + 0x98]                           
  000140738493: mov      ebx, dword ptr [rax]                        
  000140738495: add      ebx, edi                                    
  000140738497: add      ebx, esi                                    
  000140738499: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  00014073849e: mov      ecx, dword ptr [rax + 4]                    
  0001407384a1: sub      ecx, dword ptr [rsp + 0x3c]                 
  0001407384a5: mov      eax, dword ptr [rax]                        
  0001407384a7: sub      eax, dword ptr [rsp + 0x38]                 
  0001407384ab: movsxd   rdx, ecx                                    
  0001407384ae: movsxd   rcx, eax                                    
  0001407384b1: imul     rcx, rcx                                    
  0001407384b5: imul     rdx, rdx                                    
  0001407384b9: movsxd   rax, ebx                                    
  0001407384bc: imul     rax, rax                                    
  0001407384c0: add      rcx, rdx                                    
  0001407384c3: cmp      rcx, rax                                    
  0001407384c6: ja       0x140738394                                 
  0001407384cc: xor      eax, eax                                    
  0001407384ce: or       byte ptr [r14 + 0x38], 1                    
  0001407384d3: mov      edi, eax                                    
  0001407384d5: jmp      0x140738394                                 
  0001407384da: lea      rdx, [rbp + 0x2ce8]                         
  0001407384e1: lea      rcx, [r14 + 0x98]                           
  0001407384e8: call     0x14054d170                                   ; FUN_14054d170 (121B)
  0001407384ed: add      edi, dword ptr [rax]                        
  0001407384ef: sub      edi, 0x100                                  
  0001407384f5: mov      ebx, 0                                      
  0001407384fa: cmovs    edi, ebx                                    
  0001407384fd: test     r13, r13                                    
  000140738500: je       0x140738522                                 
  000140738502: mov      rax, qword ptr [r13 + 0x170]                
  000140738509: shl      rax, 5                                      
  00014073850d: test     rax, rax                                    
  000140738510: je       0x140738522                                 
  000140738512: cmp      dword ptr [rax + 0x94], 1                   
  000140738519: lea      r12, [rip + 0x60f00]                          ; 0x140799420 FUN_140799420 (size=32)
  000140738520: je       0x140738529                                 
  000140738522: lea      r12, [rip + 0x64777]                          ; 0x14079cca0 FUN_14079cca0 (size=32)
  000140738529: movabs   rax, 0x8000000000000000                     
  000140738533: lea      rdx, [rsp + 0x48]                           
  000140738538: mov      qword ptr [rsp + 0x40], rax                 
  00014073853d: movzx    eax, byte ptr [r14 + 0x58]                  
  000140738542: mov      byte ptr [rbp + 0x2ce8], al                 
  000140738548: movzx    eax, byte ptr [r14 + 0x32]                  
  00014073854d: and      eax, 1                                      
  000140738550: lea      rax, [rax + 1]                              
  000140738554: lea      rcx, [r14 + rax*8]                          
  000140738558: call     0x142380b90                                   ; FUN_142380b90 (59B)
  00014073855d: xor      r9d, r9d                                    
  000140738560: lea      r8, [rbp + 0x2ce8]                          
  000140738567: lea      rdx, [rsp + 0x48]                           
  00014073856c: lea      rcx, [rsp + 0x40]                           
  000140738571: call     0x142380c70                                   ; FUN_142380c70 (135B)
  000140738576: mov      rax, qword ptr [rsp + 0x40]                 
  00014073857b: lea      r9, [rbp + 0x2cd0]                          
  000140738582: mov      rdx, rax                                    
  000140738585: lea      r8, [rsp + 0x30]                            
  00014073858a: shl      rax, 5                                      
  00014073858e: shr      rdx, 0x3b                                   
  000140738592: mov      rcx, qword ptr [rax + 0x18]                 
  000140738596: mov      rax, qword ptr [rcx + rdx*8]                
  00014073859a: mov      ecx, 0x200                                  
  00014073859f: lea      rdx, [rsp + 0x38]                           
  0001407385a4: mov      eax, dword ptr [rax + 0x258]                
  0001407385aa: cmp      eax, ecx                                    
  0001407385ac: cmovl    eax, ecx                                    
  0001407385af: lea      rcx, [rsp + 0x50]                           
  0001407385b4: mov      dword ptr [rbp + 0x2cd0], eax               
  0001407385ba: call     r12                                         
  0001407385bd: test     al, al                                      
  0001407385bf: je       0x140738651                                 
  0001407385c5: mov      eax, dword ptr [rsp + 0x30]                 
  0001407385c9: lea      rdi, [rip - 0x7385d0]                         ; 0x140000000 
  0001407385d0: mov      r8d, dword ptr [rsp + 0x34]                 
  0001407385d5: mov      edx, r8d                                    
  0001407385d8: xor      edx, eax                                    
  0001407385da: and      edx, 0x55555555                             
  0001407385e0: xor      edx, r8d                                    
  0001407385e3: xor      r8d, eax                                    
  0001407385e6: and      r8d, 0x55555555                             
  0001407385ed: mov      ecx, edx                                    
  0001407385ef: xor      r8d, eax                                    
  0001407385f2: mov      eax, edx                                    
  0001407385f4: shr      eax, 0xc                                    
  0001407385f7: sub      ecx, eax                                    
  0001407385f9: not      ecx                                         
  0001407385fb: mov      eax, ecx                                    
  0001407385fd: and      eax, 0xfff                                  
  000140738602: sub      r8d, dword ptr [rdi + rax*4 + 0x3eab1f0]    
  00014073860a: mov      eax, r8d                                    
  00014073860d: shr      eax, 0xc                                    
  000140738610: add      eax, r8d                                    
  000140738613: and      eax, 0xfff                                  
  000140738618: mov      ecx, dword ptr [rdi + rax*4 + 0x3eab1f0]    
  00014073861f: mov      dword ptr [r14 + 0xc8], r8d                 
  000140738626: xor      ecx, edx                                    
  000140738628: mov      dword ptr [r14 + 0xcc], ecx                 
  00014073862f: mov      dword ptr [r14 + 0xd0], r8d                 
  000140738636: mov      eax, dword ptr [r14 + 0xcc]                 
  00014073863d: mov      dword ptr [r14 + 0xd4], eax                 
  000140738644: mov      byte ptr [r14 + 0x93], 9                    
  00014073864c: jmp      0x140738c56                                 
  000140738651: test     byte ptr [r14 + 0x39], 8                    
  000140738656: jne      0x140738662                                 
  000140738658: test     byte ptr [r14 + 0x122], 1                   
  000140738660: je       0x1407386ad                                 
  000140738662: movzx    eax, byte ptr [r14 + 0x33]                  
  000140738667: shr      al, 3                                       
  00014073866a: not      al                                          
  00014073866c: test     al, 1                                       
  00014073866e: je       0x1407386ad                                 
  000140738670: mov      rcx, r14                                    
  000140738673: call     0x1406923b0                                 
  000140738678: lea      r8, [rbp + 0x2ce8]                          
  00014073867f: lea      rdx, [rsp + 0x38]                           
  000140738684: movsxd   rcx, dword ptr [rax]                        
  000140738687: lea      rax, [rcx + rcx*2]                          
  00014073868b: shl      rax, 0xb                                    
  00014073868f: lea      rcx, [rbp + 0xc70]                          
  000140738696: sar      rax, 0xc                                    
  00014073869a: mov      dword ptr [rbp + 0x2ce8], eax               
  0001407386a0: call     0x1407947d0                                   ; FUN_1407947d0 (158B)
  0001407386a5: test     al, al                                      
  0001407386a7: je       0x1407385c5                                 
  0001407386ad: lea      rcx, [rbp + 0x50]                           
  0001407386b1: call     0x14078d1a0                                   ; FUN_14078d1a0 (39B)
  0001407386b6: test     r13, r13                                    
  0001407386b9: je       0x1407386c7                                 
  0001407386bb: mov      rdx, r13                                    
  0001407386be: lea      rcx, [rbp + 0x50]                           
  0001407386c2: call     0x14073c720                                   ; FUN_14073c720 (29B)
  0001407386c7: test     edi, edi                                    
  0001407386c9: jne      0x1407386ee                                 
  0001407386cb: lea      rdx, [rsp + 0x30]                           
  0001407386d0: lea      rcx, [rsp + 0x50]                           
  0001407386d5: call     0x140790890                                   ; FUN_140790890 (62B)
  0001407386da: test     al, al                                      
  0001407386dc: jne      0x1407386ee                                 
  0001407386de: mov      rcx, r14                                    
  0001407386e1: call     0x1406923b0                                 
  0001407386e6: mov      edi, dword ptr [rax]                        
  0001407386e8: add      edi, 0x800                                  
  0001407386ee: mov      edx, dword ptr [rbp + 0x2cd8]               
  0001407386f4: lea      rcx, [rsp + 0x68]                           
  0001407386f9: call     0x14078d390                                 
  0001407386fe: mov      rax, qword ptr [rsp + 0x38]                 
  000140738703: lea      rcx, [rbp + 0x2ce8]                         
  00014073870a: mov      qword ptr [rbp - 0x30], rax                 
  00014073870e: mov      rdx, r14                                    
  000140738711: mov      rax, qword ptr [rsp + 0x30]                 
  000140738716: mov      qword ptr [rbp - 0x28], rax                 
  00014073871a: mov      qword ptr [rbp - 0x10], rbx                 
  00014073871e: call     0x140731dc0                                   ; FUN_140731dc0 (135B)
  000140738723: test     byte ptr [r14 + 0x32], 4                    
  000140738728: lea      rdx, [rbp - 0x30]                           
  00014073872c: mov      ebx, 0x10                                   
  000140738731: mov      ecx, dword ptr [rax]                        
  000140738733: mov      eax, ebx                                    
  000140738735: mov      dword ptr [rbp - 0x20], ecx                 
  000140738738: mov      ecx, 8                                      
  00014073873d: cmove    eax, ecx                                    
  000140738740: lea      rcx, [rsp + 0x68]                           
  000140738745: mov      rax, qword ptr [rax + r14]                  
  000140738749: shl      rax, 5                                      
  00014073874d: mov      eax, dword ptr [rax + 0x530]                
  000140738753: mov      dword ptr [rbp - 0x14], eax                 
  000140738756: xor      eax, eax                                    
  000140738758: mov      dword ptr [rbp - 0x18], eax                 
  00014073875b: mov      dword ptr [rbp - 0x1c], edi                 
  00014073875e: call     0x140798ea0                                   ; FUN_140798ea0 (36B)
  000140738763: movzx    ecx, byte ptr [r14 + 0x38]                  
  000140738768: movzx    edi, al                                     
  00014073876b: not      cl                                          
  00014073876d: test     cl, 1                                       
  000140738770: je       0x140738874                                 
  000140738776: test     r13, r13                                    
  000140738779: jne      0x140738874                                 
  00014073877f: movzx    ecx, byte ptr [r14 + 0xb8]                  
  000140738787: shr      cl, 5                                       
  00014073878a: test     cl, 1                                       
  00014073878d: je       0x140738874                                 
  000140738793: lea      rcx, [rbp + 0x10]                           
  000140738797: call     0x14078d1d0                                 
  00014073879c: lea      rdx, [rbp + 0x10]                           
  0001407387a0: lea      rcx, [rsp + 0x68]                           
  0001407387a5: call     0x1407945b0                                 
  0001407387aa: mov      r8d, dword ptr [rsp + 0x34]                 
  0001407387af: mov      edx, r8d                                    
  0001407387b2: mov      eax, dword ptr [rsp + 0x30]                 
  0001407387b6: mov      ecx, eax                                    
  0001407387b8: xor      edx, dword ptr [rbp + 0x38]                 
  0001407387bb: xor      ecx, dword ptr [rbp + 0x34]                 
  0001407387be: or       edx, ecx                                    
  0001407387c0: je       0x14073887d                                 
  0001407387c6: test     byte ptr [r14 + 0x32], bl                   
  0001407387ca: mov      eax, 8                                      
  0001407387cf: cmove    ebx, eax                                    
  0001407387d2: mov      rax, qword ptr [rbx + r14]                  
  0001407387d6: mov      rdx, rax                                    
  0001407387d9: shl      rax, 5                                      
  0001407387dd: shr      rdx, 0x3b                                   
  0001407387e1: mov      rax, qword ptr [rax + 0x18]                 
  0001407387e5: mov      rdx, qword ptr [rax + rdx*8]                
  0001407387e9: mov      ebx, dword ptr [rdx + 0x1f4]                
  0001407387ef: call     0x140567030                                 
  0001407387f4: mov      r8d, eax                                    
  0001407387f7: lea      rdx, [rbp + 0x2ce8]                         
  0001407387fe: xor      r9d, r9d                                    
  000140738801: mov      rcx, r14                                    
  000140738804: call     0x140588b10                                   ; FUN_140588b10 (53B)
  000140738809: lea      r8, [rsp + 0x30]                            
  00014073880e: mov      dword ptr [rsp + 0x20], ebx                 
  000140738812: lea      rdx, [rbp + 0x34]                           
  000140738816: lea      rcx, [rip + 0x3a6ec73]                        ; 0x1441a7490 DAT_1441a7490 (.bss)
  00014073881d: mov      r9d, dword ptr [rax]                        
  000140738820: call     0x1405999d0                                   ; FUN_1405999d0 (275B)
  000140738825: test     al, al                                      
  000140738827: jne      0x140738874                                 
  000140738829: or       byte ptr [r14 + 0x38], 1                    
  00014073882e: lea      r8, [rbp + 0x2ce8]                          
  000140738835: xor      ebx, ebx                                    
  000140738837: mov      dword ptr [rbp + 0x2cd0], 0x100             
  000140738841: lea      rdx, [rbp + 0x2cd0]                         
  000140738848: mov      dword ptr [rbp + 0x2ce8], ebx               
  00014073884e: lea      rcx, [r14 + 0x98]                           
  000140738855: call     0x140737a70                                   ; FUN_140737a70 (148B)
  00014073885a: mov      eax, dword ptr [rbp + 0x2ce8]               
  000140738860: lea      rdx, [rbp - 0x30]                           
  000140738864: lea      rcx, [rsp + 0x68]                           
  000140738869: mov      dword ptr [rbp - 0x1c], eax                 
  00014073886c: call     0x140798ea0                                   ; FUN_140798ea0 (36B)
  000140738871: movzx    edi, al                                     
  000140738874: mov      eax, dword ptr [rsp + 0x30]                 
  000140738878: mov      r8d, dword ptr [rsp + 0x34]                 
  00014073887d: test     dil, dil                                    
  000140738880: jne      0x140738909                                 
  000140738886: mov      edx, r8d                                    
  000140738889: lea      rdi, [rip - 0x738890]                         ; 0x140000000 
  000140738890: xor      edx, eax                                    
  000140738892: and      edx, 0x55555555                             
  000140738898: xor      edx, r8d                                    
  00014073889b: xor      r8d, eax                                    
  00014073889e: and      r8d, 0x55555555                             
  0001407388a5: mov      ecx, edx                                    
  0001407388a7: xor      r8d, eax                                    
  0001407388aa: mov      eax, edx                                    
  0001407388ac: shr      eax, 0xc                                    
  0001407388af: sub      ecx, eax                                    
  0001407388b1: not      ecx                                         
  0001407388b3: mov      eax, ecx                                    
  0001407388b5: and      eax, 0xfff                                  
  0001407388ba: sub      r8d, dword ptr [rdi + rax*4 + 0x3eab1f0]    
  0001407388c2: mov      eax, r8d                                    
  0001407388c5: shr      eax, 0xc                                    
  0001407388c8: add      eax, r8d                                    
  0001407388cb: and      eax, 0xfff                                  
  0001407388d0: mov      ecx, dword ptr [rdi + rax*4 + 0x3eab1f0]    
  0001407388d7: mov      dword ptr [r14 + 0xc8], r8d                 
  0001407388de: xor      ecx, edx                                    
  0001407388e0: mov      dword ptr [r14 + 0xcc], ecx                 
  0001407388e7: mov      dword ptr [r14 + 0xd0], r8d                 
  0001407388ee: mov      eax, dword ptr [r14 + 0xcc]                 
  0001407388f5: mov      dword ptr [r14 + 0xd4], eax                 
  0001407388fc: mov      byte ptr [r14 + 0x93], 0xb                  
  000140738904: jmp      0x140738c29                                 
  000140738909: lea      rcx, [rbp - 0x70]                           
  00014073890d: call     0x14078d1d0                                 
  000140738912: lea      rdx, [rbp - 0x70]                           
  000140738916: lea      rcx, [rsp + 0x68]                           
  00014073891b: call     0x1407945b0                                 
  000140738920: lea      rax, [rsp + 0x78]                           
  000140738925: mov      ecx, 2                                      
  00014073892a: nop      word ptr [rax + rax]                        
  000140738930: mov      qword ptr [rax], 0                          
  000140738937: lea      rax, [rax + 8]                              
  00014073893b: sub      rcx, 1                                      
  00014073893f: jne      0x140738930                                 
  000140738941: lea      rdx, [rsp + 0x78]                           
  000140738946: lea      rcx, [rsp + 0x68]                           
  00014073894b: call     0x1407944d0                                 
  000140738950: mov      rax, qword ptr [rsp + 0x7c]                 
  000140738955: lea      rdi, [rip - 0x73895c]                         ; 0x140000000 
  00014073895c: mov      ecx, dword ptr [rsp + 0x78]                 
  000140738960: mov      r8d, ecx                                    
  000140738963: xor      r8d, eax                                    
  000140738966: mov      edx, ecx                                    
  000140738968: xor      edx, eax                                    
  00014073896a: and      r8d, 0x55555555                             
  000140738971: xor      r8d, eax                                    
  000140738974: and      edx, 0x55555555                             
  00014073897a: xor      edx, ecx                                    
  00014073897c: mov      eax, r8d                                    
  00014073897f: shr      eax, 0xc                                    
  000140738982: mov      ecx, r8d                                    
  000140738985: sub      ecx, eax                                    
  000140738987: not      ecx                                         
  000140738989: mov      eax, ecx                                    
  00014073898b: and      eax, 0xfff                                  
  000140738990: sub      edx, dword ptr [rdi + rax*4 + 0x3eab1f0]    
  000140738997: mov      eax, edx                                    
  000140738999: shr      eax, 0xc                                    
  00014073899c: add      eax, edx                                    
  00014073899e: and      eax, 0xfff                                  
  0001407389a3: mov      ecx, dword ptr [rdi + rax*4 + 0x3eab1f0]    
  0001407389aa: mov      eax, dword ptr [rbp - 0x7c]                 
  0001407389ad: xor      ecx, r8d                                    
  0001407389b0: mov      dword ptr [r14 + 0xcc], ecx                 
  0001407389b7: mov      ecx, dword ptr [rbp - 0x80]                 
  0001407389ba: mov      r8d, ecx                                    
  0001407389bd: xor      r8d, eax                                    
  0001407389c0: mov      dword ptr [r14 + 0xc8], edx                 
  0001407389c7: mov      edx, ecx                                    
  0001407389c9: and      r8d, 0x55555555                             
  0001407389d0: xor      edx, eax                                    
  0001407389d2: xor      r8d, eax                                    
  0001407389d5: and      edx, 0x55555555                             
  0001407389db: mov      eax, r8d                                    
  0001407389de: shr      eax, 0xc                                    
  0001407389e1: xor      edx, ecx                                    
  0001407389e3: mov      ecx, r8d                                    
  0001407389e6: sub      ecx, eax                                    
  0001407389e8: not      ecx                                         
  0001407389ea: mov      eax, ecx                                    
  0001407389ec: and      eax, 0xfff                                  
  0001407389f1: sub      edx, dword ptr [rdi + rax*4 + 0x3eab1f0]    
  0001407389f8: mov      eax, edx                                    
  0001407389fa: shr      eax, 0xc                                    
  0001407389fd: add      eax, edx                                    
  0001407389ff: and      eax, 0xfff                                  
  000140738a04: mov      ecx, dword ptr [rdi + rax*4 + 0x3eab1f0]    
  000140738a0b: mov      eax, dword ptr [rsp + 0x30]                 
  000140738a0f: xor      ecx, r8d                                    
  000140738a12: xor      eax, dword ptr [rbp - 0x54]                 
  000140738a15: mov      dword ptr [r14 + 0xd4], ecx                 
  000140738a1c: mov      ecx, dword ptr [rsp + 0x34]                 
  000140738a20: xor      ecx, dword ptr [rbp - 0x50]                 
  000140738a23: or       ecx, eax                                    
  000140738a25: mov      dword ptr [r14 + 0xd0], edx                 
  000140738a2c: mov      byte ptr [r14 + 0x93], 9                    
  000140738a34: je       0x140738c29                                 
  000140738a3a: mov      eax, dword ptr [rip + 0x3856a60]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140738a40: cmp      eax, 0xf                                    
  000140738a43: ja       0x140738b45                                 
  000140738a49: mov      edx, dword ptr [rdi + rax*4 + 0x738d34]     
  000140738a50: add      rdx, rdi                                    
  000140738a53: jmp      rdx                                         
  000140738a55: lea      rdx, [rbp - 0x54]                           
  000140738a59: mov      rcx, r15                                    
  000140738a5c: ... [16-way coord transform switch -> 0x1401b0dd0] ...
  000140738a66: lea      rdx, [rbp - 0x54]                           
  000140738a6a: mov      rcx, r15                                    
  000140738a6d: ... [16-way coord transform switch -> 0x1401b0e40] ...
  000140738a77: lea      rdx, [rbp - 0x54]                           
  000140738a7b: mov      rcx, r15                                    
  000140738a7e: ... [16-way coord transform switch -> 0x1401b0eb0] ...
  000140738a88: lea      rdx, [rbp - 0x54]                           
  000140738a8c: mov      rcx, r15                                    
  000140738a8f: ... [16-way coord transform switch -> 0x1401b0f30] ...
  000140738a99: lea      rdx, [rbp - 0x54]                           
  000140738a9d: mov      rcx, r15                                    
  000140738aa0: ... [16-way coord transform switch -> 0x1401b0fa0] ...
  000140738aaa: lea      rdx, [rbp - 0x54]                           
  000140738aae: mov      rcx, r15                                    
  000140738ab1: ... [16-way coord transform switch -> 0x1401b1010] ...
  000140738abb: lea      rdx, [rbp - 0x54]                           
  000140738abf: mov      rcx, r15                                    
  000140738ac2: ... [16-way coord transform switch -> 0x1401b1090] ...
  000140738ac9: lea      rdx, [rbp - 0x54]                           
  000140738acd: mov      rcx, r15                                    
  000140738ad0: ... [16-way coord transform switch -> 0x1401b1100] ...
  000140738ad7: lea      rdx, [rbp - 0x54]                           
  000140738adb: mov      rcx, r15                                    
  000140738ade: ... [16-way coord transform switch -> 0x1401b1170] ...
  000140738ae5: lea      rdx, [rbp - 0x54]                           
  000140738ae9: mov      rcx, r15                                    
  000140738aec: ... [16-way coord transform switch -> 0x1401b11e0] ...
  000140738af3: lea      rdx, [rbp - 0x54]                           
  000140738af7: mov      rcx, r15                                    
  000140738afa: ... [16-way coord transform switch -> 0x1401b1250] ...
  000140738b01: lea      rdx, [rbp - 0x54]                           
  000140738b05: mov      rcx, r15                                    
  000140738b08: ... [16-way coord transform switch -> 0x1401b12b0] ...
  000140738b0f: lea      rdx, [rbp - 0x54]                           
  000140738b13: mov      rcx, r15                                    
  000140738b16: ... [16-way coord transform switch -> 0x1401b1320] ...
  000140738b1d: lea      rdx, [rbp - 0x54]                           
  000140738b21: mov      rcx, r15                                    
  000140738b24: ... [16-way coord transform switch -> 0x1401b1380] ...
  000140738b2b: lea      rdx, [rbp - 0x54]                           
  000140738b2f: mov      rcx, r15                                    
  000140738b32: ... [16-way coord transform switch -> 0x1401b13f0] ...
  000140738b39: lea      rdx, [rbp - 0x54]                           
  000140738b3d: mov      rcx, r15                                    
  000140738b40: ... [16-way coord transform switch -> 0x1401b1460] ...
  000140738b45: mov      rax, qword ptr [rbp - 0x54]                 
  000140738b49: mov      rcx, r14                                    
  000140738b4c: mov      qword ptr [rsp + 0x30], rax                 
  000140738b51: call     0x1406923b0                                 
  000140738b56: mov      r8, rax                                     
  000140738b59: lea      rdx, [rsp + 0x30]                           
  000140738b5e: lea      rcx, [rbp + 0xc70]                          
  000140738b65: call     0x1407947d0                                   ; FUN_1407947d0 (158B)
  000140738b6a: test     al, al                                      
  000140738b6c: je       0x140738b89                                 
  000140738b6e: mov      ebx, dword ptr [r14 + 0xf8]                 
  000140738b75: mov      rcx, r14                                    
  000140738b78: call     0x1406923b0                                 
  000140738b7d: cmp      ebx, dword ptr [rax]                        
  000140738b7f: cmovl    ebx, dword ptr [rax]                        
  000140738b82: mov      dword ptr [r14 + 0xf8], ebx                 
  000140738b89: mov      rdx, r14                                    
  000140738b8c: lea      rcx, [rbp + 0x2ce8]                         
  000140738b93: call     0x140731dc0                                   ; FUN_140731dc0 (135B)
  000140738b98: mov      r9, rax                                     
  000140738b9b: lea      r8, [rsp + 0x30]                            
  000140738ba0: lea      rdx, [rsp + 0x38]                           
  000140738ba5: lea      rcx, [rsp + 0x50]                           
  000140738baa: call     r12                                         
  000140738bad: test     al, al                                      
  000140738baf: je       0x140738c29                                 
  000140738bb1: mov      eax, dword ptr [rsp + 0x30]                 
  000140738bb5: mov      r8d, dword ptr [rsp + 0x34]                 
  000140738bba: mov      edx, r8d                                    
  000140738bbd: xor      edx, eax                                    
  000140738bbf: and      edx, 0x55555555                             
  000140738bc5: xor      edx, r8d                                    
  000140738bc8: xor      r8d, eax                                    
  000140738bcb: and      r8d, 0x55555555                             
  000140738bd2: mov      ecx, edx                                    
  000140738bd4: xor      r8d, eax                                    
  000140738bd7: mov      eax, edx                                    
  000140738bd9: shr      eax, 0xc                                    
  000140738bdc: sub      ecx, eax                                    
  000140738bde: not      ecx                                         
  000140738be0: mov      eax, ecx                                    
  000140738be2: and      eax, 0xfff                                  
  000140738be7: sub      r8d, dword ptr [rdi + rax*4 + 0x3eab1f0]    
  000140738bef: mov      eax, r8d                                    
  000140738bf2: shr      eax, 0xc                                    
  000140738bf5: add      eax, r8d                                    
  000140738bf8: and      eax, 0xfff                                  
  000140738bfd: mov      ecx, dword ptr [rdi + rax*4 + 0x3eab1f0]    
  000140738c04: mov      dword ptr [r14 + 0xc8], r8d                 
  000140738c0b: xor      ecx, edx                                    
  000140738c0d: mov      dword ptr [r14 + 0xcc], ecx                 
  000140738c14: mov      dword ptr [r14 + 0xd0], r8d                 
  000140738c1b: mov      eax, dword ptr [r14 + 0xcc]                 
  000140738c22: mov      dword ptr [r14 + 0xd4], eax                 
  000140738c29: cmp      byte ptr [rbp + 0xc6a], 0                   
  000140738c30: je       0x140738c56                                 
  000140738c32: mov      rcx, qword ptr [rip + 0x3aa08ff]              ; 0x1441d9538 DAT_1441d9538 (.bss)
  000140738c39: lea      rdx, [rbp - 8]                              
  000140738c3d: mov      r8, qword ptr [rcx + 0x1208e8]              
  000140738c44: call     0x1407943b0                                 
  000140738c49: lea      rdx, [rbp - 8]                              
  000140738c4d: lea      rcx, [rbp + 0x50]                           
  000140738c51: call     0x14079faf0                                   ; FUN_14079faf0 (99B)
  000140738c56: mov      rbx, qword ptr [rsp + 0x2de0]               
  000140738c5e: add      rsp, 0x2d90                                 
  000140738c65: pop      r15                                         
  000140738c67: pop      r14                                         
  000140738c69: pop      r13                                         
  000140738c6b: pop      r12                                         
  000140738c6d: pop      rdi                                         
  000140738c6e: pop      rsi                                         
  000140738c6f: pop      rbp                                         
  000140738c70: ret                                                  
  000140738c71: nop      dword ptr [rax]                             
  000140738c74: jbe      0x140738cf1                                 
  000140738c76: jae      0x140738c78                                 
  000140738c78: test     dword ptr [rbx + 0x73], edi                 
  000140738c7b: add      byte ptr [rbx + rdi*2 + 0x7ba30073], dl     
  000140738c82: jae      0x140738c84                                 
  000140738c84: mov      dl, 0x7b                                    
  000140738c86: jae      0x140738c88                                 
  000140738c88: sar      dword ptr [rbx + 0x73], 0                   
  000140738c8c: int      0x7b                                        
  000140738c8e: jae      0x140738c90                                 
  000140738c90: fnstcw   word ptr [rbx + 0x73]                       
  000140738c93: add      ch, ah                                      
  000140738c95: jnp      0x140738d0a                                 
  000140738c97: add      cl, dh                                      
  000140738c99: jnp      0x140738d0e                                 
  000140738c9b: add      ch, bh                                      
  000140738c9d: jnp      0x140738d12                                 
  000140738c9f: add      byte ptr [rcx], cl                          
  000140738ca1: jl       0x140738d16                                 
  000140738ca3: add      byte ptr [rip + 0x2100737c], dl               ; 0x161740025 
  000140738ca9: jl       0x140738d1e                                 
  000140738cab: add      byte ptr [rip + 0x3900737c], ch               ; 0x17974002d 
  000140738cb1: jl       0x140738d26                                 
  000140738cb3: add      byte ptr [rbx + 0x7c], ch                   
  000140738cb6: jae      0x140738cb8                                 
  000140738cb8: jge      0x140738d36                                 
  000140738cba: jae      0x140738cbc                                 
