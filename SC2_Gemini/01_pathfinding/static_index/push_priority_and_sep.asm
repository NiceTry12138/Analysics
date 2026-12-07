
=== FUN_1407a1f40 @ 0x1407a1f40 [0x1407a1f40..0x1407a206f, total=303B, showing=303B] ===
  0001407a1f40: mov      qword ptr [rsp + 8], rbx                    
  0001407a1f45: mov      qword ptr [rsp + 0x10], rsi                 
  0001407a1f4a: push     rdi                                         
  0001407a1f4b: sub      rsp, 0x30                                   
  0001407a1f4f: mov      rbx, rcx                                    
  0001407a1f52: test     r9d, r9d                                    
  0001407a1f55: jne      0x1407a1f5e                                 
  0001407a1f57: movzx    r9d, byte ptr [rcx + 0x44]                  
  0001407a1f5c: jmp      0x1407a1f63                                 
  0001407a1f5e: movzx    r9d, byte ptr [rcx + 0x58]                  
  0001407a1f63: movzx    ecx, r8b                                    
  0001407a1f67: mov      eax, edx                                    
  0001407a1f69: shl      rax, 4                                      
  0001407a1f6d: lea      rsi, [rip + 0x38a476c]                        ; 0x1440466e0 DAT_1440466e0 (.bss)
  0001407a1f74: movzx    r10d, r9b                                   
  0001407a1f78: mov      r8d, 1                                      
  0001407a1f7e: add      rax, r10                                    
  0001407a1f81: mov      edi, r8d                                    
  0001407a1f84: shl      edi, cl                                     
  0001407a1f86: mov      r11d, dword ptr [rsi + rax*4]               
  0001407a1f8a: test     edi, r11d                                   
  0001407a1f8d: jne      0x1407a203a                                 
  0001407a1f93: cmp      edx, 2                                      
  0001407a1f96: jne      0x1407a204c                                 
  0001407a1f9c: test     byte ptr [rbx + 0x32], 0x20                 
  0001407a1fa0: mov      eax, 0x10                                   
  0001407a1fa5: mov      ecx, 8                                      
  0001407a1faa: cmove    eax, ecx                                    
  0001407a1fad: mov      rax, qword ptr [rax + rbx]                  
  0001407a1fb1: shl      rax, 5                                      
  0001407a1fb5: test     byte ptr [rax + 0xef], r8b                  
  0001407a1fbc: je       0x1407a1fc8                                 
  0001407a1fbe: test     dword ptr [rsi + r10*4 + 0x200], edi        
  0001407a1fc6: jne      0x1407a203a                                 
  0001407a1fc8: xor      eax, eax                                    
  0001407a1fca: mov      dword ptr [rsp + 0x20], 0x1d                
  0001407a1fd2: movzx    ecx, r9b                                    
  0001407a1fd6: mov      byte ptr [rsp + 0x24], 0                    
  0001407a1fdb: shl      r8d, cl                                     
  0001407a1fde: lea      rcx, [rbx + 0x118]                          
  0001407a1fe5: test     r8d, r11d                                   
  0001407a1fe8: cmovne   eax, r8d                                    
  0001407a1fec: test     byte ptr [rcx + 0xe], 0x10                  
  0001407a1ff0: mov      dword ptr [rsp + 0x28], eax                 
  0001407a1ff4: je       0x1407a2006                                 
  0001407a1ff6: lea      rdx, [rsp + 0x20]                           
  0001407a1ffb: call     0x14071bb70                                   ; FUN_14071bb70 (144B)
  0001407a2000: test     dword ptr [rsp + 0x28], edi                 
  0001407a2004: jne      0x1407a203a                                 
  0001407a2006: test     byte ptr [rbx + 0x37], 1                    
  0001407a200a: je       0x1407a205d                                 
  0001407a200c: xor      r8d, r8d                                    
  0001407a200f: lea      rcx, [rbx + 0x68]                           
  0001407a2013: lea      edx, [r8 + 0x11]                            
  0001407a2017: call     0x140717b40                                   ; FUN_140717b40 (313B)
  0001407a201c: mov      ecx, dword ptr [rax + 0x10]                 
  0001407a201f: shr      ecx, 8                                      
  0001407a2022: test     cl, 1                                       
  0001407a2025: je       0x1407a202f                                 
  0001407a2027: add      rax, 0xb0                                   
  0001407a202d: jmp      0x1407a2036                                 
  0001407a202f: lea      rax, [rip + 0x3bc89de]                        ; 0x14436aa14 DAT_14436aa14 (.bss)
  0001407a2036: test     dword ptr [rax], edi                        
  0001407a2038: je       0x1407a205d                                 
  0001407a203a: mov      al, 1                                       
  0001407a203c: mov      rbx, qword ptr [rsp + 0x40]                 
  0001407a2041: mov      rsi, qword ptr [rsp + 0x48]                 
  0001407a2046: add      rsp, 0x30                                   
  0001407a204a: pop      rdi                                         
  0001407a204b: ret                                                  
  0001407a204c: cmp      edx, r8d                                    
  0001407a204f: jne      0x1407a205d                                 
  0001407a2051: mov      rcx, rbx                                    
  0001407a2054: call     0x140588950                                   ; FUN_140588950 (122B)
  0001407a2059: test     edi, eax                                    
  0001407a205b: jne      0x1407a203a                                 
  0001407a205d: mov      rbx, qword ptr [rsp + 0x40]                 
  0001407a2062: xor      al, al                                      
  0001407a2064: mov      rsi, qword ptr [rsp + 0x48]                 
  0001407a2069: add      rsp, 0x30                                   
  0001407a206d: pop      rdi                                         
  0001407a206e: ret                                                  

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

