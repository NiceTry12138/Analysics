
=== FUN_140733180 @ 0x140733180 [0x140733180..0x140733249, total=201B, showing=201B] ===
  000140733180: mov      qword ptr [rsp + 0x10], rbx                 
  000140733185: mov      qword ptr [rsp + 0x18], rsi                 
  00014073318a: push     rbp                                         
  00014073318b: push     rdi                                         
  00014073318c: push     r14                                         
  00014073318e: mov      rbp, rsp                                    
  000140733191: sub      rsp, 0x50                                   
  000140733195: mov      rdi, rdx                                    
  000140733198: mov      rbx, r9                                     
  00014073319b: mov      rdx, r8                                     
  00014073319e: mov      rsi, r8                                     
  0001407331a1: mov      r14, rcx                                    
  0001407331a4: call     0x140790890                                   ; FUN_140790890 (62B)
  0001407331a9: test     al, al                                      
  0001407331ab: je       0x14073320d                                 
  0001407331ad: mov      eax, dword ptr [rbp + 0x40]                 
  0001407331b0: lea      r9, [rbp - 0x30]                            
  0001407331b4: add      eax, 0xfffffec0                             
  0001407331b9: mov      r8, rbx                                     
  0001407331bc: mov      rdx, rsi                                    
  0001407331bf: mov      dword ptr [rbp - 0x30], eax                 
  0001407331c2: mov      rcx, r14                                    
  0001407331c5: call     0x14079cca0                                   ; FUN_14079cca0 (32B)
  0001407331ca: lea      r8, [rbp + 0x40]                            
  0001407331ce: mov      rcx, rdi                                    
  0001407331d1: test     al, al                                      
  0001407331d3: je       0x140733224                                 
  0001407331d5: xor      eax, eax                                    
  0001407331d7: lea      r9, [rbp - 0x30]                            
  0001407331db: mov      rdx, rbx                                    
  0001407331de: mov      qword ptr [rbp - 0x30], rax                 
  0001407331e2: call     0x140792dc0                                 
  0001407331e7: test     al, al                                      
  0001407331e9: je       0x140733392                                 
  0001407331ef: mov      ecx, dword ptr [rbp - 0x2c]                 
  0001407331f2: mov      eax, dword ptr [rbp - 0x30]                 
  0001407331f5: xor      ecx, dword ptr [rbx + 4]                    
  0001407331f8: xor      eax, dword ptr [rbx]                        
  0001407331fa: or       ecx, eax                                    
  0001407331fc: je       0x140733207                                 
  0001407331fe: mov      rax, qword ptr [rbp - 0x30]                 
  000140733202: jmp      0x14073338d                                   ; FUN_140733348 (96B)
  000140733207: mov      rax, qword ptr [rsi]                        
  00014073320a: mov      qword ptr [rbx], rax                        
  00014073320d: mov      r9, rbx                                     
  000140733210: lea      r8, [rbp + 0x40]                            
  000140733214: mov      rdx, rbx                                    
  000140733217: mov      rcx, rdi                                    
  00014073321a: call     0x140792dc0                                 
  00014073321f: jmp      0x140733390                                   ; FUN_140733348 (96B)
  000140733224: xor      eax, eax                                    
  000140733226: lea      r9, [rbp - 0x10]                            
  00014073322a: mov      rdx, rsi                                    
  00014073322d: mov      qword ptr [rbp - 0x10], rax                 
  000140733231: call     0x140792dc0                                 
  000140733236: test     al, al                                      
  000140733238: jne      0x140733390                                 
  00014073323e: mov      rcx, qword ptr [rsi]                        
  000140733241: mov      r8d, dword ptr [rbp + 0x40]                 
  000140733245: mov      eax, r8d                                    
  000140733248: cdq                                                  

=== FUN_14073d770 @ 0x14073d770 [0x14073d770..0x14073d7a8, total=56B, showing=56B] ===
  00014073d770: push     rbp                                         
  00014073d772: push     rsi                                         
  00014073d773: mov      rbp, rsp                                    
  00014073d776: sub      rsp, 0x38                                   
  00014073d77a: test     byte ptr [rcx + 0x37], 0x40                 
  00014073d77e: mov      rsi, rcx                                    
  00014073d781: jne      0x14073db91                                 
  00014073d787: cmp      byte ptr [rcx + 0x48], 0                    
  00014073d78b: jg       0x14073db91                                 
  00014073d791: test     byte ptr [rcx + 0x34], 4                    
  00014073d795: jne      0x14073db91                                 
  00014073d79b: mov      eax, dword ptr [rip + 0x3851cff]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014073d7a1: lea      rdx, [rcx + 0x110]                          

