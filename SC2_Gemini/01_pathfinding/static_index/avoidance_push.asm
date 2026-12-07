
=== FUN_14072f210 @ 0x14072f210 [0x14072f210..0x14072f6f8, total=1256B, showing=1256B] ===
  00014072f210: mov      qword ptr [rsp + 0x20], r9                  
  00014072f215: mov      qword ptr [rsp + 8], rcx                    
  00014072f21a: push     rbp                                         
  00014072f21b: push     rbx                                         
  00014072f21c: push     rsi                                         
  00014072f21d: push     rdi                                         
  00014072f21e: push     r12                                         
  00014072f220: push     r13                                         
  00014072f222: push     r14                                         
  00014072f224: push     r15                                         
  00014072f226: mov      rbp, rsp                                    
  00014072f229: sub      rsp, 0x38                                   
  00014072f22d: mov      r13, qword ptr [rbp + 0x68]                 
  00014072f231: mov      r12, rcx                                    
  00014072f234: xor      ecx, ecx                                    
  00014072f236: movsxd   rsi, r8d                                    
  00014072f239: mov      eax, ecx                                    
  00014072f23b: mov      qword ptr [rbp + 0x50], rcx                 
  00014072f23f: mov      rdi, rdx                                    
  00014072f242: mov      qword ptr [rbp + 0x68], rcx                 
  00014072f246: mov      qword ptr [r13], rcx                        
  00014072f24a: lea      r8, [rip - 0x72f251]                          ; 0x140000000 
  00014072f251: mov      eax, dword ptr [rip + 0x3860249]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014072f257: add      rdx, 0x110                                  
  00014072f25e: mov      rbx, r9                                     
  00014072f261: cmp      eax, 0xf                                    
  00014072f264: ja       0x14072f338                                 
  00014072f26a: mov      ecx, dword ptr [r8 + rax*4 + 0x72f678]      
  00014072f272: add      rcx, r8                                     
  00014072f275: jmp      rcx                                         
  00014072f277: lea      rcx, [rbp + 0x68]                           
  00014072f27b: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014072f331: lea      r8, [rip - 0x72f338]                          ; 0x140000000 
  00014072f338: mov      r14d, dword ptr [rbp + 0x68]                
  00014072f33c: lea      rdx, [r12 + 0x110]                          
  00014072f344: mov      r15d, dword ptr [rbp + 0x6c]                
  00014072f348: xor      eax, eax                                    
  00014072f34a: add      r14d, dword ptr [rdi + 0x7c]                
  00014072f34e: add      r15d, dword ptr [rdi + 0x80]                
  00014072f355: mov      qword ptr [rbp + 0x50], rax                 
  00014072f359: mov      eax, dword ptr [rip + 0x3860141]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014072f35f: cmp      eax, 0xf                                    
  00014072f362: ja       0x14072f42f                                 
  00014072f368: mov      ecx, dword ptr [r8 + rax*4 + 0x72f6b8]      
  00014072f370: add      rcx, r8                                     
  00014072f373: jmp      rcx                                         
  00014072f375: lea      rcx, [rbp + 0x50]                           
  00014072f379: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014072f42f: movsxd   r12, dword ptr [rbx]                        
  00014072f432: lea      rdx, [rbp + 0x50]                           
  00014072f436: mov      eax, r14d                                   
  00014072f439: mov      ecx, r15d                                   
  00014072f43c: sub      eax, dword ptr [rbp + 0x50]                 
  00014072f43f: sub      ecx, dword ptr [rbp + 0x54]                 
  00014072f442: mov      dword ptr [rbp + 0x68], eax                 
  00014072f445: cdqe                                                 
  00014072f447: imul     r12, rax                                    
  00014072f44b: movsxd   rax, dword ptr [rbx + 4]                    
  00014072f44f: mov      dword ptr [rbp + 0x58], ecx                 
  00014072f452: movsxd   rcx, ecx                                    
  00014072f455: imul     rax, rcx                                    
  00014072f459: mov      rcx, qword ptr [rbp + 0x48]                 
  00014072f45d: sar      rax, 0xc                                    
  00014072f461: sar      r12, 0xc                                    
  00014072f465: add      r12d, eax                                   
  00014072f468: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014072f46d: lea      rdx, [rbp - 0x18]                           
  00014072f471: mov      rcx, rdi                                    
  00014072f474: mov      ebx, dword ptr [rax]                        
  00014072f476: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014072f47b: mov      edi, dword ptr [rax]                        
  00014072f47d: add      edi, 0xffffff00                             
  00014072f483: add      edi, ebx                                    
  00014072f485: test     r12d, r12d                                  
  00014072f488: jle      0x14072f664                                 
  00014072f48e: mov      eax, esi                                    
  00014072f490: shl      eax, 4                                      
  00014072f493: add      eax, edi                                    
  00014072f495: cmp      r12d, eax                                   
  00014072f498: jg       0x14072f664                                 
  00014072f49e: movsxd   rax, dword ptr [rbp + 0x58]                 
  00014072f4a2: movsxd   rbx, dword ptr [rbp + 0x68]                 
  00014072f4a6: mov      r9, rax                                     
  00014072f4a9: imul     r9, rax                                     
  00014072f4ad: mov      r10, rax                                    
  00014072f4b0: mov      r11, rbx                                    
  00014072f4b3: mov      rax, rbx                                    
  00014072f4b6: imul     rax, rbx                                    
  00014072f4ba: add      r9, rax                                     
  00014072f4bd: je       0x14072f664                                 
  00014072f4c3: mov      rax, qword ptr [rbp + 0x48]                 
  00014072f4c7: mov      edx, dword ptr [rax + 0xc8]                 
  00014072f4cd: mov      ecx, edx                                    
  00014072f4cf: mov      r8d, dword ptr [rax + 0xcc]                 
  00014072f4d6: lea      rax, [rip - 0x72f4dd]                         ; 0x140000000 
  00014072f4dd: shr      ecx, 0xc                                    
  00014072f4e0: add      ecx, edx                                    
  00014072f4e2: and      ecx, 0xfff                                  
  00014072f4e8: xor      r8d, dword ptr [rax + rcx*4 + 0x3eab1f0]    
  00014072f4f0: mov      eax, r8d                                    
  00014072f4f3: mov      ecx, r8d                                    
  00014072f4f6: shr      eax, 0xc                                    
  00014072f4f9: sub      ecx, eax                                    
  00014072f4fb: not      ecx                                         
  00014072f4fd: mov      eax, ecx                                    
  00014072f4ff: lea      rcx, [rip - 0x72f506]                         ; 0x140000000 
  00014072f506: and      eax, 0xfff                                  
  00014072f50b: mov      ecx, dword ptr [rcx + rax*4 + 0x3eab1f0]    
  00014072f512: mov      eax, r8d                                    
  00014072f515: add      ecx, edx                                    
  00014072f517: xor      eax, ecx                                    
  00014072f519: and      eax, 0x55555555                             
  00014072f51e: xor      eax, ecx                                    
  00014072f520: sub      eax, r14d                                   
  00014072f523: mov      r14d, dword ptr [rbp + 0x58]                
  00014072f527: mov      dword ptr [rbp + 0x48], eax                 
  00014072f52a: mov      eax, r8d                                    
  00014072f52d: xor      eax, ecx                                    
  00014072f52f: and      eax, 0x55555555                             
  00014072f534: xor      eax, r8d                                    
  00014072f537: sub      eax, r15d                                   
  00014072f53a: movsxd   r15, edi                                    
  00014072f53d: imul     r15, r15                                    
  00014072f541: mov      dword ptr [rbp + 0x50], eax                 
  00014072f544: cmp      r9, r15                                     
  00014072f547: jbe      0x14072f585                                 
  00014072f549: movsxd   r8, dword ptr [rbp + 0x48]                  
  00014072f54d: add      eax, r14d                                   
  00014072f550: movsxd   rdx, eax                                    
  00014072f553: imul     rdx, rdx                                    
  00014072f557: lea      eax, [r8 + rbx]                             
  00014072f55b: movsxd   rcx, eax                                    
  00014072f55e: imul     rcx, rcx                                    
  00014072f562: add      rcx, rdx                                    
  00014072f565: cmp      r9, rcx                                     
  00014072f568: jbe      0x14072f585                                 
  00014072f56a: movsxd   rcx, dword ptr [rbp + 0x50]                 
  00014072f56e: mov      rax, r8                                     
  00014072f571: imul     rcx, rcx                                    
  00014072f575: imul     rax, rax                                    
  00014072f579: add      rcx, rax                                    
  00014072f57c: cmp      r15, rcx                                    
  00014072f57f: jb       0x14072f664                                 
  00014072f585: mov      rax, qword ptr [rbp + 0x60]                 
  00014072f589: movsxd   rcx, dword ptr [rax]                        
  00014072f58c: movsxd   r9, dword ptr [rax + 4]                     
  00014072f590: mov      r8, rcx                                     
  00014072f593: mov      eax, ecx                                    
  00014072f595: mov      dword ptr [rbp + 0x48], r9d                 
  00014072f599: neg      eax                                         
  00014072f59b: mov      rdx, r9                                     
  00014072f59e: mov      dword ptr [rbp + 0x4c], eax                 
  00014072f5a1: mov      rax, r9                                     
  00014072f5a4: mov      rbx, qword ptr [rbp + 0x48]                 
  00014072f5a8: imul     rax, r11                                    
  00014072f5ac: imul     rcx, r10                                    
  00014072f5b0: mov      qword ptr [rbp + 0x48], rbx                 
  00014072f5b4: cmp      rcx, rax                                    
  00014072f5b7: jns      0x14072f5d1                                 
  00014072f5b9: neg      r9d                                         
  00014072f5bc: shr      rbx, 0x20                                   
  00014072f5c0: neg      ebx                                         
  00014072f5c2: mov      dword ptr [rbp + 0x48], r9d                 
  00014072f5c6: mov      dword ptr [rbp + 0x4c], ebx                 
  00014072f5c9: mov      rbx, qword ptr [rbp + 0x48]                 
  00014072f5cd: mov      qword ptr [rbp + 0x48], rbx                 
  00014072f5d1: movsxd   rax, r12d                                   
  00014072f5d4: imul     rdx, rax                                    
  00014072f5d8: imul     r8, rax                                     
  00014072f5dc: sar      rdx, 0xc                                    
  00014072f5e0: sub      edx, r14d                                   
  00014072f5e3: movsxd   rdx, edx                                    
  00014072f5e6: imul     rdx, rdx                                    
  00014072f5ea: sar      r8, 0xc                                     
  00014072f5ee: sub      r8d, dword ptr [rbp + 0x68]                 
  00014072f5f2: movsxd   rcx, r8d                                    
  00014072f5f5: imul     rcx, rcx                                    
  00014072f5f9: add      rcx, rdx                                    
  00014072f5fc: call     0x1401d7160                                   ; FUN_1401d7160 (345B)
  00014072f601: cmp      eax, edi                                    
  00014072f603: jge      0x14072f664                                 
  00014072f605: add      edi, 0x200                                  
  00014072f60b: mov      ecx, edi                                    
  00014072f60d: sub      ecx, eax                                    
  00014072f60f: movsxd   rax, ecx                                    
  00014072f612: shl      rax, 0xc                                    
  00014072f616: cqo                                                  
  00014072f618: movsxd   rcx, edi                                    
  00014072f61b: idiv     rcx                                         
  00014072f61e: movsxd   rcx, eax                                    
  00014072f621: movsxd   rax, ebx                                    
  00014072f624: imul     rax, rcx                                    
  00014072f628: sar      rax, 0xc                                    
  00014072f62c: mov      dword ptr [rbp + 0x60], eax                 
  00014072f62f: movsxd   rax, dword ptr [rbp + 0x4c]                 
  00014072f633: imul     rax, rcx                                    
  00014072f637: sar      rax, 0xc                                    
  00014072f63b: mov      dword ptr [rbp + 0x64], eax                 
  00014072f63e: mov      rax, qword ptr [rbp + 0x60]                 
  00014072f642: mov      qword ptr [r13], rax                        
  00014072f646: cdqe                                                 
  00014072f648: imul     rax, rsi                                    
  00014072f64c: sar      rax, 0xc                                    
  00014072f650: mov      dword ptr [r13], eax                        
  00014072f654: movsxd   rax, dword ptr [r13 + 4]                    
  00014072f658: imul     rax, rsi                                    
  00014072f65c: sar      rax, 0xc                                    
  00014072f660: mov      dword ptr [r13 + 4], eax                    
  00014072f664: add      rsp, 0x38                                   
  00014072f668: pop      r15                                         
  00014072f66a: pop      r14                                         
  00014072f66c: pop      r13                                         
  00014072f66e: pop      r12                                         
  00014072f670: pop      rdi                                         
  00014072f671: pop      rsi                                         
  00014072f672: pop      rbx                                         
  00014072f673: pop      rbp                                         
  00014072f674: ret                                                  
  00014072f675: nop      dword ptr [rax]                             
  00014072f678: ja       0x14072f66c                                 
  00014072f67a: jb       0x14072f67c                                 
  00014072f67c: test     edx, esi                                    
  00014072f67e: jb       0x14072f680                                 
  00014072f680: xchg     ebx, eax                                    
  00014072f681: bnd jb   0x14072f684                                 
  00014072f684: movabs   eax, dword ptr [0xba0072f2af0072f2]         
  00014072f68d: bnd jb   0x14072f690                                 

