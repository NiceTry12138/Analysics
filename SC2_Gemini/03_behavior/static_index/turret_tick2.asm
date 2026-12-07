
=== FUN_140818790 @ 0x140818800 [0x140818790..0x140818ae6, total=854B, showing=742B] ===
  000140818800: add      byte ptr [rax], al                          
  000140818802: add      bl, ch                                      
  000140818804: or       al, 0x79                                    
  000140818806: or       al, byte ptr [rbx + 0x57efffd]              
  00014081880c: mov      ebp, 0xffffffff                             
  000140818811: mov      rdx, qword ptr [rdi]                        
  000140818814: shl      rdx, 5                                      
  000140818818: test     byte ptr [rdi + 0x40], 1                    
  00014081881c: mov      ecx, dword ptr [rdx + 0x8c]                 
  000140818822: jne      0x14081899e                                 
  000140818828: test     ecx, ecx                                    
  00014081882a: je       0x14081899e                                 
  000140818830: sub      ecx, 1                                      
  000140818833: je       0x140818991                                 
  000140818839: sub      ecx, 1                                      
  00014081883c: je       0x14081897a                                 
  000140818842: sub      ecx, 2                                      
  000140818845: je       0x1408188f6                                 
  00014081884b: cmp      ecx, 1                                      
  00014081884e: jne      0x1408189be                                 
  000140818854: mov      rdx, qword ptr [rdi + 8]                    
  000140818858: mov      rax, qword ptr [rdx + 0x7c]                 
  00014081885c: mov      ecx, eax                                    
  00014081885e: shr      rax, 0x20                                   
  000140818862: neg      eax                                         
  000140818864: neg      ecx                                         
  000140818866: mov      dword ptr [rsp + 0x94], eax                 
  00014081886d: mov      dword ptr [rsp + 0x90], ecx                 
  000140818874: mov      rax, qword ptr [rsp + 0x90]                 
  00014081887c: shr      rax, 0x20                                   
  000140818880: movsxd   r9, eax                                     
  000140818883: imul     r9, r9                                      
  000140818887: movsxd   r8, ecx                                     
  00014081888a: imul     r8, r8                                      
  00014081888e: sar      r9, 0xc                                     
  000140818892: sar      r8, 0xc                                     
  000140818896: add      r9d, r8d                                    
  000140818899: je       0x1408189be                                 
  00014081889f: mov      ebx, dword ptr [rdx + 0x84]                 
  0001408188a5: neg      eax                                         
  0001408188a7: mov      edx, eax                                    
  0001408188a9: call     0x1401d6cd0                                   ; FUN_1401d6cd0 (863B)
  0001408188ae: mov      r8d, eax                                    
  0001408188b1: mov      eax, ebp                                    
  0001408188b3: sub      r8d, ebx                                    
  0001408188b6: cdq                                                  
  0001408188b7: xor      eax, edx                                    
  0001408188b9: sub      eax, edx                                    
  0001408188bb: mov      edx, dword ptr [rdi + 0x38]                 
  0001408188be: sub      r8d, edx                                    
  0001408188c1: mov      ecx, eax                                    
  0001408188c3: dec      r8d                                         
  0001408188c6: neg      ecx                                         
  0001408188c8: shl      r8d, 0x11                                   
  0001408188cc: sar      r8d, 0x11                                   
  0001408188d0: inc      r8d                                         
  0001408188d3: cmp      r8d, ecx                                    
  0001408188d6: jl       0x1408188e1                                 
  0001408188d8: cmp      eax, r8d                                    
  0001408188db: mov      ecx, r8d                                    
  0001408188de: cmovl    ecx, eax                                    
  0001408188e1: lea      eax, [rcx + rdx]                            
  0001408188e4: shl      eax, 0x11                                   
  0001408188e7: sub      eax, 0x20000                                
  0001408188ec: sar      eax, 0x11                                   
  0001408188ef: inc      eax                                         
  0001408188f1: jmp      0x140818acc                                 
  0001408188f6: mov      r9, qword ptr [rdi + 8]                     
  0001408188fa: mov      rcx, qword ptr [r9 + 0x7c]                  
  0001408188fe: mov      rdx, rcx                                    
  000140818901: movsxd   rax, ecx                                    
  000140818904: shr      rdx, 0x20                                   
  000140818908: imul     rax, rax                                    
  00014081890c: movsxd   r8, edx                                     
  00014081890f: imul     r8, r8                                      
  000140818913: sar      rax, 0xc                                    
  000140818917: sar      r8, 0xc                                     
  00014081891b: add      eax, r8d                                    
  00014081891e: je       0x1408189be                                 
  000140818924: mov      ebx, dword ptr [r9 + 0x84]                  
  00014081892b: neg      edx                                         
  00014081892d: call     0x1401d6cd0                                   ; FUN_1401d6cd0 (863B)
  000140818932: mov      r8d, eax                                    
  000140818935: mov      eax, ebp                                    
  000140818937: sub      r8d, ebx                                    
  00014081893a: cdq                                                  
  00014081893b: xor      eax, edx                                    
  00014081893d: sub      eax, edx                                    
  00014081893f: mov      edx, dword ptr [rdi + 0x38]                 
  000140818942: sub      r8d, edx                                    
  000140818945: mov      ecx, eax                                    
  000140818947: dec      r8d                                         
  00014081894a: neg      ecx                                         
  00014081894c: shl      r8d, 0x11                                   
  000140818950: sar      r8d, 0x11                                   
  000140818954: inc      r8d                                         
  000140818957: cmp      r8d, ecx                                    
  00014081895a: jl       0x1408188e1                                 
  00014081895c: cmp      eax, r8d                                    
  00014081895f: mov      ecx, r8d                                    
  000140818962: cmovl    ecx, eax                                    
  000140818965: lea      eax, [rcx + rdx]                            
  000140818968: shl      eax, 0x11                                   
  00014081896b: sub      eax, 0x20000                                
  000140818970: sar      eax, 0x11                                   
  000140818973: inc      eax                                         
  000140818975: jmp      0x140818acc                                 
  00014081897a: mov      eax, dword ptr [rdi + 0x38]                 
  00014081897d: add      eax, ebp                                    
  00014081897f: shl      eax, 0x11                                   
  000140818982: sub      eax, 0x20000                                
  000140818987: sar      eax, 0x11                                   
  00014081898a: inc      eax                                         
  00014081898c: jmp      0x140818acc                                 
  000140818991: mov      rax, qword ptr [rdi + 8]                    
  000140818995: cmp      byte ptr [rax + 0x93], 8                    
  00014081899c: jb       0x1408189be                                 
  00014081899e: mov      r8d, dword ptr [rdx + 0x90]                 
  0001408189a5: cmp      dword ptr [rdi + 0x38], r8d                 
  0001408189a9: je       0x1408189be                                 
  0001408189ab: mov      r9d, ebp                                    
  0001408189ae: mov      rdx, rsi                                    
  0001408189b1: mov      rcx, rdi                                    
  0001408189b4: call     0x140819480                                 
  0001408189b9: jmp      0x140818ace                                 
  0001408189be: mov      rcx, qword ptr [rdi + 8]                    
  0001408189c2: test     byte ptr [rcx + 0x36], 2                    
  0001408189c6: je       0x140818ac9                                 
  0001408189cc: cmp      byte ptr [rcx + 0x11d], 0                   
  0001408189d3: jl       0x140818ac9                                 
  0001408189d9: call     0x140584c70                                 
  0001408189de: mov      ecx, dword ptr [rax + 0x8ec]                
  0001408189e4: shr      ecx, 9                                      
  0001408189e7: test     cl, 1                                       
  0001408189ea: je       0x140818ac9                                 
  0001408189f0: mov      rax, qword ptr [rdi + 8]                    
  0001408189f4: mov      rbp, qword ptr [rdi]                        
  0001408189f7: shl      rbp, 5                                      
  0001408189fb: test     byte ptr [rax + 0x34], 1                    
  0001408189ff: jne      0x140818a08                                 
  000140818a01: lea      r14, [rax + 0x208]                          
  000140818a08: lea      r8, [rdi + 0x44]                            
  000140818a0c: mov      rdx, r14                                    
  000140818a0f: lea      r9, [rsp + 0x90]                            
  000140818a17: lea      rcx, [rbp + 0xa0]                           
  000140818a1e: call     0x14055b0c0                                   ; FUN_14055b0c0 (216B)
  000140818a23: test     al, al                                      
  000140818a25: je       0x140818aab                                 
  000140818a2b: mov      eax, dword ptr [rsp + 0x90]                 
  000140818a32: test     eax, eax                                    
  000140818a34: je       0x140818a75                                 
  000140818a36: cmp      eax, 3                                      
  000140818a39: jne      0x140818aab                                 
  000140818a3b: lea      ecx, [rax + 9]                              
  000140818a3e: call     0x1406a9540                                 
  000140818a43: mov      rcx, rax                                    
  000140818a46: call     0x1401881e0                                   ; FUN_1401881e0 (217B)
  000140818a4b: and      eax, 1                                      
  000140818a4e: lea      eax, [rax*2 - 1]                            
  000140818a55: imul     eax, dword ptr [rbp + 0xb4]                 
  000140818a5c: add      eax, dword ptr [rdi + 0x38]                 
  000140818a5f: shl      eax, 0x11                                   
  000140818a62: sub      eax, 0x20000                                
  000140818a67: sar      eax, 0x11                                   
  000140818a6a: inc      eax                                         
  000140818a6c: mov      dword ptr [rdi + 0x3c], eax                 
  000140818a6f: or       byte ptr [rdi + 0x40], 8                    
  000140818a73: jmp      0x140818aab                                 
  000140818a75: mov      rbx, qword ptr [rdi + 8]                    
  000140818a79: lea      rdx, [rsp + 0xa0]                           
  000140818a81: mov      rcx, rdi                                    
  000140818a84: call     0x142389ab0                                   ; FUN_142389ab0 (59B)
  000140818a89: mov      rdx, rax                                    
  000140818a8c: lea      rcx, [rsp + 0x20]                           
  000140818a91: call     0x141c87f50                                   ; FUN_141c87f50 (105B)
  000140818a96: mov      rdx, rax                                    
  000140818a99: mov      rcx, rbx                                    
  000140818a9c: call     0x140729050                                   ; FUN_140729050 (82B)
  000140818aa1: lea      rcx, [rsp + 0x20]                           
  000140818aa6: call     0x141c89410                                   ; FUN_141c89410 (81B)
  000140818aab: test     byte ptr [rdi + 0x40], 8                    
  000140818aaf: je       0x140818ac9                                 
  000140818ab1: mov      r9d, dword ptr [rbp + 0xb8]                 
  000140818ab8: mov      rdx, rsi                                    
  000140818abb: mov      r8d, dword ptr [rdi + 0x3c]                 
  000140818abf: mov      rcx, rdi                                    
  000140818ac2: call     0x140819480                                 
  000140818ac7: jmp      0x140818ace                                 
  000140818ac9: mov      eax, dword ptr [rdi + 0x38]                 
  000140818acc: mov      dword ptr [rsi], eax                        
  000140818ace: lea      r11, [rsp + 0x70]                           
  000140818ad3: mov      rax, rsi                                    
  000140818ad6: mov      rbx, qword ptr [r11 + 0x28]                 
  000140818ada: mov      rbp, qword ptr [r11 + 0x38]                 
  000140818ade: mov      rsp, r11                                    
  000140818ae1: pop      r14                                         
  000140818ae3: pop      rdi                                         
  000140818ae4: pop      rsi                                         
  000140818ae5: ret                                                  
