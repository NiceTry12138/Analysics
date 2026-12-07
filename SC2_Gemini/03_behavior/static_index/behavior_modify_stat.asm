
=== FUN_140824670 @ 0x140824670 [0x140824670..0x1408253c2, total=3410B, showing=2048B] ===
  000140824670: mov      qword ptr [rsp + 0x10], rdx                 
  000140824675: push     rbp                                         
  000140824676: push     rbx                                         
  000140824677: push     rsi                                         
  000140824678: push     rdi                                         
  000140824679: push     r12                                         
  00014082467b: push     r13                                         
  00014082467d: push     r14                                         
  00014082467f: push     r15                                         
  000140824681: lea      rbp, [rsp - 0x68]                           
  000140824686: sub      rsp, 0x168                                  
  00014082468d: mov      rax, qword ptr [rcx + 0x60]                 
  000140824691: lea      r14, [rcx + 0x60]                           
  000140824695: mov      r15, rdx                                    
  000140824698: mov      qword ptr [rsp + 0x30], rax                 
  00014082469d: mov      r13, rcx                                    
  0001408246a0: mov      byte ptr [rbp + 0xb0], 0x10                 
  0001408246a7: lea      rdx, [rbp + 0xb0]                           
  0001408246ae: lea      rcx, [rsp + 0x30]                           
  0001408246b3: call     0x142385450                                 
  0001408246b8: movsxd   rax, dword ptr [r15]                        
  0001408246bb: movabs   rcx, 0x8000000000000000                     
  0001408246c5: movabs   r12, 0x7ffffffffffffff                      
  0001408246cf: cmp      eax, 0x29                                   
  0001408246d2: ja       0x14082470f                                 
  0001408246d4: lea      rdx, [rip - 0x8246db]                         ; 0x140000000 
  0001408246db: movzx    eax, byte ptr [rdx + rax + 0x825398]        
  0001408246e3: mov      ecx, dword ptr [rdx + rax*4 + 0x825364]     
  0001408246ea: add      rcx, rdx                                    
  0001408246ed: jmp      rcx                                         
  0001408246ef: mov      rax, qword ptr [r14]                        
  0001408246f2: shl      rax, 5                                      
  0001408246f6: mov      ecx, dword ptr [rax + 0x278]                
  0001408246fc: cmp      ecx, -1                                     
  0001408246ff: je       0x140824705                                 
  000140824701: mov      dword ptr [r15 + 8], ecx                    
  000140824705: movabs   rcx, 0x8000000000000000                     
  00014082470f: xor      r14d, r14d                                  
  000140824712: lea      rsi, [r13 + 0xb0]                           
  000140824719: mov      edi, r14d                                   
  00014082471c: nop      dword ptr [rax]                             
  000140824720: cmp      word ptr [rsi], r14w                        
  000140824724: je       0x140824807                                 
  00014082472a: mov      qword ptr [rbp + 0xb0], rcx                 
  000140824731: lea      rdx, [rbp + 0xc0]                           
  000140824738: lea      rcx, [r13 + 0x60]                           
  00014082473c: mov      byte ptr [rbp + 0xb8], dil                  
  000140824743: call     0x1423852e0                                   ; FUN_1423852e0 (59B)
  000140824748: xor      r9d, r9d                                    
  00014082474b: lea      r8, [rbp + 0xb8]                            
  000140824752: lea      rdx, [rbp + 0xc0]                           
  000140824759: lea      rcx, [rbp + 0xb0]                           
  000140824760: call     0x1423853c0                                   ; FUN_1423853c0 (132B)
  000140824765: mov      edx, 4                                      
  00014082476a: lea      rcx, [rbp + 0xb0]                           
  000140824771: call     0x1423852a0                                 
  000140824776: mov      rcx, qword ptr [rbp + 0xb0]                 
  00014082477d: test     al, al                                      
  00014082477f: movabs   rax, 0x8000000000000000                     
  000140824789: cmove    rcx, rax                                    
  00014082478d: movabs   rax, 0x7ffffffffffffff                      
  000140824797: mov      qword ptr [rbp + 0xb0], rcx                 
  00014082479e: test     rax, rcx                                    
  0001408247a1: je       0x140824807                                 
  0001408247a3: mov      rax, qword ptr [r13]                        
  0001408247a7: lea      rdx, [rbp + 0xc8]                           
  0001408247ae: movzx    r8d, byte ptr [rbp + 0xb8]                  
  0001408247b6: xor      r9d, r9d                                    
  0001408247b9: movzx    ebx, word ptr [rsi]                         
  0001408247bc: mov      rcx, r13                                    
  0001408247bf: call     qword ptr [rax + 0x138]                     
  0001408247c5: mov      rcx, qword ptr [rbp + 0xb0]                 
  0001408247cc: mov      r9d, ebx                                    
  0001408247cf: mov      r8, rcx                                     
  0001408247d2: mov      dword ptr [rsp + 0x28], r14d                
  0001408247d7: shl      rcx, 5                                      
  0001408247db: shr      r8, 0x3b                                    
  0001408247df: mov      qword ptr [rsp + 0x20], r15                 
  0001408247e4: mov      rdx, qword ptr [rcx + 0x18]                 
  0001408247e8: mov      rcx, r13                                    
  0001408247eb: mov      rdx, qword ptr [rdx + r8*8]                 
  0001408247ef: mov      r8, rax                                     
  0001408247f2: add      rdx, 0x58                                   
  0001408247f6: call     0x1405b84a0                                   ; FUN_1405b84a0 (3700B)
  0001408247fb: lea      rcx, [rbp + 0xc8]                           
  000140824802: call     0x1407148b0                                 
  000140824807: inc      edi                                         
  000140824809: add      rsi, 2                                      
  00014082480d: movabs   rcx, 0x8000000000000000                     
  000140824817: cmp      edi, 0x11                                   
  00014082481a: jb       0x140824720                                 
  000140824820: add      rsp, 0x168                                  
  000140824827: pop      r15                                         
  000140824829: pop      r14                                         
  00014082482b: pop      r13                                         
  00014082482d: pop      r12                                         
  00014082482f: pop      rdi                                         
  000140824830: pop      rsi                                         
  000140824831: pop      rbx                                         
  000140824832: pop      rbp                                         
  000140824833: ret                                                  
  000140824834: cmp      word ptr [r13 + 0xd2], 0                    
  00014082483d: je       0x140824705                                 
  000140824843: mov      eax, dword ptr [r13 + 0x98]                 
  00014082484a: xor      edi, edi                                    
  00014082484c: xor      ebx, ebx                                    
  00014082484e: mov      dword ptr [rbp + 0xb0], edi                 
  000140824854: xor      esi, esi                                    
  000140824856: xor      r14d, r14d                                  
  000140824859: test     eax, eax                                    
  00014082485b: je       0x140824941                                 
  000140824861: xor      r15d, r15d                                  
  000140824864: mov      qword ptr [rbp + 0xc8], rax                 
  00014082486b: nop      dword ptr [rax + rax]                       
  000140824870: mov      r12, qword ptr [r13 + 0xa8]                 
  000140824877: add      r12, r15                                    
  00014082487a: cmp      byte ptr [r12 + 0x2f], 0                    
  000140824880: jne      0x140824928                                 
  000140824886: movabs   rax, 0x8000000000000000                     
  000140824890: lea      rdx, [rsp + 0x38]                           
  000140824895: lea      rcx, [r13 + 0x60]                           
  000140824899: mov      qword ptr [rbp + 0xc0], rax                 
  0001408248a0: call     0x1423852e0                                   ; FUN_1423852e0 (59B)
  0001408248a5: lea      r8, [r12 + 0x2c]                            
  0001408248aa: xor      r9d, r9d                                    
  0001408248ad: lea      rdx, [rsp + 0x38]                           
  0001408248b2: lea      rcx, [rbp + 0xc0]                           
  0001408248b9: call     0x1423853c0                                   ; FUN_1423853c0 (132B)
  0001408248be: mov      edx, 4                                      
  0001408248c3: lea      rcx, [rbp + 0xc0]                           
  0001408248ca: call     0x1423852a0                                 
  0001408248cf: mov      rcx, qword ptr [rbp + 0xc0]                 
  0001408248d6: test     al, al                                      
  0001408248d8: movabs   rax, 0x8000000000000000                     
  0001408248e2: cmove    rcx, rax                                    
  0001408248e6: movabs   rax, 0x7ffffffffffffff                      
  0001408248f0: mov      qword ptr [rbp + 0xc0], rcx                 
  0001408248f7: test     rax, rcx                                    
  0001408248fa: je       0x140824928                                 
  0001408248fc: cmp      ebx, dword ptr [r12 + 0x18]                 
  000140824901: lea      rax, [rbp + 0xb0]                           
  000140824908: cmovl    ebx, dword ptr [r12 + 0x18]                 
  00014082490e: add      esi, dword ptr [r12 + 0x24]                 
  000140824913: cmp      edi, dword ptr [r12]                        
  000140824917: cmovl    rax, r12                                    
  00014082491b: add      r14d, dword ptr [r12 + 0x28]                
  000140824920: mov      edi, dword ptr [rax]                        
  000140824922: mov      dword ptr [rbp + 0xb0], edi                 
  000140824928: add      r15, 0x30                                   
  00014082492c: sub      qword ptr [rbp + 0xc8], 1                   
  000140824934: jne      0x140824870                                 
  00014082493a: mov      r15, qword ptr [rbp + 0xb8]                 
  000140824941: mov      rcx, qword ptr [rsp + 0x30]                 
  000140824946: cmp      edi, ebx                                    
  000140824948: cmovl    edi, ebx                                    
  00014082494b: shl      rcx, 5                                      
  00014082494f: cmp      dword ptr [rcx + 0x178], 0                  
  000140824956: jne      0x140824963                                 
  000140824958: cmp      byte ptr [r15 + 0x14], 0                    
  00014082495d: jne      0x140824963                                 
  00014082495f: xor      dl, dl                                      
  000140824961: jmp      0x140824965                                 
  000140824963: mov      dl, 1                                       
  000140824965: test     edi, edi                                    
  000140824967: jg       0x140824971                                 
  000140824969: test     dl, dl                                      
  00014082496b: jne      0x140824705                                 
  000140824971: mov      eax, dword ptr [rcx + 0x1b0]                
  000140824977: shr      eax, 2                                      
  00014082497a: test     al, 1                                       
  00014082497c: jne      0x140824984                                 
  00014082497e: mov      eax, edi                                    
  000140824980: sub      eax, ebx                                    
  000140824982: mov      ebx, eax                                    
  000140824984: test     dl, dl                                      
  000140824986: je       0x1408249a5                                 
  000140824988: mov      dword ptr [r15 + 8], ebx                    
  00014082498c: xor      al, al                                      
  00014082498e: mov      dword ptr [r15 + 0xc], edi                  
  000140824992: mov      edx, dword ptr [rcx + 0x178]                
  000140824998: mov      dword ptr [r15 + 0x10], edx                 
  00014082499c: mov      byte ptr [r15 + 0x15], al                   
  0001408249a0: jmp      0x140824705                                 
  0001408249a5: mov      dword ptr [r15 + 8], esi                    
  0001408249a9: mov      al, 1                                       
  0001408249ab: mov      dword ptr [r15 + 0xc], r14d                 
  0001408249af: mov      edx, dword ptr [rcx + 0x17c]                
  0001408249b5: mov      dword ptr [r15 + 0x10], edx                 
  0001408249b9: mov      byte ptr [r15 + 0x15], al                   
  0001408249bd: jmp      0x140824705                                 
  0001408249c2: mov      eax, dword ptr [r13 + 0x98]                 
  0001408249c9: test     eax, eax                                    
  0001408249cb: je       0x140824705                                 
  0001408249d1: xor      edx, edx                                    
  0001408249d3: mov      r8d, eax                                    
  0001408249d6: nop      word ptr [rax + rax]                        
  0001408249e0: mov      rax, qword ptr [r13 + 0xa8]                 
  0001408249e7: cmp      byte ptr [rdx + rax + 0x2f], 0              
  0001408249ec: jne      0x140824a03                                 
  0001408249ee: movzx    ecx, byte ptr [rdx + rax + 0x2d]            
  0001408249f3: cmp      cl, 0x10                                    
  0001408249f6: je       0x140824a03                                 
  0001408249f8: mov      eax, 1                                      
  0001408249fd: shl      eax, cl                                     
  0001408249ff: or       dword ptr [r15 + 8], eax                    
  000140824a03: add      rdx, 0x30                                   
  000140824a07: sub      r8, 1                                       
  000140824a0b: jne      0x1408249e0                                 
  000140824a0d: jmp      0x140824705                                 
  000140824a12: mov      r12d, dword ptr [r13 + 0x98]                
  000140824a19: xor      esi, esi                                    
  000140824a1b: mov      dword ptr [rbp + 0xc0], r12d                
  000140824a22: mov      dword ptr [rbp + 0xb8], esi                 
  000140824a28: test     r12d, r12d                                  
  000140824a2b: je       0x140824705                                 
  000140824a31: xor      edi, edi                                    
  000140824a33: mov      qword ptr [rsp + 0x50], rdi                 
  000140824a38: nop      dword ptr [rax + rax]                       
  000140824a40: mov      rcx, qword ptr [r13 + 0xa8]                 
  000140824a47: cmp      byte ptr [rdi + rcx + 0x2f], 0              
  000140824a4c: jne      0x140824c67                                 
  000140824a52: cmp      dword ptr [rdi + rcx], 0                    
  000140824a56: jle      0x140824c67                                 
  000140824a5c: mov      rax, qword ptr [r14]                        
  000140824a5f: lea      rdx, [rcx + 0x2c]                           
  000140824a63: lea      rbx, [rsi + rsi*2]                          
  000140824a67: mov      qword ptr [rsp + 0x48], rax                 
  000140824a6c: shl      rbx, 4                                      
  000140824a70: lea      rcx, [rsp + 0x48]                           
  000140824a75: add      rdx, rbx                                    
  000140824a78: call     0x142385450                                 
  000140824a7d: movabs   rax, 0x7ffffffffffffff                      
  000140824a87: test     qword ptr [rsp + 0x48], rax                 
  000140824a8c: je       0x140824c67                                 
  000140824a92: mov      rax, qword ptr [r14]                        
  000140824a95: add      rbx, qword ptr [r13 + 0xa8]                 
  000140824a9c: mov      rdx, rax                                    
  000140824a9f: shr      rdx, 0x3b                                   
  000140824aa3: shl      rax, 5                                      
  000140824aa7: lea      r8, [rbx + 8]                               
  000140824aab: mov      rcx, qword ptr [rax + 0x18]                 
  000140824aaf: mov      rcx, qword ptr [rcx + rdx*8]                
  000140824ab3: lea      rdx, [rbp + 0xc8]                           
  000140824aba: add      rcx, 0x38                                   
  000140824abe: call     0x1405b4cc0                                   ; FUN_1405b4cc0 (99B)
  000140824ac3: cmp      dword ptr [rax], 1                          
  000140824ac6: jl       0x140824af5                                 
  000140824ac8: mov      rax, qword ptr [r14]                        
  000140824acb: lea      r8, [rbx + 8]                               
  000140824acf: mov      rdx, rax                                    
  000140824ad2: shl      rax, 5                                      
  000140824ad6: shr      rdx, 0x3b                                   
  000140824ada: mov      rcx, qword ptr [rax + 0x18]                 
  000140824ade: mov      rcx, qword ptr [rcx + rdx*8]                
  000140824ae2: lea      rdx, [rsp + 0x40]                           
  000140824ae7: add      rcx, 0x38                                   
  000140824aeb: call     0x1405b4cc0                                   ; FUN_1405b4cc0 (99B)
  000140824af0: mov      r9d, dword ptr [rax]                        
  000140824af3: jmp      0x140824b03                                 
  000140824af5: mov      dword ptr [rsp + 0x44], 1                   
  000140824afd: mov      r9d, 1                                      
  000140824b03: mov      rax, qword ptr [rsp + 0x48]                 
  000140824b08: mov      r8, rax                                     
  000140824b0b: shr      rax, 0x3b                                   
  000140824b0f: shl      r8, 5                                       
  000140824b13: mov      qword ptr [rsp + 0x58], r8                  
  000140824b18: mov      rcx, qword ptr [r8 + 0x18]                  
  000140824b1c: mov      rdx, qword ptr [rcx + rax*8]                
  000140824b20: movsxd   rcx, r9d                                    
  000140824b23: movsxd   rax, dword ptr [rdx + 0x30]                 
  000140824b27: shl      rax, 0xc                                    
  000140824b2b: cqo                                                  
  000140824b2d: idiv     rcx                                         
  000140824b30: test     eax, eax                                    
  000140824b32: je       0x140824c67                                 
  000140824b38: mov      rcx, qword ptr [r13 + 0xa8]                 
  000140824b3f: mov      ebx, dword ptr [rdi + rcx + 0x18]           
  000140824b43: mov      edx, dword ptr [rdi + rcx + 0x1c]           
  000140824b47: mov      ecx, ebx                                    
  000140824b49: mov      dword ptr [rbp + 0xb0], ebx                 
  000140824b4f: cmp      edx, ebx                                    
  000140824b51: jg       0x140824b55                                 
  000140824b53: sub      ecx, edx                                    
  000140824b55: xor      r14d, r14d                                  
  000140824b58: cmp      edx, ebx                                    
  000140824b5a: setle    r14b                                        
  000140824b5e: cmp      eax, ecx                                    
  000140824b60: jg       0x140824b6b                                 
  000140824b62: inc      r14d                                        
  000140824b65: sub      ecx, eax                                    
  000140824b67: cmp      ecx, eax                                    
  000140824b69: jge      0x140824b62                                 
  000140824b6b: mov      eax, dword ptr [r8 + 0x230]                 
  000140824b72: test     eax, eax                                    
  000140824b74: je       0x140824c63                                 
  000140824b7a: mov      rbx, qword ptr [rsp + 0x50]                 
  000140824b7f: xor      edi, edi                                    
  000140824b81: mov      qword ptr [rsp + 0x60], rdi                 
  000140824b86: mov      esi, eax                                    
  000140824b88: mov      qword ptr [rsp + 0x38], rax                 
  000140824b8d: nop      dword ptr [rax]                             
  000140824b90: mov      r12, qword ptr [r8 + 0x240]                 
  000140824b97: add      r12, rdi                                    
  000140824b9a: cmp      qword ptr [r12], 0                          
  000140824b9f: je       0x140824c00                                 
  000140824ba1: mov      rcx, r12                                    
  000140824ba4: call     0x1401fcfc0                                   ; FUN_1401fcfc0 (54B)
  000140824ba9: test     rax, rax                                    
  000140824bac: je       0x140824bfb                                 
  000140824bae: mov      rax, qword ptr [r13 + 0xa8]                 
  000140824bb5: lea      rcx, [r15 + 8]                              
  000140824bb9: mov      edx, dword ptr [r15 + 8]                    
  000140824bbd: xor      r9d, r9d                                    
  000140824bc0: xor      r8d, r8d                                    
  000140824bc3: mov      dword ptr [rsp + 0x20], 1                   
  000140824bcb: movzx    esi, byte ptr [rbx + rax + 0x2d]            
  000140824bd0: call     0x140822270                                   ; FUN_140822270 (53B)
  000140824bd5: mov      edx, dword ptr [r15 + 8]                    
  000140824bd9: mov      rax, qword ptr [r12]                        
  000140824bdd: mov      rdi, qword ptr [rsp + 0x60]                 
  000140824be2: shl      rdx, 4                                      
  000140824be6: add      rdx, qword ptr [r15 + 0x18]                 
  000140824bea: mov      qword ptr [rdx - 0x10], rax                 
  000140824bee: mov      byte ptr [rdx - 8], sil                     
  000140824bf2: mov      rsi, qword ptr [rsp + 0x38]                 
  000140824bf7: mov      dword ptr [rdx - 4], r14d                   
  000140824bfb: mov      r8, qword ptr [rsp + 0x58]                  
  000140824c00: add      rdi, 8                                      
  000140824c04: sub      rsi, 1                                      
  000140824c08: mov      qword ptr [rsp + 0x60], rdi                 
  000140824c0d: mov      qword ptr [rsp + 0x38], rsi                 
  000140824c12: jne      0x140824b90                                 
  000140824c18: mov      eax, dword ptr [r8 + 0x230]                 
  000140824c1f: mov      ebx, dword ptr [rbp + 0xb0]                 
  000140824c25: mov      rdi, qword ptr [rsp + 0x50]                 
  000140824c2a: mov      esi, dword ptr [rbp + 0xb8]                 
  000140824c30: mov      r12d, dword ptr [rbp + 0xc0]                
  000140824c37: test     eax, eax                                    
  000140824c39: je       0x140824c63                                 
  000140824c3b: test     r14d, r14d                                  
  000140824c3e: lea      r14, [r13 + 0x60]                           
  000140824c42: je       0x140824c67                                 
  000140824c44: cmp      dword ptr [r15 + 0x20], ebx                 
  000140824c48: lea      rcx, [r15 + 0x20]                           
  000140824c4c: lea      rax, [rbp + 0xb8]                           
  000140824c53: mov      dword ptr [rbp + 0xb8], ebx                 
  000140824c59: cmovge   rax, rcx                                    
  000140824c5d: mov      eax, dword ptr [rax]                        
  000140824c5f: mov      dword ptr [rcx], eax                        
  000140824c61: jmp      0x140824c67                                 
  000140824c63: lea      r14, [r13 + 0x60]                           
  000140824c67: inc      esi                                         
  000140824c69: add      rdi, 0x30                                   
  000140824c6d: mov      dword ptr [rbp + 0xb8], esi                 
  000140824c73: mov      qword ptr [rsp + 0x50], rdi                 
  000140824c78: cmp      esi, r12d                                   
  000140824c7b: jb       0x140824a40                                 
  000140824c81: jmp      0x140824705                                 
  000140824c86: xor      ebx, ebx                                    
  000140824c88: lea      rcx, [rbp - 0x50]                           
  000140824c8c: xorps    xmm0, xmm0                                  
  000140824c8f: mov      dword ptr [rsp + 0x68], ebx                 
  000140824c93: xorps    xmm1, xmm1                                  
  000140824c96: mov      qword ptr [rbp - 0x74], rbx                 
  000140824c9a: mov      qword ptr [rbp - 0x6c], rbx                 
  000140824c9e: xor      edi, edi                                    
  000140824ca0: movups   xmmword ptr [rsp + 0x6c], xmm0              
  000140824ca5: movups   xmmword ptr [rsp + 0x7c], xmm1              
  000140824caa: call     0x1404fe6c0                                   ; FUN_1404fe6c0 (142B)
  000140824caf: mov      rdx, qword ptr [rsp + 0x30]                 
  000140824cb4: lea      rcx, [rbp - 0x50]                           
  000140824cb8: xorps    xmm0, xmm0                                  
  000140824cbb: shl      rdx, 5                                      
  000140824cbf: xor      r12d, r12d                                  
  000140824cc2: movdqa   xmmword ptr [rbp + 0x30], xmm0              
  000140824cc7: add      rdx, 0xc0                                   
  000140824cce: mov      qword ptr [rbp + 0x28], r12                 
  000140824cd2: mov      qword ptr [rbp + 0x40], r12                 
  000140824cd6: mov      word ptr [rbp + 0x48], 0x1010               
  000140824cdc: mov      byte ptr [rbp + 0x4a], 0x3f                 
  000140824ce0: movdqa   xmmword ptr [rbp + 0x50], xmm0              
  000140824ce5: call     0x14023b790                                   ; FUN_14023b790 (228B)
  000140824cea: mov      rcx, qword ptr [r13 + 0x28]                 
  000140824cee: lea      rdx, [rsp + 0x68]                           
  000140824cf3: mov      qword ptr [rbp + 0x38], rcx                 
  000140824cf7: mov      qword ptr [rbp + 0x40], r13                 
  000140824cfb: movzx    eax, byte ptr [rcx + 0x44]                  
  000140824cff: mov      byte ptr [rbp + 0x48], al                   
  000140824d02: movzx    eax, byte ptr [rcx + 0x44]                  
  000140824d06: lea      rcx, [rbp - 0x50]                           
  000140824d0a: mov      byte ptr [rbp + 0x49], al                   
  000140824d0d: call     0x140769a20                                   ; FUN_140769a20 (3050B)
  000140824d12: mov      eax, dword ptr [r13 + 0x98]                 
  000140824d19: mov      esi, dword ptr [rsp + 0x74]                 
  000140824d1d: mov      r14d, dword ptr [rbp - 0x7c]                
  000140824d21: mov      dword ptr [rbp + 0xc0], esi                 
  000140824d27: mov      dword ptr [rbp + 0xc8], r14d                
  000140824d2e: test     eax, eax                                    
  000140824d30: je       0x140824d79                                 
  000140824d32: mov      edx, r12d                                   
  000140824d35: mov      r9d, eax                                    
  000140824d38: nop      dword ptr [rax + rax]                       
  000140824d40: mov      rax, qword ptr [r13 + 0xa8]                 
  000140824d47: mov      r8d, ebx                                    
  000140824d4a: cmp      byte ptr [rdx + rax + 0x2f], r12b           
  000140824d4f: jne      0x140824d6f                                 
  000140824d51: mov      ecx, dword ptr [rdx + rax + 0x18]           
  000140824d55: mov      ebx, dword ptr [rdx + rax + 0x1c]           
  000140824d59: mov      eax, dword ptr [rdx + rax + 0x24]           
  000140824d5d: add      dword ptr [r15 + 0x18], eax                 
  000140824d61: cmp      edi, ecx                                    
  000140824d63: cmovge   ecx, edi                                    
  000140824d66: cmp      r8d, ebx                                    
  000140824d69: mov      edi, ecx                                    
  000140824d6b: cmovle   ebx, r8d                                    
  000140824d6f: add      rdx, 0x30                                   
  000140824d73: sub      r9, 1                                       
  000140824d77: jne      0x140824d40                                 
  000140824d79: mov      rcx, qword ptr [r13 + 0x28]                 
  000140824d7d: lea      rdx, [rbp + 0xb0]                           
  000140824d84: call     0x1407460a0                                   ; FUN_1407460a0 (81B)
  000140824d89: mov      rcx, qword ptr [rsp + 0x30]                 
  000140824d8e: mov      r14d, r12d                                  
  000140824d91: shl      rcx, 5                                      
  000140824d95: mov      esi, 0x1f8                                  
  000140824d9a: movsxd   r15, dword ptr [rcx + 0x1e8]                
  000140824da1: movsxd   rcx, dword ptr [rax]                        
  000140824da4: imul     r15, rcx                                    
  000140824da8: sar      r15, 0xc                                    
  000140824dac: nop      dword ptr [rax]                             
  000140824db0: mov      rcx, qword ptr [r13 + 0x28]                 
  000140824db4: lea      rdx, [rsp + 0x44]                           
  000140824db9: mov      r8d, r14d                                   
  000140824dbc: call     0x1407464c0                                   ; FUN_1407464c0 (131B)
  000140824dc1: mov      rcx, qword ptr [rsp + 0x30]                 
  000140824dc6: lea      rdx, [rsp + 0x40]                           
  000140824dcb: shl      rcx, 5                                      
  000140824dcf: mov      r8d, r14d                                   
  000140824dd2: movsxd   r12, dword ptr [rcx + rsi - 0xc]            
  000140824dd7: movsxd   rcx, dword ptr [rax]                        
  000140824dda: imul     r12, rcx                                    
  000140824dde: mov      rcx, qword ptr [r13 + 0x28]                 
  000140824de2: sar      r12, 0xc                                    
  000140824de6: call     0x140744e10                                   ; FUN_140744e10 (83B)
  000140824deb: mov      rcx, rax                                    
  000140824dee: lea      rsi, [rsi + 4]                              
  000140824df2: mov      rax, qword ptr [rsp + 0x30]                 
  000140824df7: inc      r14d                                        
  000140824dfa: mov      rdx, rax                                    
  000140824dfd: shl      rdx, 5                                      
  000140824e01: movsxd   r8, dword ptr [rdx + rsi - 4]               
  000140824e06: movsxd   rdx, dword ptr [rcx]                        
  000140824e09: imul     rdx, r8                                     
  000140824e0d: sar      rdx, 0xc                                    
  000140824e11: add      edx, r15d                                   
  000140824e14: add      edx, r12d                                   
  000140824e17: mov      dword ptr [rbp + 0xb0], edx                 
  000140824e1d: mov      r15d, edx                                   
  000140824e20: cmp      r14d, 3                                     
  000140824e24: jb       0x140824db0                                 
  000140824e26: shl      rax, 5                                      
  000140824e2a: lea      r10, [rax + 0x20c]                          
  000140824e31: mov      ecx, dword ptr [r10]                        
  000140824e34: lea      r8, [rax + 0x210]                           
  000140824e3b: cmp      ecx, 0xffff0000                             
  000140824e41: je       0x140824e5d                                 
  000140824e43: mov      eax, dword ptr [r8]                         
  000140824e46: cmp      eax, 0xffff0000                             
  000140824e4b: je       0x140824e90                                 
  000140824e4d: cmp      edx, ecx                                    
  000140824e4f: jl       0x140824e58                                 
  000140824e51: cmp      eax, edx                                    
  000140824e53: mov      ecx, edx                                    
  000140824e55: cmovl    ecx, eax                                    
  000140824e58: mov      r8d, ecx                                    
  000140824e5b: jmp      0x140824ea0                                 
  000140824e5d: mov      r9d, dword ptr [r8]                         
  000140824e60: cmp      r9d, 0xffff0000                             
  000140824e67: je       0x140824e79                                 
  000140824e69: cmp      edx, r9d                                    

=== 0x350 [no .pdata, showing=256B] ===
  <unmapped>