=== FUN_14072f700 @ 0x14072f700 [0x14072f700..0x14072fb1c, total=1052B, showing=1052B] ===
  00014072f700: mov      qword ptr [rsp + 0x20], r9                  
  00014072f705: mov      qword ptr [rsp + 0x10], rdx                 
  00014072f70a: mov      qword ptr [rsp + 8], rcx                    
  00014072f70f: push     rbp                                         
  00014072f710: push     rbx                                         
  00014072f711: push     rsi                                         
  00014072f712: push     rdi                                         
  00014072f713: push     r12                                         
  00014072f715: push     r13                                         
  00014072f717: push     r14                                         
  00014072f719: push     r15                                         
  00014072f71b: mov      rbp, rsp                                    
  00014072f71e: sub      rsp, 0x38                                   
  00014072f722: mov      eax, dword ptr [rip + 0x385fd78]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014072f728: xor      r13d, r13d                                  
  00014072f72b: mov      rbx, rdx                                    
  00014072f72e: mov      qword ptr [rbp - 0x14], r13                 
  00014072f732: add      rdx, 0x110                                  
  00014072f739: mov      edi, r8d                                    
  00014072f73c: lea      r8, [rip - 0x72f743]                          ; 0x140000000 
  00014072f743: mov      r12, r9                                     
  00014072f746: mov      rsi, rcx                                    
  00014072f749: cmp      eax, 0xf                                    
  00014072f74c: ja       0x14072f820                                 
  00014072f752: mov      ecx, dword ptr [r8 + rax*4 + 0x72fa9c]      
  00014072f75a: add      rcx, r8                                     
  00014072f75d: jmp      rcx                                         
  00014072f75f: lea      rcx, [rbp - 0x14]                           
  00014072f763: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014072f819: lea      r8, [rip - 0x72f820]                          ; 0x140000000 
  00014072f820: mov      r14d, dword ptr [rbp - 0x14]                
  00014072f824: lea      rdx, [rsi + 0x110]                          
  00014072f82b: mov      r15d, dword ptr [rbp - 0x10]                
  00014072f82f: add      r14d, dword ptr [rbx + 0x7c]                
  00014072f833: add      r15d, dword ptr [rbx + 0x80]                
  00014072f83a: mov      eax, dword ptr [rip + 0x385fc60]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014072f840: mov      qword ptr [rbp - 0x14], r13                 
  00014072f844: cmp      eax, 0xf                                    
  00014072f847: ja       0x14072f914                                 
  00014072f84d: mov      ecx, dword ptr [r8 + rax*4 + 0x72fadc]      
  00014072f855: add      rcx, r8                                     
  00014072f858: jmp      rcx                                         
  00014072f85a: lea      rcx, [rbp - 0x14]                           
  00014072f85e: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014072f914: movsxd   r12, dword ptr [r12 + 4]                    
  00014072f919: lea      rdx, [rbp - 0x18]                           
  00014072f91d: mov      eax, r14d                                   
  00014072f920: mov      esi, r15d                                   
  00014072f923: sub      eax, dword ptr [rbp - 0x14]                 
  00014072f926: sub      esi, dword ptr [rbp - 0x10]                 
  00014072f929: movsxd   rcx, eax                                    
  00014072f92c: mov      dword ptr [rbp + 0x58], eax                 
  00014072f92f: mov      rax, qword ptr [rbp + 0x60]                 
  00014072f933: movsxd   r13, esi                                    
  00014072f936: imul     r12, r13                                    
  00014072f93a: movsxd   rax, dword ptr [rax]                        
  00014072f93d: imul     rax, rcx                                    
  00014072f941: mov      rcx, qword ptr [rbp + 0x48]                 
  00014072f945: sar      rax, 0xc                                    
  00014072f949: sar      r12, 0xc                                    
  00014072f94d: add      r12d, eax                                   
  00014072f950: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014072f955: mov      rcx, qword ptr [rbp + 0x50]                 
  00014072f959: lea      rdx, [rbp - 0x14]                           
  00014072f95d: mov      ebx, dword ptr [rax]                        
  00014072f95f: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014072f964: mov      ecx, dword ptr [rax]                        
  00014072f966: lea      eax, [rbx - 0x100]                          
  00014072f96c: add      eax, ecx                                    
  00014072f96e: test     r12d, r12d                                  
  00014072f971: jle      0x14072fa86                                 
  00014072f977: shl      edi, 4                                      
  00014072f97a: add      edi, eax                                    
  00014072f97c: cmp      r12d, edi                                   
  00014072f97f: jg       0x14072fa86                                 
  00014072f985: movsxd   r12, dword ptr [rbp + 0x58]                 
  00014072f989: mov      r10, r12                                    
  00014072f98c: mov      r11, r12                                    
  00014072f98f: imul     r10, r12                                    
  00014072f993: imul     r13, r13                                    
  00014072f997: add      r10, r13                                    
  00014072f99a: je       0x14072fa86                                 
  00014072f9a0: mov      rcx, qword ptr [rbp + 0x48]                 
  00014072f9a4: lea      rbx, [rip - 0x72f9ab]                         ; 0x140000000 
  00014072f9ab: mov      r8d, dword ptr [rcx + 0xc8]                 
  00014072f9b2: mov      edx, r8d                                    
  00014072f9b5: mov      r9d, dword ptr [rcx + 0xcc]                 
  00014072f9bc: shr      edx, 0xc                                    
  00014072f9bf: add      edx, r8d                                    
  00014072f9c2: and      edx, 0xfff                                  
  00014072f9c8: xor      r9d, dword ptr [rbx + rdx*4 + 0x3eab1f0]    
  00014072f9d0: mov      ecx, r9d                                    
  00014072f9d3: mov      edx, r9d                                    
  00014072f9d6: shr      ecx, 0xc                                    
  00014072f9d9: mov      edi, r9d                                    
  00014072f9dc: sub      edx, ecx                                    
  00014072f9de: not      edx                                         
  00014072f9e0: mov      ecx, edx                                    
  00014072f9e2: and      ecx, 0xfff                                  
  00014072f9e8: mov      edx, dword ptr [rbx + rcx*4 + 0x3eab1f0]    
  00014072f9ef: mov      ebx, r9d                                    
  00014072f9f2: add      edx, r8d                                    
  00014072f9f5: xor      edi, edx                                    
  00014072f9f7: xor      ebx, edx                                    
  00014072f9f9: and      edi, 0x55555555                             
  00014072f9ff: and      ebx, 0x55555555                             
  00014072fa05: xor      edi, r9d                                    
  00014072fa08: xor      ebx, edx                                    
  00014072fa0a: movsxd   r9, eax                                     
  00014072fa0d: sub      ebx, r14d                                   
  00014072fa10: imul     r9, r9                                      
  00014072fa14: sub      edi, r15d                                   
  00014072fa17: cmp      r10, r9                                     
  00014072fa1a: jbe      0x14072fa4f                                 
  00014072fa1c: lea      ecx, [rsi + rdi]                            
  00014072fa1f: movsxd   r8, ecx                                     
  00014072fa22: lea      ecx, [rbx + r12]                            
  00014072fa26: imul     r8, r8                                      
  00014072fa2a: movsxd   rdx, ecx                                    
  00014072fa2d: imul     rdx, rdx                                    
  00014072fa31: add      rdx, r8                                     
  00014072fa34: cmp      r10, rdx                                    
  00014072fa37: jbe      0x14072fa4f                                 
  00014072fa39: movsxd   rcx, ebx                                    
  00014072fa3c: imul     rcx, rcx                                    
  00014072fa40: movsxd   rdx, edi                                    
  00014072fa43: imul     rdx, rdx                                    
  00014072fa47: add      rdx, rcx                                    
  00014072fa4a: cmp      r9, rdx                                     
  00014072fa4d: jb       0x14072fa86                                 
  00014072fa4f: mov      rdx, qword ptr [rbp + 0x60]                 
  00014072fa53: movsxd   r8, esi                                     
  00014072fa56: movsxd   rcx, dword ptr [rdx]                        
  00014072fa59: imul     r8, rcx                                     
  00014072fa5d: movsxd   rcx, dword ptr [rdx + 4]                    
  00014072fa61: mov      rdx, qword ptr [rbp + 0x68]                 
  00014072fa65: imul     rcx, r11                                    
  00014072fa69: sar      r8, 0xc                                     
  00014072fa6d: sar      rcx, 0xc                                    
  00014072fa71: sub      r8d, ecx                                    
  00014072fa74: mov      ecx, r8d                                    
  00014072fa77: sub      ecx, eax                                    
  00014072fa79: mov      dword ptr [rdx], ecx                        
  00014072fa7b: lea      ecx, [r8 + rax]                             
  00014072fa7f: mov      al, 1                                       
  00014072fa81: mov      dword ptr [rdx + 4], ecx                    
  00014072fa84: jmp      0x14072fa88                                 
  00014072fa86: xor      al, al                                      
  00014072fa88: add      rsp, 0x38                                   
  00014072fa8c: pop      r15                                         
  00014072fa8e: pop      r14                                         
  00014072fa90: pop      r13                                         
  00014072fa92: pop      r12                                         
  00014072fa94: pop      rdi                                         
  00014072fa95: pop      rsi                                         
  00014072fa96: pop      rbx                                         
  00014072fa97: pop      rbp                                         
  00014072fa98: ret                                                  
  00014072fa99: nop      dword ptr [rax]                             
  00014072fa9c: pop      rdi                                         
  00014072fa9d: div      dword ptr [rdx]                             
  00014072faa0: insd     dword ptr [rdi], dx                         
  00014072faa1: div      dword ptr [rdx]                             
  00014072faa4: jnp      0x14072fa9d                                 
  00014072faa6: jb       0x14072faa8                                 
  00014072faa8: mov      edi, esi                                    
  00014072faaa: jb       0x14072faac                                 
  00014072faac: xchg     edi, eax                                    
  00014072faad: div      dword ptr [rdx]                             
  00014072fab0: movabs   byte ptr [0xb80072f7ad0072f7], al           
  00014072fab9: div      dword ptr [rdx]                             
  00014072fabc: ret                                                  
  00014072fabd: div      dword ptr [rdx]                             

