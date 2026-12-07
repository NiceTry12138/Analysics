
=== 0x1407295a0 [no .pdata, showing=256B] ===
  0001407295a0: mov      rcx, qword ptr [rcx + 0x190]                
  0001407295a7: jmp      0x141cd1270                                   ; FUN_141cd1270 (72B)
  0001407295ac: int3                                                 
  0001407295ad: int3                                                 
  0001407295ae: int3                                                 
  0001407295af: int3                                                 
  0001407295b0: jmp      0x140728490                                   ; FUN_140728490 (44B)
  0001407295b5: int3                                                 
  0001407295b6: int3                                                 
  0001407295b7: int3                                                 
  0001407295b8: int3                                                 
  0001407295b9: int3                                                 
  0001407295ba: int3                                                 
  0001407295bb: int3                                                 
  0001407295bc: int3                                                 
  0001407295bd: int3                                                 
  0001407295be: int3                                                 
  0001407295bf: int3                                                 
  0001407295c0: add      rcx, 0x190                                  
  0001407295c7: cmp      qword ptr [rcx], 0                          
  0001407295cb: jne      0x1407295d0                                 
  0001407295cd: xor      al, al                                      
  0001407295cf: ret                                                  
  0001407295d0: jmp      0x14216de10                                 
  0001407295d5: int3                                                 
  0001407295d6: int3                                                 
  0001407295d7: int3                                                 
  0001407295d8: int3                                                 
  0001407295d9: int3                                                 
  0001407295da: int3                                                 
  0001407295db: int3                                                 
  0001407295dc: int3                                                 
  0001407295dd: int3                                                 
  0001407295de: int3                                                 
  0001407295df: int3                                                 
  0001407295e0: sub      rsp, 0x38                                   
  0001407295e4: xor      eax, eax                                    
  0001407295e6: mov      dword ptr [rsp + 0x20], 9                   
  0001407295ee: add      rcx, 0x118                                  
  0001407295f5: mov      byte ptr [rsp + 0x24], 0                    
  0001407295fa: mov      word ptr [rsp + 0x28], ax                   
  0001407295ff: test     byte ptr [rcx + 0xc], 1                     
  000140729603: je       0x140729614                                 
  000140729605: lea      rdx, [rsp + 0x20]                           
  00014072960a: call     0x14071bb70                                   ; FUN_14071bb70 (144B)
  00014072960f: movzx    eax, word ptr [rsp + 0x28]                  
  000140729614: add      rsp, 0x38                                   
  000140729618: ret                                                  
  000140729619: int3                                                 
  00014072961a: int3                                                 
  00014072961b: int3                                                 
  00014072961c: int3                                                 
  00014072961d: int3                                                 
  00014072961e: int3                                                 
  00014072961f: int3                                                 
  000140729620: mov      qword ptr [rsp + 8], rbx                    
  000140729625: push     rdi                                         
  000140729626: sub      rsp, 0x30                                   
  00014072962a: add      rcx, 0x118                                  
  000140729631: movsxd   rbx, r8d                                    
  000140729634: mov      eax, 0x1000                                 
  000140729639: mov      dword ptr [rsp + 0x20], 0x19                
  000140729641: mov      rdi, rdx                                    
  000140729644: mov      byte ptr [rsp + 0x24], 0                    
  000140729649: mov      dword ptr [rsp + 0x28], eax                 
  00014072964d: test     byte ptr [rcx + 0xe], 1                     
  000140729651: je       0x140729661                                 
  000140729653: lea      rdx, [rsp + 0x20]                           
  000140729658: call     0x14071bb70                                   ; FUN_14071bb70 (144B)
  00014072965d: mov      eax, dword ptr [rsp + 0x28]                 
  000140729661: movsxd   rcx, eax                                    
  000140729664: mov      rax, rdi                                    
  000140729667: imul     rcx, rbx                                    
  00014072966b: mov      rbx, qword ptr [rsp + 0x40]                 
  000140729670: sar      rcx, 0xc                                    
  000140729674: mov      dword ptr [rdi], ecx                        
  000140729676: add      rsp, 0x30                                   
  00014072967a: pop      rdi                                         
  00014072967b: ret                                                  
  00014072967c: int3                                                 
  00014072967d: int3                                                 
  00014072967e: int3                                                 
  00014072967f: int3                                                 
  000140729680: sub      rsp, 0x48                                   
  000140729684: test     rcx, rcx                                    
  000140729687: je       0x14072976c                                 
  00014072968d: mov      rax, qword ptr [rcx]                        
  000140729690: test     rax, rax                                    
  000140729693: je       0x14072976c                                 
  000140729699: mov      r8, qword ptr [rax + 0x10]                  
  00014072969d: test     r8, r8                                      

=== FUN_14073ea50 @ 0x14073ea50 [0x14073ea50..0x14073ea61, total=17B, showing=17B] ===
  00014073ea50: mov      rax, rsp                                    
  00014073ea53: push     rbx                                         
  00014073ea54: sub      rsp, 0xa0                                   
  00014073ea5b: inc      dword ptr [rip + 0x3c2bb7f]                   ; 0x14436a5e0 DAT_14436a5e0 (.bss)

=== FUN_14057e190 @ 0x14057e190 [0x14057e190..0x14057e1a1, total=17B, showing=17B] ===
  00014057e190: push     rdi                                         
  00014057e192: sub      rsp, 0x40                                   
  00014057e196: or       byte ptr [rcx + 0x3b], 1                    
  00014057e19a: mov      rdi, rcx                                    
  00014057e19d: test     byte ptr [rcx + 0x35], 0x10                 
