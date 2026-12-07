
=== FUN_14073cd80 @ 0x14073cd80 [0x14073cd80..0x14073cdce, total=78B, showing=78B] ===
  00014073cd80: push     rdi                                         
  00014073cd82: sub      rsp, 0x20                                   
  00014073cd86: test     byte ptr [rcx + 0x32], 4                    
  00014073cd8a: mov      rdi, rdx                                    
  00014073cd8d: mov      rdx, rcx                                    
  00014073cd90: mov      r8d, 8                                      
  00014073cd96: mov      ecx, 0x10                                   
  00014073cd9b: mov      eax, ecx                                    
  00014073cd9d: cmove    eax, r8d                                    
  00014073cda1: mov      rax, qword ptr [rax + rdx]                  
  00014073cda5: shl      rax, 5                                      
  00014073cda9: test     byte ptr [rdi + 0x32], 4                    
  00014073cdad: cmove    ecx, r8d                                    
  00014073cdb1: movsx    eax, byte ptr [rax + 0x7cd]                 
  00014073cdb8: mov      rcx, qword ptr [rcx + rdi]                  
  00014073cdbc: shl      rcx, 5                                      
  00014073cdc0: movsx    ecx, byte ptr [rcx + 0x7cd]                 
  00014073cdc7: sub      eax, ecx                                    
  00014073cdc9: jne      0x14073cde9                                 
  00014073cdcb: mov      rcx, rdx                                    

=== FUN_14073afc0 @ 0x14073afc0 [0x14073afc0..0x14073b111, total=337B, showing=337B] ===
  00014073afc0: push     rbp                                         
  00014073afc2: push     rbx                                         
  00014073afc3: push     r12                                         
  00014073afc5: push     r13                                         
  00014073afc7: push     r15                                         
  00014073afc9: lea      rbp, [rsp - 0x37]                           
  00014073afce: sub      rsp, 0xf0                                   
  00014073afd5: mov      eax, dword ptr [rip + 0x38544c5]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073afdb: lea      rbx, [rcx + 0x110]                          
  00014073afe2: xor      r12d, r12d                                  
  00014073afe5: lea      r13, [rip - 0x73afec]                         ; 0x140000000 
  00014073afec: mov      qword ptr [rsp + 0x20], r12                 
  00014073aff1: mov      r15, rcx                                    
  00014073aff4: cmp      eax, 0xf                                    
  00014073aff7: ja       0x14073b10d                                 
  00014073affd: mov      ecx, dword ptr [r13 + rax*4 + 0x73bf64]     
  00014073b005: add      rcx, r13                                    
  00014073b008: jmp      rcx                                         
  00014073b00a: mov      rdx, rbx                                    
  00014073b00d: lea      rcx, [rsp + 0x20]                           
  00014073b012: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073b01c: mov      rdx, rbx                                    
  00014073b01f: lea      rcx, [rsp + 0x20]                           
  00014073b024: ... [16-way coord transform switch -> 0x1401adf20] ...
  00014073b02e: mov      rdx, rbx                                    
  00014073b031: lea      rcx, [rsp + 0x20]                           
  00014073b036: ... [16-way coord transform switch -> 0x1401adfd0] ...
  00014073b040: mov      rdx, rbx                                    
  00014073b043: lea      rcx, [rsp + 0x20]                           
  00014073b048: ... [16-way coord transform switch -> 0x1401ae090] ...
  00014073b052: mov      rdx, rbx                                    
  00014073b055: lea      rcx, [rsp + 0x20]                           
  00014073b05a: ... [16-way coord transform switch -> 0x1401ae140] ...
  00014073b064: mov      rdx, rbx                                    
  00014073b067: lea      rcx, [rsp + 0x20]                           
  00014073b06c: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  00014073b076: mov      rdx, rbx                                    
  00014073b079: lea      rcx, [rsp + 0x20]                           
  00014073b07e: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  00014073b088: mov      rdx, rbx                                    
  00014073b08b: lea      rcx, [rsp + 0x20]                           
  00014073b090: ... [16-way coord transform switch -> 0x1401ae360] ...
  00014073b097: mov      rdx, rbx                                    
  00014073b09a: lea      rcx, [rsp + 0x20]                           
  00014073b09f: ... [16-way coord transform switch -> 0x1401ae420] ...
  00014073b0a6: mov      rdx, rbx                                    
  00014073b0a9: lea      rcx, [rsp + 0x20]                           
  00014073b0ae: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  00014073b0b5: mov      rdx, rbx                                    
  00014073b0b8: lea      rcx, [rsp + 0x20]                           
  00014073b0bd: ... [16-way coord transform switch -> 0x1401ae590] ...
  00014073b0c4: mov      rdx, rbx                                    
  00014073b0c7: lea      rcx, [rsp + 0x20]                           
  00014073b0cc: ... [16-way coord transform switch -> 0x1401ae630] ...
  00014073b0d3: mov      rdx, rbx                                    
  00014073b0d6: lea      rcx, [rsp + 0x20]                           
  00014073b0db: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  00014073b0e2: mov      rdx, rbx                                    
  00014073b0e5: lea      rcx, [rsp + 0x20]                           
  00014073b0ea: ... [16-way coord transform switch -> 0x1401ae780] ...
  00014073b0f1: mov      rdx, rbx                                    
  00014073b0f4: lea      rcx, [rsp + 0x20]                           
  00014073b0f9: ... [16-way coord transform switch -> 0x1401ae830] ...
  00014073b100: mov      rdx, rbx                                    
  00014073b103: lea      rcx, [rsp + 0x20]                           
  00014073b108: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  00014073b10d: lea      rdx, [rbp - 0x79]                           