=== FUN_14073ce47 @ 0x14073ce47 [0x14073ce47..0x14073d6e1, total=2202B, showing=1600B] ===
  00014073ce47: mov      qword ptr [rsp + 0x148], rbx                
  00014073ce4f: mov      qword ptr [rsp + 0x140], rsi                
  00014073ce57: mov      qword ptr [rsp + 0x138], rdi                
  00014073ce5f: mov      qword ptr [rsp + 0x130], r12                
  00014073ce67: mov      qword ptr [rsp + 0x128], r13                
  00014073ce6f: mov      qword ptr [rsp + 0x120], r14                
  00014073ce77: mov      qword ptr [rsp + 0x118], r15                
  00014073ce7f: nop                                                  
  00014073ce80: mov      rdx, qword ptr [rdx + 0x10]                 
  00014073ce84: mov      ecx, eax                                    
  00014073ce86: add      rcx, rcx                                    
  00014073ce89: mov      rax, qword ptr [rdx + rcx*8]                
  00014073ce8d: mov      qword ptr [rsp + 0x30], rax                 
  00014073ce92: movsxd   r13, dword ptr [rdx + rcx*8 + 8]            
  00014073ce97: mov      r8d, dword ptr [rdx + rcx*8 + 0xc]          
  00014073ce9c: lea      rdx, [rsp + 0x30]                           
  00014073cea1: lea      rcx, [rbp - 0x50]                           
  00014073cea5: call     0x1405934a0                                   ; FUN_1405934a0 (205B)
  00014073ceaa: mov      eax, dword ptr [rbp - 0x20]                 
  00014073cead: lea      rcx, [rbp - 0x50]                           
  00014073ceb1: or       dword ptr [rbp - 0x24], 0x50000000          
  00014073ceb8: btr      eax, 0x1e                                   
  00014073cebc: bts      eax, 0x1c                                   
  00014073cec0: mov      byte ptr [rbp - 0xc], 1                     
  00014073cec4: mov      dword ptr [rbp - 0x20], eax                 
  00014073cec7: call     0x1405941e0                                   ; FUN_1405941e0 (112B)
  00014073cecc: test     al, al                                      
  00014073cece: je       0x14073d68c                                 
  00014073ced4: lea      rcx, [rbp - 0x50]                           
  00014073ced8: call     0x140594db0                                 
  00014073cedd: mov      qword ptr [rsp + 0x40], rax                 
  00014073cee2: mov      rbx, rax                                    
  00014073cee5: test     rax, rax                                    
  00014073cee8: je       0x14073d67b                                 
  00014073ceee: cmp      byte ptr [rax + 0x45], 0                    
  00014073cef2: jg       0x14073d67b                                 
  00014073cef8: cmp      byte ptr [rax + 0x34], 0                    
  00014073cefc: jl       0x14073d67b                                 
  00014073cf02: test     byte ptr [rax + 0x3a], 2                    
  00014073cf06: jne      0x14073d67b                                 
  00014073cf0c: mov      rax, qword ptr [rax + 0x168]                
  00014073cf13: test     rax, rax                                    
  00014073cf16: je       0x14073cf32                                 
  00014073cf18: mov      rax, qword ptr [rax + 0x18]                 
  00014073cf1c: shl      rax, 5                                      
  00014073cf20: mov      ecx, dword ptr [rax + 0x8c]                 
  00014073cf26: shr      ecx, 2                                      
  00014073cf29: test     cl, 1                                       
  00014073cf2c: jne      0x14073d67b                                 
  00014073cf32: mov      eax, dword ptr [rip + 0x3852568]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073cf38: lea      rdx, [rbx + 0x110]                          
  00014073cf3f: mov      qword ptr [rsp + 0x20], 0                   
  00014073cf48: lea      r8, [rip - 0x73cf4f]                          ; 0x140000000 
  00014073cf4f: cmp      eax, 0xf                                    
  00014073cf52: ja       0x14073d039                                 
  00014073cf58: mov      ecx, dword ptr [r8 + rax*4 + 0x73d6ec]      
  00014073cf60: add      rcx, r8                                     
  00014073cf63: jmp      rcx                                         
  00014073cf65: lea      rcx, [rsp + 0x20]                           
  00014073cf6a: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073d032: lea      r8, [rip - 0x73d039]                          ; 0x140000000 
  00014073d039: mov      r14, qword ptr [rbx + 0x7c]                 
  00014073d03d: lea      rdx, [rbx + 0xc0]                           
  00014073d044: mov      r15d, dword ptr [rsp + 0x20]                
  00014073d049: xor      eax, eax                                    
  00014073d04b: mov      edi, dword ptr [rsp + 0x30]                 
  00014073d04f: add      r15d, r14d                                  
  00014073d052: mov      esi, dword ptr [rsp + 0x34]                 
  00014073d056: sub      edi, r15d                                   
  00014073d059: mov      r12, r14                                    
  00014073d05c: mov      qword ptr [rsp + 0x28], rax                 
  00014073d061: mov      eax, dword ptr [rip + 0x3852439]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073d067: shr      r12, 0x20                                   
  00014073d06b: add      r12d, dword ptr [rsp + 0x24]                
  00014073d070: sub      esi, r12d                                   
  00014073d073: mov      qword ptr [rsp + 0x58], r14                 
  00014073d078: mov      dword ptr [rsp + 0x60], edi                 
  00014073d07c: mov      dword ptr [rsp + 0x64], esi                 
  00014073d080: cmp      eax, 0xf                                    
  00014073d083: ja       0x14073d163                                 
  00014073d089: mov      ecx, dword ptr [r8 + rax*4 + 0x73d72c]      
  00014073d091: add      rcx, r8                                     
  00014073d094: jmp      rcx                                         
  00014073d096: lea      rcx, [rsp + 0x28]                           
  00014073d09b: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014073d163: lea      rdx, [rbp + 0x70]                           
  00014073d167: mov      rcx, rbx                                    
  00014073d16a: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073d16f: movsxd   r8, esi                                     
  00014073d172: movsxd   rdx, edi                                    
  00014073d175: mov      rcx, rdx                                    
  00014073d178: mov      ebx, dword ptr [rax]                        
  00014073d17a: mov      rax, r8                                     
  00014073d17d: imul     rax, r8                                     
  00014073d181: imul     rcx, rdx                                    
  00014073d185: add      ebx, r13d                                   
  00014073d188: add      rcx, rax                                    
  00014073d18b: movsxd   rax, ebx                                    
  00014073d18e: imul     rax, rax                                    
  00014073d192: mov      qword ptr [rbp + 0x68], rcx                 
  00014073d196: mov      qword ptr [rsp + 0x68], rax                 
  00014073d19b: cmp      rcx, rax                                    
  00014073d19e: jae      0x14073d394                                 
  00014073d1a4: mov      rax, qword ptr [rsp + 0x60]                 
  00014073d1a9: lea      rcx, [rbp + 0x68]                           
  00014073d1ad: mov      qword ptr [rbp + 0x68], rax                 
  00014073d1b1: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  00014073d1b6: mov      r15, qword ptr [rsp + 0x40]                 
  00014073d1bb: test     eax, eax                                    
  00014073d1bd: jne      0x14073d1d9                                 
  00014073d1bf: mov      ecx, dword ptr [r15 + 0x84]                 
  00014073d1c6: lea      r8, [rbp + 0x6c]                            
  00014073d1ca: mov      r9d, 0x1000                                 
  00014073d1d0: lea      rdx, [rbp + 0x68]                           
  00014073d1d4: call     0x140730e90                                   ; FUN_140730e90 (138B)
  00014073d1d9: movsxd   rax, dword ptr [rbp + 0x68]                 
  00014073d1dd: add      ebx, 4                                      
  00014073d1e0: movsxd   rcx, ebx                                    
  00014073d1e3: imul     rax, rcx                                    
  00014073d1e7: mov      qword ptr [rsp + 0x70], rcx                 
  00014073d1ec: sar      rax, 0xc                                    
  00014073d1f0: sub      edi, eax                                    
  00014073d1f2: movsxd   rax, dword ptr [rbp + 0x6c]                 
  00014073d1f6: add      dword ptr [r15 + 0x7c], edi                 
  00014073d1fa: imul     rax, rcx                                    
  00014073d1fe: sar      rax, 0xc                                    
  00014073d202: sub      esi, eax                                    
  00014073d204: add      dword ptr [r15 + 0x80], esi                 
  00014073d20b: mov      ebx, dword ptr [rsp + 0x2c]                 
  00014073d20f: mov      eax, ebx                                    
  00014073d211: sub      eax, dword ptr [rsp + 0x34]                 
  00014073d215: mov      edi, dword ptr [rsp + 0x28]                 
  00014073d219: mov      rsi, qword ptr [rsp + 0x68]                 
  00014073d21e: movsxd   rcx, eax                                    
  00014073d221: mov      eax, edi                                    
  00014073d223: sub      eax, dword ptr [rsp + 0x30]                 
  00014073d227: imul     rcx, rcx                                    
  00014073d22b: movsxd   rdx, eax                                    
  00014073d22e: imul     rdx, rdx                                    
  00014073d232: add      rdx, rcx                                    
  00014073d235: cmp      rdx, rsi                                    
  00014073d238: jae      0x14073d291                                 
  00014073d23a: mov      rax, r13                                    
  00014073d23d: imul     rax, rax                                    
  00014073d241: cmp      rdx, rax                                    
  00014073d244: jb       0x14073d277                                 
  00014073d246: sub      edi, dword ptr [rsp + 0x20]                 
  00014073d24a: lea      rdx, [rbp + 0x78]                           
  00014073d24e: sub      ebx, dword ptr [rsp + 0x24]                 
  00014073d252: mov      rcx, r15                                    
  00014073d255: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073d25a: movsxd   rcx, ebx                                    
  00014073d25d: imul     rcx, rcx                                    
  00014073d261: movsxd   rdx, dword ptr [rax]                        
  00014073d264: movsxd   r8, edi                                     
  00014073d267: imul     r8, r8                                      
  00014073d26b: imul     rdx, rdx                                    
  00014073d26f: add      r8, rcx                                     
  00014073d272: cmp      r8, rdx                                     
  00014073d275: jae      0x14073d291                                 
  00014073d277: lea      rdx, [rbp - 0x68]                           
  00014073d27b: mov      rcx, r15                                    
  00014073d27e: call     0x14057c630                                   ; FUN_14057c630 (239B)
  00014073d283: mov      eax, dword ptr [rax]                        
  00014073d285: add      dword ptr [r15 + 0xf8], eax                 
  00014073d28c: jmp      0x14073d67b                                 
  00014073d291: lea      rcx, [r15 + 0x7c]                           
  00014073d295: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  00014073d29a: movsxd   rax, dword ptr [rsp + 0x5c]                 
  00014073d29f: imul     rax, rax                                    
  00014073d2a3: movsxd   rcx, r14d                                   
  00014073d2a6: imul     rcx, rcx                                    
  00014073d2aa: add      rcx, rax                                    
  00014073d2ad: call     0x1401d7160                                   ; FUN_1401d7160 (345B)
  00014073d2b2: movsxd   rdx, dword ptr [r15 + 0x7c]                 
  00014073d2b6: movsxd   r8, dword ptr [r15 + 0x80]                  
  00014073d2bd: movsxd   rcx, eax                                    
  00014073d2c0: imul     rdx, rcx                                    
  00014073d2c4: imul     r8, rcx                                     
  00014073d2c8: sar      rdx, 0xc                                    
  00014073d2cc: mov      dword ptr [r15 + 0x7c], edx                 
  00014073d2d0: sar      r8, 0xc                                     
  00014073d2d4: mov      dword ptr [r15 + 0x80], r8d                 
  00014073d2db: add      edx, dword ptr [rsp + 0x20]                 
  00014073d2df: mov      ecx, dword ptr [rsp + 0x24]                 
  00014073d2e3: mov      eax, dword ptr [rsp + 0x34]                 
  00014073d2e7: add      ecx, r8d                                    
  00014073d2ea: mov      ebx, dword ptr [rsp + 0x30]                 
  00014073d2ee: sub      ebx, edx                                    
  00014073d2f0: mov      dword ptr [rsp + 0x7c], ecx                 
  00014073d2f4: mov      dword ptr [rsp + 0x78], edx                 
  00014073d2f8: mov      rcx, qword ptr [rsp + 0x78]                 
  00014073d2fd: shr      rcx, 0x20                                   
  00014073d301: sub      eax, ecx                                    
  00014073d303: mov      dword ptr [rbp - 0x80], ebx                 
  00014073d306: mov      dword ptr [rbp - 0x7c], eax                 
  00014073d309: mov      rax, qword ptr [rbp - 0x80]                 
  00014073d30d: mov      rdi, rax                                    
  00014073d310: movsxd   rcx, ebx                                    
  00014073d313: shr      rdi, 0x20                                   
  00014073d317: imul     rcx, rcx                                    
  00014073d31b: movsxd   rdx, edi                                    
  00014073d31e: imul     rdx, rdx                                    
  00014073d322: mov      qword ptr [rsp + 0x60], rax                 
  00014073d327: add      rdx, rcx                                    
  00014073d32a: cmp      rdx, rsi                                    
  00014073d32d: jae      0x14073d67b                                 
  00014073d333: lea      rcx, [rsp + 0x40]                           
  00014073d338: mov      qword ptr [rsp + 0x40], rax                 
  00014073d33d: call     0x1401d5f20                                   ; FUN_1401d5f20 (970B)
  00014073d342: test     eax, eax                                    
  00014073d344: jne      0x14073d362                                 
  00014073d346: mov      ecx, dword ptr [r15 + 0x84]                 
  00014073d34d: lea      r8, [rsp + 0x44]                            
  00014073d352: mov      r9d, 0x1000                                 
  00014073d358: lea      rdx, [rsp + 0x40]                           
  00014073d35d: call     0x140730e90                                   ; FUN_140730e90 (138B)
  00014073d362: movsxd   rax, dword ptr [rsp + 0x40]                 
  00014073d367: imul     rax, qword ptr [rsp + 0x70]                 
  00014073d36d: sar      rax, 0xc                                    
  00014073d371: sub      ebx, eax                                    
  00014073d373: movsxd   rax, dword ptr [rsp + 0x44]                 
  00014073d378: imul     rax, qword ptr [rsp + 0x70]                 
  00014073d37e: add      dword ptr [r15 + 0x7c], ebx                 
  00014073d382: sar      rax, 0xc                                    
  00014073d386: sub      edi, eax                                    
  00014073d388: add      dword ptr [r15 + 0x80], edi                 
  00014073d38f: jmp      0x14073d67b                                 
  00014073d394: movsxd   rcx, dword ptr [rsp + 0x5c]                 
  00014073d399: movsxd   rax, r14d                                   
  00014073d39c: imul     rdx, rax                                    
  00014073d3a0: imul     r8, rcx                                     
  00014073d3a4: sar      rdx, 0xc                                    
  00014073d3a8: mov      qword ptr [rsp + 0x58], rcx                 
  00014073d3ad: mov      qword ptr [rsp + 0x70], rax                 
  00014073d3b2: sar      r8, 0xc                                     
  00014073d3b6: add      edx, r8d                                    
  00014073d3b9: test     edx, edx                                    
  00014073d3bb: jle      0x14073d67b                                 
  00014073d3c1: mov      rsi, qword ptr [rsp + 0x40]                 
  00014073d3c6: cmp      byte ptr [rsi + 0x93], 9                    
  00014073d3cd: jb       0x14073d67b                                 
  00014073d3d3: mov      eax, dword ptr [rsp + 0x2c]                 
  00014073d3d7: mov      ecx, eax                                    
  00014073d3d9: mov      r8d, dword ptr [rsp + 0x34]                 
  00014073d3de: sub      ecx, r8d                                    
  00014073d3e1: mov      r9, qword ptr [rsp + 0x30]                  
  00014073d3e6: movsxd   r11, ecx                                    
  00014073d3e9: mov      ecx, dword ptr [rsp + 0x28]                 
  00014073d3ed: mov      edx, ecx                                    
  00014073d3ef: sub      edx, r9d                                    
  00014073d3f2: imul     r11, r11                                    
  00014073d3f6: movsxd   r10, edx                                    
  00014073d3f9: imul     r10, r10                                    
  00014073d3fd: add      r10, r11                                    
  00014073d400: cmp      r10, qword ptr [rsp + 0x68]                 
  00014073d405: jb       0x14073d67b                                 
  00014073d40b: sub      ecx, r15d                                   
  00014073d40e: sub      eax, r12d                                   
  00014073d411: movsxd   rdx, ecx                                    
  00014073d414: imul     rdx, rdx                                    
  00014073d418: movsxd   rcx, eax                                    
  00014073d41b: imul     rcx, rcx                                    
  00014073d41f: add      rcx, rdx                                    
  00014073d422: cmp      rcx, qword ptr [rbp + 0x68]                 
  00014073d426: jb       0x14073d67b                                 
  00014073d42c: mov      ecx, dword ptr [rsp + 0x20]                 
  00014073d430: mov      r14d, r15d                                  
  00014073d433: mov      r10d, dword ptr [rsp + 0x24]                
  00014073d438: sub      r14d, ecx                                   
  00014073d43b: mov      edi, r12d                                   
  00014073d43e: mov      edx, r9d                                    
  00014073d441: sub      edx, ecx                                    
  00014073d443: sub      edi, r10d                                   
  00014073d446: imul     edx, edi                                    
  00014073d449: mov      eax, r8d                                    
  00014073d44c: sub      eax, r10d                                   
  00014073d44f: imul     edi, edi                                    
  00014073d452: imul     eax, r14d                                   
  00014073d456: imul     r14d, r14d                                  
  00014073d45a: sub      eax, edx                                    
  00014073d45c: cdq                                                  
  00014073d45d: xor      eax, edx                                    
  00014073d45f: sub      eax, edx                                    
  00014073d461: mov      r11d, eax                                   
  00014073d464: lea      edx, [r14 + rdi]                            
  00014073d468: mov      eax, ebx                                    
  00014073d46a: imul     eax, ebx                                    
  00014073d46d: imul     r11, r11                                    
  00014073d471: imul     rdx, rax                                    
  00014073d475: cmp      r11, rdx                                    
  00014073d478: jae      0x14073d67b                                 
  00014073d47e: lea      eax, [r9 + rcx]                             
  00014073d482: cdq                                                  
  00014073d483: sub      eax, edx                                    
  00014073d485: sar      eax, 1                                      