=== FUN_140731e90 @ 0x140731e90 [0x140731e90..0x1407321b0, total=800B, showing=800B] ===
  000140731e90: push     rbp                                         
  000140731e92: push     rbx                                         
  000140731e93: push     rsi                                         
  000140731e94: push     rdi                                         
  000140731e95: push     r12                                         
  000140731e97: push     r14                                         
  000140731e99: push     r15                                         
  000140731e9b: mov      rbp, rsp                                    
  000140731e9e: sub      rsp, 0x20                                   
  000140731ea2: mov      rdi, rdx                                    
  000140731ea5: mov      rsi, rcx                                    
  000140731ea8: mov      rcx, rdi                                    
  000140731eab: lea      rdx, [rbp + 0x40]                           
  000140731eaf: call     0x140734730                                   ; FUN_140734730 (392B)
  000140731eb4: lea      rdx, [rbp + 0x48]                           
  000140731eb8: mov      rcx, rsi                                    
  000140731ebb: mov      rbx, rax                                    
  000140731ebe: call     0x140734730                                   ; FUN_140734730 (392B)
  000140731ec3: xor      r12d, r12d                                  
  000140731ec6: lea      r15, [rip - 0x731ecd]                         ; 0x140000000 
  000140731ecd: mov      r8d, dword ptr [rax + 4]                    
  000140731ed1: mov      eax, dword ptr [rax]                        
  000140731ed3: sub      eax, dword ptr [rbx]                        
  000140731ed5: sub      r8d, dword ptr [rbx + 4]                    
  000140731ed9: movsxd   rcx, eax                                    
  000140731edc: mov      eax, dword ptr [rip + 0x385d5be]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140731ee2: imul     rcx, rcx                                    
  000140731ee6: movsxd   rdx, r8d                                    
  000140731ee9: imul     rdx, rdx                                    
  000140731eed: sar      rcx, 0xc                                    
  000140731ef1: sar      rdx, 0xc                                    
  000140731ef5: add      ecx, edx                                    
  000140731ef7: mov      qword ptr [rbp + 0x40], r12                 
  000140731efb: imul     r14d, ecx, 0x32                             
  000140731eff: lea      rdx, [rdi + 0x110]                          
  000140731f06: cmp      eax, 0xf                                    
  000140731f09: ja       0x140731fd6                                 
  000140731f0f: mov      ecx, dword ptr [r15 + rax*4 + 0x732130]     
  000140731f17: add      rcx, r15                                    
  000140731f1a: jmp      rcx                                         
  000140731f1c: lea      rcx, [rbp + 0x40]                           
  000140731f20: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140731fd6: lea      rdx, [rbp + 0x50]                           
  000140731fda: mov      rcx, rdi                                    
  000140731fdd: call     0x140734730                                   ; FUN_140734730 (392B)
  000140731fe2: mov      ecx, dword ptr [rax + 4]                    
  000140731fe5: mov      eax, dword ptr [rax]                        
  000140731fe7: sub      eax, dword ptr [rbp + 0x40]                 
  000140731fea: sub      ecx, dword ptr [rbp + 0x44]                 
  000140731fed: movsxd   rbx, eax                                    
  000140731ff0: mov      eax, dword ptr [rip + 0x385d4aa]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140731ff6: imul     rbx, rbx                                    
  000140731ffa: movsxd   rdx, ecx                                    
  000140731ffd: imul     rdx, rdx                                    
  000140732001: sar      rbx, 0xc                                    
  000140732005: sar      rdx, 0xc                                    
  000140732009: add      ebx, edx                                    
  00014073200b: mov      qword ptr [rbp + 0x48], r12                 
  00014073200f: lea      rdx, [rsi + 0x110]                          
  000140732016: cmp      eax, 0xf                                    
  000140732019: ja       0x1407320e6                                 
  00014073201f: mov      ecx, dword ptr [r15 + rax*4 + 0x732170]     
  000140732027: add      rcx, r15                                    
  00014073202a: jmp      rcx                                         
  00014073202c: lea      rcx, [rbp + 0x48]                           
  000140732030: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001407320e6: lea      rdx, [rbp + 0x58]                           
  0001407320ea: mov      rcx, rsi                                    
  0001407320ed: call     0x140734730                                   ; FUN_140734730 (392B)
  0001407320f2: mov      ecx, dword ptr [rax + 4]                    
  0001407320f5: sub      ecx, dword ptr [rbp + 0x4c]                 
  0001407320f8: mov      eax, dword ptr [rax]                        
  0001407320fa: sub      eax, dword ptr [rbp + 0x48]                 
  0001407320fd: movsxd   rdx, ecx                                    
  000140732100: movsxd   rcx, eax                                    
  000140732103: imul     rcx, rcx                                    
  000140732107: imul     rdx, rdx                                    
  00014073210b: sar      rcx, 0xc                                    
  00014073210f: sar      rdx, 0xc                                    
  000140732113: lea      eax, [rbx + rdx]                            
  000140732116: add      ecx, eax                                    
  000140732118: cmp      r14d, ecx                                   
  00014073211b: setle    al                                          
  00014073211e: add      rsp, 0x20                                   
  000140732122: pop      r15                                         
  000140732124: pop      r14                                         
  000140732126: pop      r12                                         
  000140732128: pop      rdi                                         
  000140732129: pop      rsi                                         
  00014073212a: pop      rbx                                         
  00014073212b: pop      rbp                                         
  00014073212c: ret                                                  
  00014073212d: nop      dword ptr [rax]                             
  000140732130: sbb      al, 0x1f                                    
  000140732132: jae      0x140732134                                 
  000140732134: sub      bl, byte ptr [rdi]                          
  000140732136: jae      0x140732138                                 
  000140732138: cmp      byte ptr [rdi], bl                          
  00014073213a: jae      0x14073213c                                 