=== FUN_14073b3f6 @ 0x14073b3f6 [0x14073b3f6..0x14073bf3b, total=2885B, showing=2885B] ===
  00014073b3f6: mov      qword ptr [rsp + 0xe8], rsi                 
  00014073b3fe: nop                                                  
  00014073b400: lea      rcx, [rbp - 0x49]                           
  00014073b404: call     0x140594db0                                 
  00014073b409: mov      rsi, rax                                    
  00014073b40c: test     rax, rax                                    
  00014073b40f: je       0x14073bf22                                 
  00014073b415: test     byte ptr [rax + 0x31], 2                    
  00014073b419: jne      0x14073bf22                                 
  00014073b41f: cmp      qword ptr [rax + 0x168], 0                  
  00014073b427: jne      0x14073bf22                                 
  00014073b42d: cmp      qword ptr [rax + 0x150], 0                  
  00014073b435: jne      0x14073bf22                                 
  00014073b43b: test     byte ptr [rax + 0x33], 1                    
  00014073b43f: jne      0x14073b469                                 
  00014073b441: test     byte ptr [rax + 0x11d], 4                   
  00014073b448: jne      0x14073b469                                 
  00014073b44a: mov      rbx, qword ptr [rax + 0x198]                
  00014073b451: test     rbx, rbx                                    
  00014073b454: je       0x14073b496                                 
  00014073b456: lea      rcx, [rbp + 0x7f]                           
  00014073b45a: call     0x141e64e60                                 
  00014073b45f: mov      ecx, dword ptr [rax]                        
  00014073b461: cmp      dword ptr [rbx + 0x174], ecx                
  00014073b467: jle      0x14073b496                                 
  00014073b469: cmp      byte ptr [rsi + 0x47], 0                    
  00014073b46d: jg       0x14073bf22                                 
  00014073b473: test     byte ptr [r15 + 0x32], 4                    
  00014073b478: mov      eax, 0x10                                   
  00014073b47d: cmove    rax, r14                                    
  00014073b481: mov      rax, qword ptr [rax + r15]                  
  00014073b485: shl      rax, 5                                      
  00014073b489: test     byte ptr [rax + 0xee], 0x40                 
  00014073b490: je       0x14073bf22                                 
  00014073b496: test     byte ptr [rsi + 0x31], 0x40                 
  00014073b49a: jne      0x14073bf22                                 
  00014073b4a0: cmp      byte ptr [rsi + 0x45], 0                    
  00014073b4a4: jg       0x14073bf22                                 
  00014073b4aa: cmp      byte ptr [rsi + 0x34], 0                    
  00014073b4ae: jl       0x14073bf22                                 
  00014073b4b4: test     byte ptr [rsi + 0x3a], 2                    
  00014073b4b8: jne      0x14073bf22                                 
  00014073b4be: test     byte ptr [rsi + 0x32], 4                    
  00014073b4c2: lea      rax, [rsi + 0x10]                           
  00014073b4c6: jne      0x14073b4cc                                 
  00014073b4c8: lea      rax, [rsi + 8]                              
  00014073b4cc: mov      rax, qword ptr [rax]                        
  00014073b4cf: mov      rcx, rax                                    
  00014073b4d2: shl      rax, 5                                      
  00014073b4d6: shr      rcx, 0x3b                                   
  00014073b4da: mov      rax, qword ptr [rax + 0x18]                 
  00014073b4de: mov      rcx, qword ptr [rax + rcx*8]                
  00014073b4e2: test     dword ptr [rcx + 0x48], edi                 
  00014073b4e5: je       0x14073bf22                                 
  00014073b4eb: cmp      dword ptr [r15 + 0x104], 0                  
  00014073b4f3: jg       0x14073b517                                 
  00014073b4f5: cmp      dword ptr [rsi + 0x104], 0                  
  00014073b4fc: jg       0x14073b517                                 
  00014073b4fe: mov      qword ptr [rbp - 0x71], 0                   
  00014073b506: mov      rax, qword ptr [rbp - 0x71]                 
  00014073b50a: mov      qword ptr [r15 + 0x7c], rax                 
  00014073b50e: mov      qword ptr [rsi + 0x7c], rax                 
  00014073b512: jmp      0x14073bf22                                 
  00014073b517: mov      eax, dword ptr [rip + 0x3853f83]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073b51d: lea      r12, [rsi + 0x110]                          
  00014073b524: mov      qword ptr [rsp + 0x28], 0                   
  00014073b52d: cmp      eax, 0xf                                    
  00014073b530: ja       0x14073b646                                 
  00014073b536: mov      ecx, dword ptr [r13 + rax*4 + 0x73bfe4]     
  00014073b53e: add      rcx, r13                                    
  00014073b541: jmp      rcx                                         
  00014073b543: mov      rdx, r12                                    
  00014073b546: lea      rcx, [rsp + 0x28]                           
  00014073b54b: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073b555: mov      rdx, r12                                    
  00014073b558: lea      rcx, [rsp + 0x28]                           
  00014073b55d: ... [16-way coord transform switch -> 0x1401adf20] ...
  00014073b567: mov      rdx, r12                                    
  00014073b56a: lea      rcx, [rsp + 0x28]                           
  00014073b56f: ... [16-way coord transform switch -> 0x1401adfd0] ...
  00014073b579: mov      rdx, r12                                    
  00014073b57c: lea      rcx, [rsp + 0x28]                           
  00014073b581: ... [16-way coord transform switch -> 0x1401ae090] ...
  00014073b58b: mov      rdx, r12                                    
  00014073b58e: lea      rcx, [rsp + 0x28]                           
  00014073b593: ... [16-way coord transform switch -> 0x1401ae140] ...
  00014073b59d: mov      rdx, r12                                    
  00014073b5a0: lea      rcx, [rsp + 0x28]                           
  00014073b5a5: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  00014073b5af: mov      rdx, r12                                    
  00014073b5b2: lea      rcx, [rsp + 0x28]                           
  00014073b5b7: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  00014073b5c1: mov      rdx, r12                                    
  00014073b5c4: lea      rcx, [rsp + 0x28]                           
  00014073b5c9: ... [16-way coord transform switch -> 0x1401ae360] ...
  00014073b5d0: mov      rdx, r12                                    
  00014073b5d3: lea      rcx, [rsp + 0x28]                           
  00014073b5d8: ... [16-way coord transform switch -> 0x1401ae420] ...
  00014073b5df: mov      rdx, r12                                    
  00014073b5e2: lea      rcx, [rsp + 0x28]                           
  00014073b5e7: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  00014073b5ee: mov      rdx, r12                                    
  00014073b5f1: lea      rcx, [rsp + 0x28]                           
  00014073b5f6: ... [16-way coord transform switch -> 0x1401ae590] ...
  00014073b5fd: mov      rdx, r12                                    
  00014073b600: lea      rcx, [rsp + 0x28]                           
  00014073b605: ... [16-way coord transform switch -> 0x1401ae630] ...
  00014073b60c: mov      rdx, r12                                    
  00014073b60f: lea      rcx, [rsp + 0x28]                           
  00014073b614: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  00014073b61b: mov      rdx, r12                                    
  00014073b61e: lea      rcx, [rsp + 0x28]                           
  00014073b623: ... [16-way coord transform switch -> 0x1401ae780] ...
  00014073b62a: mov      rdx, r12                                    
  00014073b62d: lea      rcx, [rsp + 0x28]                           
  00014073b632: ... [16-way coord transform switch -> 0x1401ae830] ...
  00014073b639: mov      rdx, r12                                    
  00014073b63c: lea      rcx, [rsp + 0x28]                           
  00014073b641: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  00014073b646: mov      r9d, dword ptr [rsi + 0x80]                 
  00014073b64d: lea      rdx, [rbp - 0x51]                           
  00014073b651: sub      r9d, dword ptr [rbp - 0x75]                 
  00014073b655: mov      rcx, rsi                                    
  00014073b658: add      r9d, dword ptr [rsp + 0x2c]                 
  00014073b65d: mov      r14d, dword ptr [rsp + 0x28]                
  00014073b662: sub      r14d, dword ptr [rbp - 0x79]                
  00014073b666: add      r14d, dword ptr [rsi + 0x7c]                
  00014073b66a: mov      dword ptr [rbp + 0x6f], r14d                
  00014073b66e: mov      dword ptr [rbp - 0x69], r14d                
  00014073b672: mov      dword ptr [rbp + 0x67], r9d                 
  00014073b676: mov      dword ptr [rbp - 0x65], r9d                 
  00014073b67a: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073b67f: lea      rdx, [rbp - 0x4d]                           
  00014073b683: mov      rcx, r15                                    
  00014073b686: mov      ebx, dword ptr [rax]                        
  00014073b688: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073b68d: add      ebx, 0xffffff00                             
  00014073b693: movsxd   rdx, r14d                                   
  00014073b696: imul     rdx, rdx                                    
  00014073b69a: mov      edi, dword ptr [rax]                        
  00014073b69c: add      edi, ebx                                    
  00014073b69e: movsxd   rbx, dword ptr [rbp + 0x67]                 
  00014073b6a2: mov      rax, rbx                                    
  00014073b6a5: movsxd   rcx, edi                                    
  00014073b6a8: imul     rax, rax                                    
  00014073b6ac: imul     rcx, rcx                                    
  00014073b6b0: add      rdx, rax                                    
  00014073b6b3: cmp      rcx, rdx                                    
  00014073b6b6: jbe      0x14073bf10                                 
  00014073b6bc: mov      rax, qword ptr [rbp - 0x69]                 
  00014073b6c0: lea      rcx, [rsp + 0x38]                           
  00014073b6c5: or       byte ptr [rsi + 0x33], 0x10                 
  00014073b6c9: mov      qword ptr [rsp + 0x38], rax                 
  00014073b6ce: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  00014073b6d3: test     eax, eax                                    
  00014073b6d5: jne      0x14073b736                                 
  00014073b6d7: mov      ebx, dword ptr [r15 + 0x84]                 
  00014073b6de: mov      r14d, ebx                                   
  00014073b6e1: shl      r14d, 0x11                                  
  00014073b6e5: mov      ecx, r14d                                   
  00014073b6e8: call     0x1401d7030                                 
  00014073b6ed: sar      eax, 0x12                                   
  00014073b6f0: add      ebx, 0xffffe000                             
  00014073b6f6: sar      r14d, 0x1f                                  
  00014073b6fa: xor      eax, r14d                                   
  00014073b6fd: shl      ebx, 0x11                                   
  00014073b700: sub      eax, r14d                                   
  00014073b703: mov      ecx, ebx                                    
  00014073b705: cdqe                                                 
  00014073b707: shl      rax, 0xc                                    
  00014073b70b: sar      rax, 0xc                                    
  00014073b70f: mov      dword ptr [rsp + 0x38], eax                 
  00014073b713: call     0x1401d7030                                 
  00014073b718: mov      r14d, dword ptr [rbp + 0x6f]                
  00014073b71c: sar      ebx, 0x1f                                   
  00014073b71f: sar      eax, 0x12                                   
  00014073b722: xor      eax, ebx                                    
  00014073b724: sub      eax, ebx                                    
  00014073b726: mov      ebx, dword ptr [rbp + 0x67]                 
  00014073b729: movsxd   rdx, eax                                    
  00014073b72c: shl      rdx, 0xc                                    
  00014073b730: sar      rdx, 0xc                                    
  00014073b734: jmp      0x14073b739                                 
  00014073b736: mov      edx, dword ptr [rbp - 0x7d]                 
  00014073b739: movsxd   rax, dword ptr [rsp + 0x38]                 
  00014073b73e: add      edi, 4                                      
  00014073b741: movsxd   rcx, edi                                    
  00014073b744: xor      r8d, r8d                                    
  00014073b747: imul     rax, rcx                                    
  00014073b74b: mov      qword ptr [rsp + 0x30], r8                  
  00014073b750: sar      rax, 0xc                                    
  00014073b754: mov      dword ptr [rsp + 0x38], eax                 
  00014073b758: movsxd   rax, edx                                    
  00014073b75b: imul     rax, rcx                                    
  00014073b75f: sar      rax, 0xc                                    
  00014073b763: mov      dword ptr [rbp - 0x7d], eax                 
  00014073b766: mov      eax, dword ptr [rip + 0x3853d34]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073b76c: cmp      eax, 0xf                                    
  00014073b76f: ja       0x14073b88e                                 
  00014073b775: lea      rdx, [rip - 0x73b77c]                         ; 0x140000000 
  00014073b77c: mov      ecx, dword ptr [rdx + rax*4 + 0x73c024]     
  00014073b783: add      rcx, rdx                                    
  00014073b786: jmp      rcx                                         
  00014073b788: mov      rdx, r12                                    
  00014073b78b: lea      rcx, [rsp + 0x30]                           
  00014073b790: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073b79a: mov      rdx, r12                                    
  00014073b79d: lea      rcx, [rsp + 0x30]                           
  00014073b7a2: ... [16-way coord transform switch -> 0x1401adf20] ...
  00014073b7ac: mov      rdx, r12                                    
  00014073b7af: lea      rcx, [rsp + 0x30]                           
  00014073b7b4: ... [16-way coord transform switch -> 0x1401adfd0] ...
  00014073b7be: mov      rdx, r12                                    
  00014073b7c1: lea      rcx, [rsp + 0x30]                           
  00014073b7c6: ... [16-way coord transform switch -> 0x1401ae090] ...
  00014073b7d0: mov      rdx, r12                                    
  00014073b7d3: lea      rcx, [rsp + 0x30]                           
  00014073b7d8: ... [16-way coord transform switch -> 0x1401ae140] ...
  00014073b7e2: mov      rdx, r12                                    
  00014073b7e5: lea      rcx, [rsp + 0x30]                           
  00014073b7ea: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  00014073b7f4: mov      rdx, r12                                    
  00014073b7f7: lea      rcx, [rsp + 0x30]                           
  00014073b7fc: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  00014073b806: mov      rdx, r12                                    
  00014073b809: lea      rcx, [rsp + 0x30]                           
  00014073b80e: ... [16-way coord transform switch -> 0x1401ae360] ...
  00014073b815: mov      rdx, r12                                    
  00014073b818: lea      rcx, [rsp + 0x30]                           
  00014073b81d: ... [16-way coord transform switch -> 0x1401ae420] ...
  00014073b824: mov      rdx, r12                                    
  00014073b827: lea      rcx, [rsp + 0x30]                           
  00014073b82c: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  00014073b833: mov      rdx, r12                                    
  00014073b836: lea      rcx, [rsp + 0x30]                           
  00014073b83b: ... [16-way coord transform switch -> 0x1401ae590] ...
  00014073b842: mov      rdx, r12                                    
  00014073b845: lea      rcx, [rsp + 0x30]                           
  00014073b84a: ... [16-way coord transform switch -> 0x1401ae630] ...
  00014073b851: mov      rdx, r12                                    
  00014073b854: lea      rcx, [rsp + 0x30]                           
  00014073b859: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  00014073b860: mov      rdx, r12                                    
  00014073b863: lea      rcx, [rsp + 0x30]                           
  00014073b868: ... [16-way coord transform switch -> 0x1401ae780] ...
  00014073b86f: mov      rdx, r12                                    
  00014073b872: lea      rcx, [rsp + 0x30]                           
  00014073b877: ... [16-way coord transform switch -> 0x1401ae830] ...
  00014073b87e: mov      rdx, r12                                    
  00014073b881: lea      rcx, [rsp + 0x30]                           
  00014073b886: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  00014073b88b: xor      r8d, r8d                                    
  00014073b88e: mov      eax, dword ptr [rsp + 0x34]                 
  00014073b892: sub      eax, dword ptr [rsp + 0x24]                 
  00014073b896: movsxd   rdx, eax                                    
  00014073b899: movsxd   rax, ebx                                    
  00014073b89c: imul     rdx, rax                                    
  00014073b8a0: mov      eax, dword ptr [rsp + 0x30]                 
  00014073b8a4: sub      eax, dword ptr [rsp + 0x20]                 
  00014073b8a8: movsxd   rcx, eax                                    
  00014073b8ab: movsxd   rax, r14d                                   
  00014073b8ae: imul     rcx, rax                                    
  00014073b8b2: add      rdx, rcx                                    
  00014073b8b5: jns      0x14073b8c1                                 
  00014073b8b7: add      r14d, dword ptr [rsp + 0x38]                
  00014073b8bc: add      ebx, dword ptr [rbp - 0x7d]                 
  00014073b8bf: jmp      0x14073b8c9                                 
  00014073b8c1: sub      r14d, dword ptr [rsp + 0x38]                
  00014073b8c6: sub      ebx, dword ptr [rbp - 0x7d]                 
  00014073b8c9: cmp      byte ptr [rsi + 0x46], 0                    
  00014073b8cd: mov      dword ptr [rbp + 0x67], ebx                 
  00014073b8d0: mov      ebx, 0x800                                  
  00014073b8d5: mov      dword ptr [rbp + 0x6f], r14d                
  00014073b8d9: jg       0x14073bddc                                 
  00014073b8df: test     byte ptr [rsi + 0x34], 2                    
  00014073b8e3: jne      0x14073bddc                                 
  00014073b8e9: test     byte ptr [rsi + 0x32], 4                    
  00014073b8ed: lea      rdx, [rsi + 0x10]                           
  00014073b8f1: jne      0x14073b8f7                                 
  00014073b8f3: lea      rdx, [rsi + 8]                              
  00014073b8f7: test     byte ptr [r15 + 0x32], 4                    
  00014073b8fc: mov      ecx, 8                                      
  00014073b901: mov      eax, 0x10                                   
  00014073b906: cmove    eax, ecx                                    
  00014073b909: mov      rcx, qword ptr [rax + r15]                  
  00014073b90d: mov      rax, qword ptr [rdx]                        
  00014073b910: shl      rcx, 5                                      
  00014073b914: shl      rax, 5                                      
  00014073b918: mov      edx, dword ptr [rcx + 0x10c]                
  00014073b91e: sub      edx, dword ptr [rax + 0x10c]                
  00014073b924: jne      0x14073bda9                                 
  00014073b92a: lea      rcx, [rsi + 0x98]                           
  00014073b931: mov      r14d, r8d                                   
  00014073b934: movzx    eax, byte ptr [rcx + 0x20]                  
  00014073b938: shr      al, 6                                       
  00014073b93b: test     al, 1                                       
  00014073b93d: je       0x14073b94c                                 
  00014073b93f: call     0x14054de10                                   ; FUN_14054de10 (103B)
  00014073b944: mov      rdi, rax                                    
  00014073b947: xor      r8d, r8d                                    
  00014073b94a: jmp      0x14073b94f                                 
  00014073b94c: mov      rdi, r8                                     
  00014073b94f: lea      rcx, [r15 + 0x98]                           
  00014073b956: movzx    eax, byte ptr [rcx + 0x20]                  
  00014073b95a: shr      al, 6                                       
  00014073b95d: test     al, 1                                       
  00014073b95f: je       0x14073b968                                 
  00014073b961: call     0x14054de10                                   ; FUN_14054de10 (103B)
  00014073b966: jmp      0x14073b96b                                 
  00014073b968: mov      rax, r8                                     
  00014073b96b: cmp      rax, rsi                                    
  00014073b96e: sete     al                                          
  00014073b971: cmp      rdi, r15                                    
  00014073b974: jne      0x14073ba05                                 
  00014073b97a: test     al, al                                      
  00014073b97c: jne      0x14073bcc1                                 
  00014073b982: movzx    r8d, byte ptr [r15 + 0x44]                  
  00014073b987: xor      r9d, r9d                                    
  00014073b98a: mov      rcx, rsi                                    
  00014073b98d: lea      edx, [r9 + 9]                               
  00014073b991: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  00014073b996: test     al, al                                      
  00014073b998: je       0x14073bcc1                                 
  00014073b99e: movzx    edx, byte ptr [rsi + 0x93]                  
  00014073b9a5: cmp      dl, 8                                       
  00014073b9a8: jae      0x14073bd8e                                 
  00014073b9ae: mov      rax, qword ptr [rsi + 0x20]                 
  00014073b9b2: test     rax, rax                                    
  00014073b9b5: je       0x14073b9f4                                 
  00014073b9b7: mov      rcx, qword ptr [rax]                        
  00014073b9ba: mov      r12d, 0                                     
  00014073b9c0: and      rcx, 0xfffffffffffffffe                     
  00014073b9c4: lea      rcx, [rcx - 8]                              
  00014073b9c8: cmove    rcx, r12                                    
  00014073b9cc: test     rcx, rcx                                    
  00014073b9cf: je       0x14073b9f7                                 
  00014073b9d1: mov      rax, qword ptr [rcx]                        
  00014073b9d4: call     qword ptr [rax + 0x78]                      
  00014073b9d7: test     al, al                                      
  00014073b9d9: je       0x14073bcc4                                 
  00014073b9df: or       byte ptr [rsi + 0x33], 4                    
  00014073b9e3: mov      ebx, 0x1000                                 
  00014073b9e8: mov      rcx, qword ptr [r15 + 0x198]                
  00014073b9ef: jmp      0x14073bdeb                                 
  00014073b9f4: xor      r12d, r12d                                  
  00014073b9f7: cmp      dl, 6                                       
  00014073b9fa: jne      0x14073bd8e                                 
  00014073ba00: jmp      0x14073bcc4                                 
  00014073ba05: xor      r9d, r9d                                    
  00014073ba08: lea      edx, [r9 + 9]                               
  00014073ba0c: test     al, al                                      
  00014073ba0e: je       0x14073ba80                                 
  00014073ba10: movzx    r8d, byte ptr [rsi + 0x44]                  
  00014073ba15: mov      rcx, r15                                    
  00014073ba18: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  00014073ba1d: test     al, al                                      
  00014073ba1f: je       0x14073bcc1                                 
  00014073ba25: movzx    edx, byte ptr [r15 + 0x93]                  
  00014073ba2d: cmp      dl, 8                                       
  00014073ba30: jae      0x14073bcb6                                 
  00014073ba36: mov      rax, qword ptr [r15 + 0x20]                 
  00014073ba3a: test     rax, rax                                    
  00014073ba3d: je       0x14073ba6f                                 
  00014073ba3f: mov      rcx, qword ptr [rax]                        
  00014073ba42: mov      r12d, 0                                     
  00014073ba48: and      rcx, 0xfffffffffffffffe                     
  00014073ba4c: lea      rcx, [rcx - 8]                              
  00014073ba50: cmove    rcx, r12                                    
  00014073ba54: test     rcx, rcx                                    
  00014073ba57: je       0x14073ba72                                 
  00014073ba59: mov      rax, qword ptr [rcx]                        
  00014073ba5c: call     qword ptr [rax + 0x78]                      
  00014073ba5f: test     al, al                                      
  00014073ba61: je       0x14073bcc4                                 
  00014073ba67: mov      ebx, r12d                                   
  00014073ba6a: jmp      0x14073bddf                                 
  00014073ba6f: xor      r12d, r12d                                  
  00014073ba72: cmp      dl, 6                                       
  00014073ba75: jne      0x14073bcb9                                 
  00014073ba7b: jmp      0x14073bcc4                                 
  00014073ba80: movzx    r8d, byte ptr [r15 + 0x44]                  
  00014073ba85: mov      rcx, rsi                                    
  00014073ba88: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  00014073ba8d: movzx    r8d, byte ptr [rsi + 0x44]                  
  00014073ba92: test     al, al                                      
  00014073ba94: mov      rcx, r15                                    
  00014073ba97: movzx    edi, al                                     
  00014073ba9a: setne    r12b                                        
  00014073ba9e: xor      r9d, r9d                                    
  00014073baa1: lea      edx, [r9 + 9]                               
  00014073baa5: call     0x1407a1f40                                   ; FUN_1407a1f40 (303B)
  00014073baaa: test     al, al                                      
  00014073baac: setne    al                                          
  00014073baaf: test     dil, dil                                    
  00014073bab2: je       0x14073bb74                                 
  00014073bab8: test     al, al                                      
  00014073baba: je       0x14073bb74                                 
  00014073bac0: mov      rdx, r15                                    
  00014073bac3: mov      rcx, rsi                                    
  00014073bac6: call     0x14073cd80                                   ; FUN_14073cd80 (78B)
  00014073bacb: mov      r14d, eax                                   
  00014073bace: test     eax, eax                                    
  00014073bad0: js       0x14073bb1b                                 
  00014073bad2: movzx    r8d, byte ptr [rsi + 0x93]                  
  00014073bada: cmp      r8b, 8                                      
  00014073bade: jae      0x14073bb1b                                 
  00014073bae0: mov      rdx, qword ptr [rsi + 0x20]                 
  00014073bae4: test     rdx, rdx                                    
  00014073bae7: je       0x14073bb0d                                 
  00014073bae9: mov      rcx, qword ptr [rdx]                        
  00014073baec: mov      r12d, 0                                     
  00014073baf2: and      rcx, 0xfffffffffffffffe                     
  00014073baf6: lea      rcx, [rcx - 8]                              
  00014073bafa: cmove    rcx, r12                                    
  00014073bafe: test     rcx, rcx                                    
  00014073bb01: je       0x14073bb10                                 
  00014073bb03: mov      rax, qword ptr [rcx]                        
  00014073bb06: call     qword ptr [rax + 0x78]                      
  00014073bb09: test     al, al                                      
  00014073bb0b: jmp      0x14073bb14                                 
  00014073bb0d: xor      r12d, r12d                                  
  00014073bb10: cmp      r8b, 6                                      
  00014073bb14: jne      0x14073bb1e                                 
  00014073bb16: xor      dil, dil                                    
  00014073bb19: jmp      0x14073bb21                                 
  00014073bb1b: xor      r12d, r12d                                  
  00014073bb1e: mov      dil, 1                                      
  00014073bb21: test     r14d, r14d                                  
  00014073bb24: jg       0x14073bb63                                 
  00014073bb26: movzx    edx, byte ptr [r15 + 0x93]                  
  00014073bb2e: cmp      dl, 8                                       
  00014073bb31: jae      0x14073bb63                                 
  00014073bb33: mov      rax, qword ptr [r15 + 0x20]                 
  00014073bb37: test     rax, rax                                    
  00014073bb3a: je       0x14073bb5a                                 
  00014073bb3c: mov      rcx, qword ptr [rax]                        
  00014073bb3f: and      rcx, 0xfffffffffffffffe                     
  00014073bb43: lea      rcx, [rcx - 8]                              
  00014073bb47: cmove    rcx, r12                                    
  00014073bb4b: test     rcx, rcx                                    
  00014073bb4e: je       0x14073bb5a                                 
  00014073bb50: mov      rax, qword ptr [rcx]                        
  00014073bb53: call     qword ptr [rax + 0x78]                      
  00014073bb56: test     al, al                                      
  00014073bb58: jmp      0x14073bb5d                                 
  00014073bb5a: cmp      dl, 6                                       
  00014073bb5d: jne      0x14073bb63                                 
  00014073bb5f: xor      al, al                                      
  00014073bb61: jmp      0x14073bb65                                 
  00014073bb63: mov      al, 1                                       
  00014073bb65: test     dil, dil                                    
  00014073bb68: jne      0x14073bb7d                                 
  00014073bb6a: test     al, al                                      
  00014073bb6c: jne      0x14073bcb9                                 
  00014073bb72: jmp      0x14073bb85                                 
  00014073bb74: test     r12b, r12b                                  
  00014073bb77: je       0x14073bca7                                 
  00014073bb7d: test     al, al                                      
  00014073bb7f: je       0x14073bd8e                                 
  00014073bb85: cmp      byte ptr [rsi + 0x93], 8                    
  00014073bb8c: movzx    eax, byte ptr [r15 + 0x93]                  
  00014073bb94: jae      0x14073bbc9                                 
  00014073bb96: cmp      al, 8                                       
  00014073bb98: jae      0x14073bbb6                                 
  00014073bb9a: movsxd   r8, dword ptr [r15 + 0x7c]                  
  00014073bb9e: movsxd   rax, dword ptr [rsi + 0x7c]                 
  00014073bba2: movsxd   rcx, dword ptr [rsi + 0x80]                 
  00014073bba9: imul     r8, r8                                      
  00014073bbad: imul     rax, rax                                    
  00014073bbb1: jmp      0x14073bc5e                                 
  00014073bbb6: or       byte ptr [r15 + 0x33], 4                    
  00014073bbbb: mov      ebx, 0xe00                                  
  00014073bbc0: or       byte ptr [rsi + 0x33], 4                    
  00014073bbc4: jmp      0x14073be01                                 
  00014073bbc9: cmp      al, 8                                       
  00014073bbcb: jae      0x14073bbe0                                 
  00014073bbcd: or       byte ptr [r15 + 0x33], 4                    
  00014073bbd2: mov      ebx, 0x200                                  
  00014073bbd7: or       byte ptr [rsi + 0x33], 4                    
  00014073bbdb: jmp      0x14073be01                                 
  00014073bbe0: test     r14d, r14d                                  
  00014073bbe3: je       0x14073bbfc                                 
  00014073bbe5: mov      ebx, r14d                                   
  00014073bbe8: sar      ebx, 0x1f                                   
  00014073bbeb: and      ebx, 0xc00                                  
  00014073bbf1: add      ebx, 0x200                                  
  00014073bbf7: jmp      0x14073bdb6                                 
  00014073bbfc: mov      rcx, rsi                                    
  00014073bbff: call     0x140584c90                                   ; FUN_140584c90 (44B)
  00014073bc04: mov      rcx, r15                                    
  00014073bc07: mov      edi, eax                                    
  00014073bc09: call     0x140584c90                                   ; FUN_140584c90 (44B)
  00014073bc0e: cmp      eax, edi                                    
  00014073bc10: je       0x14073bc38                                 
  00014073bc12: mov      rcx, rsi                                    
  00014073bc15: call     0x140584c90                                   ; FUN_140584c90 (44B)
  00014073bc1a: mov      rcx, r15                                    
  00014073bc1d: mov      edi, eax                                    
  00014073bc1f: call     0x140584c90                                   ; FUN_140584c90 (44B)
  00014073bc24: cmp      eax, edi                                    
  00014073bc26: mov      ebx, 0x200                                  
  00014073bc2b: mov      eax, 0xe00                                  
  00014073bc30: cmovl    ebx, eax                                    
  00014073bc33: jmp      0x14073bdb6                                 
  00014073bc38: mov      eax, dword ptr [r15 + 0x104]                
  00014073bc3f: sub      eax, dword ptr [rsi + 0x104]                
  00014073bc45: jne      0x14073bc91                                 
  00014073bc47: movsxd   rax, dword ptr [rsi + 0x80]                 
  00014073bc4e: movsxd   r8, dword ptr [r15 + 0x7c]                  
  00014073bc52: movsxd   rcx, dword ptr [rsi + 0x7c]                 
  00014073bc56: imul     rax, rax                                    
  00014073bc5a: imul     r8, r8                                      
  00014073bc5e: movsxd   rdx, dword ptr [r15 + 0x80]                 
  00014073bc65: sub      r8, rax                                     
  00014073bc68: imul     rcx, rcx                                    
  00014073bc6c: imul     rdx, rdx                                    
  00014073bc70: sub      r8, rcx                                     
  00014073bc73: add      r8, rdx                                     
  00014073bc76: je       0x14073bdbe                                 
  00014073bc7c: test     r8, r8                                      
  00014073bc7f: mov      ebx, 0x200                                  
  00014073bc84: mov      eax, 0xe00                                  
  00014073bc89: cmovns   ebx, eax                                    
  00014073bc8c: jmp      0x14073bdb6                                 
  00014073bc91: mov      ebx, eax                                    
  00014073bc93: sar      ebx, 0x1f                                   
  00014073bc96: and      ebx, 0xc00                                  
  00014073bc9c: add      ebx, 0x200                                  
  00014073bca2: jmp      0x14073bdb6                                 
  00014073bca7: xor      r12d, r12d                                  
  00014073bcaa: test     al, al                                      
  00014073bcac: je       0x14073bcc4                                 
  00014073bcae: mov      ebx, r12d                                   
  00014073bcb1: jmp      0x14073bddf                                 
  00014073bcb6: xor      r12d, r12d                                  
  00014073bcb9: mov      ebx, r12d                                   
  00014073bcbc: jmp      0x14073bddf                                 
  00014073bcc1: xor      r12d, r12d                                  
  00014073bcc4: movsxd   rax, dword ptr [r15 + 0x80]                 
  00014073bccb: movsxd   rdx, dword ptr [r15 + 0x7c]                 
  00014073bccf: movsxd   rcx, dword ptr [rsi + 0x7c]                 
  00014073bcd3: imul     rax, rax                                    
  00014073bcd7: imul     rdx, rdx                                    
  00014073bcdb: imul     rcx, rcx                                    
  00014073bcdf: add      rdx, rax                                    
  00014073bce2: movsxd   rax, dword ptr [rsi + 0x80]                 
  00014073bce9: imul     rax, rax                                    
  00014073bced: add      rcx, rax                                    
  00014073bcf0: test     byte ptr [r15 + 0x38], 2                    
  00014073bcf5: je       0x14073bd01                                 
  00014073bcf7: test     rdx, rdx                                    
  00014073bcfa: jne      0x14073bd01                                 
  00014073bcfc: mov      r8b, 1                                      
  00014073bcff: jmp      0x14073bd04                                 
  00014073bd01: xor      r8b, r8b                                    
  00014073bd04: test     byte ptr [rsi + 0x38], 2                    
  00014073bd08: je       0x14073bd13                                 
  00014073bd0a: test     rcx, rcx                                    
  00014073bd0d: jne      0x14073bd13                                 
  00014073bd0f: mov      al, 1                                       
  00014073bd11: jmp      0x14073bd15                                 
  00014073bd13: xor      al, al                                      
  00014073bd15: cmp      r8b, al                                     
  00014073bd18: jne      0x14073bd89                                 
  00014073bd1a: cmp      rdx, rcx                                    
  00014073bd1d: jne      0x14073bd63                                 
  00014073bd1f: test     rcx, rcx                                    
  00014073bd22: jne      0x14073bd77                                 
  00014073bd24: movzx    ecx, byte ptr [r15 + 0x33]                  
  00014073bd29: movzx    edx, byte ptr [rsi + 0x33]                  
  00014073bd2d: movzx    eax, cl                                     
  00014073bd30: not      al                                          
  00014073bd32: and      eax, 4                                      
  00014073bd35: shl      eax, 9                                      
  00014073bd38: test     dl, 4                                       
  00014073bd3b: lea      ebx, [rax + 0x800]                          
  00014073bd41: cmove    ebx, eax                                    
  00014073bd44: mov      eax, ebx                                    
  00014073bd46: cmp      ebx, 0x800                                  
  00014073bd4c: jne      0x14073bdb6                                 
  00014073bd4e: test     cl, 0x10                                    
  00014073bd51: lea      ebx, [rbx - 0x800]                          
  00014073bd57: cmove    ebx, eax                                    
  00014073bd5a: test     dl, 0x10                                    
  00014073bd5d: je       0x14073bdb6                                 
  00014073bd5f: add      ebx, eax                                    
  00014073bd61: jmp      0x14073bdb6                                 
  00014073bd63: jae      0x14073bd77                                 
  00014073bd65: test     rdx, rdx                                    
  00014073bd68: mov      ebx, 0x1000                                 
  00014073bd6d: mov      eax, 0xe00                                  
  00014073bd72: cmovne   ebx, eax                                    
  00014073bd75: jmp      0x14073bdb6                                 
  00014073bd77: cmp      rcx, rdx                                    
  00014073bd7a: jae      0x14073bdbe                                 
  00014073bd7c: neg      rcx                                         
  00014073bd7f: sbb      ebx, ebx                                    
  00014073bd81: and      ebx, 0x200                                  
  00014073bd87: jmp      0x14073bdb6                                 
  00014073bd89: test     r8b, r8b                                    
  00014073bd8c: je       0x14073bda0                                 
  00014073bd8e: or       byte ptr [rsi + 0x33], 4                    
  00014073bd92: mov      ebx, 0x1000                                 
  00014073bd97: mov      rcx, qword ptr [r15 + 0x198]                
  00014073bd9e: jmp      0x14073bdeb                                 
  00014073bda0: test     al, al                                      
  00014073bda2: je       0x14073bdbe                                 
  00014073bda4: mov      ebx, r12d                                   
  00014073bda7: jmp      0x14073bddf                                 
  00014073bda9: mov      ebx, edx                                    
  00014073bdab: shr      ebx, 0x13                                   
  00014073bdae: not      ebx                                         
  00014073bdb0: and      ebx, 0x1000                                 
  00014073bdb6: cmp      ebx, 0x1000                                 
  00014073bdbc: jge      0x14073bdc7                                 
  00014073bdbe: or       byte ptr [r15 + 0x33], 4                    
  00014073bdc3: test     ebx, ebx                                    
  00014073bdc5: jle      0x14073bde4                                 
  00014073bdc7: or       byte ptr [rsi + 0x33], 4                    
  00014073bdcb: cmp      ebx, 0x1000                                 
  00014073bdd1: jb       0x14073be01                                 
  00014073bdd3: mov      rcx, qword ptr [r15 + 0x198]                
  00014073bdda: jmp      0x14073bdeb                                 
  00014073bddc: mov      ebx, r8d                                    
  00014073bddf: or       byte ptr [r15 + 0x33], 4                    
  00014073bde4: mov      rcx, qword ptr [rsi + 0x198]                
  00014073bdeb: test     rcx, rcx                                    
  00014073bdee: je       0x14073be01                                 
  00014073bdf0: movzx    eax, byte ptr [r15 + 0x44]                  
  00014073bdf5: cmp      byte ptr [rsi + 0x44], al                   
  00014073bdf8: jne      0x14073be01                                 
  00014073bdfa: or       dword ptr [rcx + 8], 0x800                  
  00014073be01: movsxd   r8, dword ptr [rbp + 0x6f]                  
  00014073be05: movsxd   r9, dword ptr [rbp + 0x67]                  
  00014073be09: mov      rdx, r8                                     
  00014073be0c: movsxd   rax, ebx                                    
  00014073be0f: mov      rcx, r9                                     
  00014073be12: imul     rcx, rax                                    
  00014073be16: imul     rdx, rax                                    
  00014073be1a: sar      rcx, 0xc                                    
  00014073be1e: sub      r9d, ecx                                    
  00014073be21: sar      rdx, 0xc                                    
  00014073be25: sub      dword ptr [rsi + 0x7c], edx                 
  00014073be28: sub      r8d, edx                                    
  00014073be2b: sub      dword ptr [rsi + 0x80], ecx                 
  00014073be31: add      dword ptr [r15 + 0x7c], r8d                 
  00014073be35: add      dword ptr [r15 + 0x80], r9d                 
  00014073be3c: movsxd   rdi, dword ptr [r15 + 0x104]                
  00014073be43: movsxd   rdx, dword ptr [r15 + 0x80]                 
  00014073be4a: movsxd   rcx, dword ptr [r15 + 0x7c]                 
  00014073be4e: mov      rax, rdx                                    
  00014073be51: imul     rax, rax                                    
  00014073be55: imul     rcx, rcx                                    
  00014073be59: add      rcx, rax                                    
  00014073be5c: mov      rax, rdi                                    
  00014073be5f: imul     rax, rdi                                    
  00014073be63: cmp      rax, rcx                                    
  00014073be66: jae      0x14073be97                                 
  00014073be68: lea      rcx, [r15 + 0x7c]                           
  00014073be6c: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  00014073be71: movsxd   rax, dword ptr [r15 + 0x7c]                 
  00014073be75: movsxd   rdx, dword ptr [r15 + 0x80]                 
  00014073be7c: imul     rax, rdi                                    
  00014073be80: imul     rdx, rdi                                    
  00014073be84: sar      rax, 0xc                                    
  00014073be88: mov      dword ptr [r15 + 0x7c], eax                 
  00014073be8c: sar      rdx, 0xc                                    
  00014073be90: mov      dword ptr [r15 + 0x80], edx                 
  00014073be97: movsxd   rdi, dword ptr [rsi + 0x104]                
  00014073be9e: movsxd   rax, dword ptr [rsi + 0x80]                 
  00014073bea5: movsxd   rcx, dword ptr [rsi + 0x7c]                 
  00014073bea9: imul     rax, rax                                    
  00014073bead: imul     rcx, rcx                                    
  00014073beb1: add      rcx, rax                                    
  00014073beb4: mov      rax, rdi                                    
  00014073beb7: imul     rax, rdi                                    
  00014073bebb: cmp      rax, rcx                                    
  00014073bebe: jae      0x14073bef4                                 
  00014073bec0: lea      rcx, [rsi + 0x7c]                           
  00014073bec4: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  00014073bec9: movsxd   rax, dword ptr [rsi + 0x7c]                 
  00014073becd: imul     rax, rdi                                    
  00014073bed1: sar      rax, 0xc                                    
  00014073bed5: mov      dword ptr [rsi + 0x7c], eax                 
  00014073bed8: movsxd   rax, dword ptr [rsi + 0x80]                 
  00014073bedf: imul     rax, rdi                                    
  00014073bee3: sar      rax, 0xc                                    
  00014073bee7: mov      dword ptr [rsi + 0x80], eax                 
  00014073beed: mov      edx, dword ptr [r15 + 0x80]                 
  00014073bef4: mov      ecx, dword ptr [r15 + 0x7c]                 
  00014073bef8: add      ecx, dword ptr [rsp + 0x20]                 
  00014073befc: mov      dword ptr [rbp - 0x61], ecx                 
  00014073beff: mov      ecx, dword ptr [rsp + 0x24]                 
  00014073bf03: add      ecx, edx                                    
  00014073bf05: mov      dword ptr [rbp - 0x5d], ecx                 
  00014073bf08: mov      rax, qword ptr [rbp - 0x61]                 
  00014073bf0c: mov      qword ptr [rbp - 0x79], rax                 
  00014073bf10: mov      edi, dword ptr [rbp + 0x77]                 
  00014073bf13: lea      r13, [rip - 0x73bf1a]                         ; 0x140000000 
  00014073bf1a: xor      r12d, r12d                                  
  00014073bf1d: lea      r14d, [r12 + 8]                             
  00014073bf22: lea      rcx, [rbp - 0x49]                           
  00014073bf26: call     0x1405941e0                                   ; FUN_1405941e0 (112B)
  00014073bf2b: test     al, al                                      
  00014073bf2d: jne      0x14073b400                                 
  00014073bf33: mov      rsi, qword ptr [rsp + 0xe8]                 