=== FUN_14073b1a9 @ 0x14073b1a9 [0x14073b1a9..0x14073b3f6, total=589B, showing=589B] ===
  00014073b1a9: mov      qword ptr [rsp + 0xe0], rdi                 
  00014073b1b1: mov      rdi, qword ptr [r15 + 0x198]                
  00014073b1b8: test     rdi, rdi                                    
  00014073b1bb: je       0x14073b1d4                                 
  00014073b1bd: lea      rcx, [rbp + 0x67]                           
  00014073b1c1: call     0x141e64e60                                 
  00014073b1c6: mov      ecx, dword ptr [rax]                        
  00014073b1c8: cmp      dword ptr [rdi + 0x174], ecx                
  00014073b1ce: jg       0x14073bf44                                 
  00014073b1d4: test     byte ptr [r15 + 0x32], 4                    
  00014073b1d9: mov      eax, 0x10                                   
  00014073b1de: cmove    rax, r14                                    
  00014073b1e2: mov      rax, qword ptr [rax + r15]                  
  00014073b1e6: mov      rcx, rax                                    
  00014073b1e9: shl      rax, 5                                      
  00014073b1ed: shr      rcx, 0x3b                                   
  00014073b1f1: mov      rax, qword ptr [rax + 0x18]                 
  00014073b1f5: mov      rcx, qword ptr [rax + rcx*8]                
  00014073b1f9: mov      edi, dword ptr [rcx + 0x48]                 
  00014073b1fc: mov      dword ptr [rbp + 0x77], edi                 
  00014073b1ff: test     edi, edi                                    
  00014073b201: je       0x14073bf44                                 
  00014073b207: lea      rdx, [rbp + 0x67]                           
  00014073b20b: mov      rcx, r15                                    
  00014073b20e: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073b213: mov      ecx, dword ptr [rax]                        
  00014073b215: sub      ecx, 0x100                                  
  00014073b21b: test     ecx, ecx                                    
  00014073b21d: jle      0x14073bf44                                 
  00014073b223: lea      r8, [rbp - 0x79]                            
  00014073b227: mov      rcx, r15                                    
  00014073b22a: lea      rdx, [rbp - 0x61]                           
  00014073b22e: call     0x140734950                                   ; FUN_140734950 (464B)
  00014073b233: mov      rax, qword ptr [rbp - 0x59]                 
  00014073b237: lea      r8, [rbp + 0x67]                            
  00014073b23b: mov      qword ptr [rbp + 0x67], rax                 
  00014073b23f: lea      rdx, [rbp + 0x6f]                           
  00014073b243: mov      rax, qword ptr [rbp - 0x61]                 
  00014073b247: lea      rcx, [rbp - 0x49]                           
  00014073b24b: mov      qword ptr [rbp + 0x6f], rax                 
  00014073b24f: call     0x1405933c0                                   ; FUN_1405933c0 (209B)
  00014073b254: mov      eax, dword ptr [rip + 0x3854246]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073b25a: mov      qword ptr [rbp + 0x67], r12                 
  00014073b25e: cmp      eax, 0xf                                    
  00014073b261: ja       0x14073b364                                 
  00014073b267: mov      ecx, dword ptr [r13 + rax*4 + 0x73bfa4]     
  00014073b26f: add      rcx, r13                                    
  00014073b272: jmp      rcx                                         
  00014073b274: mov      rdx, rbx                                    
  00014073b277: lea      rcx, [rbp + 0x67]                           
  00014073b27b: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073b285: mov      rdx, rbx                                    
  00014073b288: lea      rcx, [rbp + 0x67]                           
  00014073b28c: ... [16-way coord transform switch -> 0x1401adf20] ...
  00014073b296: mov      rdx, rbx                                    
  00014073b299: lea      rcx, [rbp + 0x67]                           
  00014073b29d: ... [16-way coord transform switch -> 0x1401adfd0] ...
  00014073b2a7: mov      rdx, rbx                                    
  00014073b2aa: lea      rcx, [rbp + 0x67]                           
  00014073b2ae: ... [16-way coord transform switch -> 0x1401ae090] ...
  00014073b2b8: mov      rdx, rbx                                    
  00014073b2bb: lea      rcx, [rbp + 0x67]                           
  00014073b2bf: ... [16-way coord transform switch -> 0x1401ae140] ...
  00014073b2c9: mov      rdx, rbx                                    
  00014073b2cc: lea      rcx, [rbp + 0x67]                           
  00014073b2d0: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  00014073b2da: mov      rdx, rbx                                    
  00014073b2dd: lea      rcx, [rbp + 0x67]                           
  00014073b2e1: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  00014073b2e8: mov      rdx, rbx                                    
  00014073b2eb: lea      rcx, [rbp + 0x67]                           
  00014073b2ef: ... [16-way coord transform switch -> 0x1401ae360] ...
  00014073b2f6: mov      rdx, rbx                                    
  00014073b2f9: lea      rcx, [rbp + 0x67]                           
  00014073b2fd: ... [16-way coord transform switch -> 0x1401ae420] ...
  00014073b304: mov      rdx, rbx                                    
  00014073b307: lea      rcx, [rbp + 0x67]                           
  00014073b30b: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  00014073b312: mov      rdx, rbx                                    
  00014073b315: lea      rcx, [rbp + 0x67]                           
  00014073b319: ... [16-way coord transform switch -> 0x1401ae590] ...
  00014073b320: mov      rdx, rbx                                    
  00014073b323: lea      rcx, [rbp + 0x67]                           
  00014073b327: ... [16-way coord transform switch -> 0x1401ae630] ...
  00014073b32e: mov      rdx, rbx                                    
  00014073b331: lea      rcx, [rbp + 0x67]                           
  00014073b335: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  00014073b33c: mov      rdx, rbx                                    
  00014073b33f: lea      rcx, [rbp + 0x67]                           
  00014073b343: ... [16-way coord transform switch -> 0x1401ae780] ...
  00014073b34a: mov      rdx, rbx                                    
  00014073b34d: lea      rcx, [rbp + 0x67]                           
  00014073b351: ... [16-way coord transform switch -> 0x1401ae830] ...
  00014073b358: mov      rdx, rbx                                    
  00014073b35b: lea      rcx, [rbp + 0x67]                           
  00014073b35f: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  00014073b364: mov      eax, dword ptr [rbp + 0x6b]                 
  00014073b367: sub      eax, dword ptr [rbp - 0x75]                 
  00014073b36a: movsxd   rdx, eax                                    
  00014073b36d: mov      eax, dword ptr [rbp + 0x67]                 
  00014073b370: sub      eax, dword ptr [rbp - 0x79]                 
  00014073b373: movsxd   rcx, eax                                    
  00014073b376: imul     rcx, rcx                                    
  00014073b37a: imul     rdx, rdx                                    
  00014073b37e: sar      rcx, 0xc                                    
  00014073b382: sar      rdx, 0xc                                    
  00014073b386: add      ecx, edx                                    
  00014073b388: call     0x1401d5a10                                 
  00014073b38d: cdqe                                                 
  00014073b38f: mov      rcx, r15                                    
  00014073b392: shl      rax, 0xc                                    
  00014073b396: cqo                                                  
  00014073b398: and      edx, 0x1fff                                 
  00014073b39e: lea      rbx, [rdx + rax]                            
  00014073b3a2: lea      rdx, [rbp + 0x67]                           
  00014073b3a6: sar      rbx, 0xd                                    
  00014073b3aa: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073b3af: lea      rcx, [rbp - 0x49]                           
  00014073b3b3: mov      edx, dword ptr [rax]                        
  00014073b3b5: add      edx, ebx                                    
  00014073b3b7: call     0x140594ba0                                 
  00014073b3bc: mov      rdx, r15                                    
  00014073b3bf: lea      rcx, [rbp - 0x49]                           
  00014073b3c3: call     0x140593cc0                                 
  00014073b3c8: or       dword ptr [rbp - 0x1d], 0x70000000          
  00014073b3cf: lea      rcx, [rbp - 0x49]                           
  00014073b3d3: and      dword ptr [rbp - 0x19], 0x8fffffff          
  00014073b3da: xor      edx, edx                                    
  00014073b3dc: mov      byte ptr [rbp - 5], 1                       
  00014073b3e0: call     0x140594bd0                                   ; FUN_140594bd0 (28B)
  00014073b3e5: lea      rcx, [rbp - 0x49]                           
  00014073b3e9: call     0x1405941e0                                   ; FUN_1405941e0 (112B)
  00014073b3ee: test     al, al                                      
  00014073b3f0: je       0x14073bf3b                                 
