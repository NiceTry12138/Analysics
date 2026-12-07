
=== FUN_1408ecd23 @ 0x1408ecd23 [0x1408ecd23..0x1408ed11e, total=1019B, showing=1019B] ===
  0001408ecd23: movaps   xmmword ptr [rsp + 0x7f0], xmm6             
  0001408ecd2b: mov      ecx, dword ptr [rax + 0x140]                
  0001408ecd31: mov      rax, qword ptr [rdi]                        
  0001408ecd34: mov      dword ptr [rsp + 0x70], ecx                 
  0001408ecd38: cmp      rax, r12                                    
  0001408ecd3b: je       0x1408ecdf2                                 
  0001408ecd41: mov      dword ptr [rsp + 0x70], r13d                
  0001408ecd46: mov      r15, qword ptr [rbp + 0x750]                
  0001408ecd4d: movzx    eax, byte ptr [rax + 0x44]                  
  0001408ecd51: lea      rcx, [rbp + 0xc0]                           
  0001408ecd58: mov      r9d, edx                                    
  0001408ecd5b: mov      byte ptr [rsp + 0x32], al                   
  0001408ecd5f: mov      rdx, r12                                    
  0001408ecd62: mov      dword ptr [rbp - 0x50], r13d                
  0001408ecd66: mov      r8d, ebx                                    
  0001408ecd69: mov      dword ptr [rbp - 0x48], r13d                
  0001408ecd6d: mov      qword ptr [rbp - 0x40], r13                 
  0001408ecd71: mov      dword ptr [rbp - 0x44], 0xa                 
  0001408ecd78: call     0x140574500                                   ; FUN_140574500 (504B)
  0001408ecd7d: cmp      byte ptr [rsp + 0x30], r13b                 
  0001408ecd82: je       0x1408ecd9e                                 
  0001408ecd84: movups   xmm0, xmmword ptr [rbp + 0x10]              
  0001408ecd88: mov      rdx, qword ptr [rdi]                        
  0001408ecd8b: lea      rcx, [rbp + 0xc0]                           
  0001408ecd92: movups   xmmword ptr [rbp + 0x128], xmm0             
  0001408ecd99: call     0x140595610                                   ; FUN_140595610 (78B)
  0001408ecd9e: mov      r9, qword ptr [rbp + 0x758]                 
  0001408ecda5: mov      ebx, r13d                                   
  0001408ecda8: movaps   xmm6, xmmword ptr [rbp - 0x20]              
  0001408ecdac: mov      dword ptr [rbp - 0x7c], r13d                
  0001408ecdb0: mov      dword ptr [rsp + 0x34], ebx                 
  0001408ecdb4: cmp      qword ptr [r9 + 0x10], rbx                  
  0001408ecdb8: je       0x1408ecead                                 
  0001408ecdbe: mov      ecx, dword ptr [r9 + 0x18]                  
  0001408ecdc2: movdqa   xmmword ptr [rbp - 0x20], xmm6              
  0001408ecdc7: cmp      ecx, 5                                      
  0001408ecdca: jl       0x1408ecdd0                                 
  0001408ecdcc: mov      ecx, dword ptr [r9 + 4]                     
  0001408ecdd0: test     ecx, ecx                                    
  0001408ecdd2: je       0x1408ece35                                 
  0001408ecdd4: sub      ecx, 1                                      
  0001408ecdd7: je       0x1408ece35                                 
  0001408ecdd9: sub      ecx, 1                                      
  0001408ecddc: je       0x1408ece24                                 
  0001408ecdde: sub      ecx, 1                                      
  0001408ecde1: je       0x1408ece13                                 
  0001408ecde3: cmp      ecx, 1                                      
  0001408ecde6: je       0x1408ece13                                 
  0001408ecde8: xorps    xmm0, xmm0                                  
  0001408ecdeb: movdqu   xmmword ptr [rbp - 0x70], xmm0              
  0001408ecdf0: jmp      0x1408ece48                                 
  0001408ecdf2: cmp      ecx, 2                                      
  0001408ecdf5: jne      0x1408ecd46                                 
  0001408ecdfb: mov      r15, qword ptr [rbp + 0x750]                
  0001408ece02: test     byte ptr [r15 + 0x40], 0x30                 
  0001408ece07: cmove    ecx, edx                                    
  0001408ece0a: mov      dword ptr [rsp + 0x70], ecx                 
  0001408ece0e: jmp      0x1408ecd4d                                 
  0001408ece13: mov      rax, qword ptr [r15 + 8]                    
  0001408ece17: shl      rax, 5                                      
  0001408ece1b: movups   xmm0, xmmword ptr [rax + 0xf0]              
  0001408ece22: jmp      0x1408ece44                                 
  0001408ece24: mov      rax, qword ptr [r15 + 8]                    
  0001408ece28: shl      rax, 5                                      
  0001408ece2c: movups   xmm0, xmmword ptr [rax + 0x100]             
  0001408ece33: jmp      0x1408ece44                                 
  0001408ece35: mov      rax, qword ptr [r15 + 8]                    
  0001408ece39: shl      rax, 5                                      
  0001408ece3d: movups   xmm0, xmmword ptr [rax + 0x110]             
  0001408ece44: movups   xmmword ptr [rbp - 0x70], xmm0              
  0001408ece48: lea      rdx, [rbp - 0x70]                           
  0001408ece4c: lea      rcx, [rbp - 0x20]                           
  0001408ece50: call     0x1408c4210                                 
  0001408ece55: mov      rdx, qword ptr [rbp + 0x758]                
  0001408ece5c: lea      r9, [rbp - 0x38]                            
  0001408ece60: mov      r8, qword ptr [rdi]                         
  0001408ece63: lea      rcx, [rbp - 0x20]                           
  0001408ece67: movabs   rax, 0x3fffffffffffffff                     
  0001408ece71: mov      qword ptr [rbp - 0x38], rax                 
  0001408ece75: lea      rax, [rip + 0x32c6d88]                        ; 0x143bb3c04 DAT_143bb3c04 (.data, init=0x3f8000000000000f)
  0001408ece7c: mov      rdx, qword ptr [rdx + 0x10]                 
  0001408ece80: mov      qword ptr [rsp + 0x20], rax                 
  0001408ece85: call     0x14054e800                                   ; FUN_14054e800 (34B)
  0001408ece8a: mov      r9, qword ptr [rbp + 0x758]                 
  0001408ece91: test     al, al                                      
  0001408ece93: je       0x1408ecead                                 
  0001408ece95: mov      rax, qword ptr [r9 + 0x10]                  
  0001408ece99: mov      ebx, 1                                      
  0001408ece9e: mov      qword ptr [rbp + 0x70], rax                 
  0001408ecea2: mov      eax, dword ptr [r9 + 0x18]                  
  0001408ecea6: mov      dword ptr [rbp + 0x58], eax                 
  0001408ecea9: mov      dword ptr [rsp + 0x34], ebx                 
  0001408ecead: mov      rax, qword ptr [rbp + 0x38]                 
  0001408eceb1: movzx    edi, byte ptr [rsp + 0x30]                  
  0001408eceb6: test     rax, rax                                    
  0001408eceb9: je       0x1408ecedf                                 
  0001408ecebb: cmp      rax, qword ptr [r9 + 0x10]                  
  0001408ecebf: je       0x1408ed0d1                                 
  0001408ecec5: mov      ecx, ebx                                    
  0001408ecec7: inc      ebx                                         
  0001408ecec9: mov      dword ptr [rsp + 0x34], ebx                 
  0001408ececd: mov      qword ptr [rbp + rcx*8 + 0x70], rax         
  0001408eced2: mov      eax, dword ptr [r9 + 4]                     
  0001408eced6: mov      dword ptr [rbp + rcx*4 + 0x58], eax         
  0001408eceda: jmp      0x1408ed0d1                                 
  0001408ecedf: test     dil, dil                                    
  0001408ecee2: je       0x1408ed0d1                                 
  0001408ecee8: mov      eax, dword ptr [r9 + 0x2c]                  
  0001408eceec: lea      rdi, [r15 + 0x74]                           
  0001408ecef0: mov      r14, qword ptr [rbp]                        
  0001408ecef4: add      r15, 0x60                                   
  0001408ecef8: mov      esi, eax                                    
  0001408ecefa: mov      r12d, 4                                     
  0001408ecf00: mov      edx, dword ptr [r15]                        
  0001408ecf03: lea      eax, [rdx - 1]                              
  0001408ecf06: cmp      eax, -3                                     
  0001408ecf09: ja       0x1408ed0b3                                 
  0001408ecf0f: shr      edx, 0x12                                   
  0001408ecf12: cmp      edx, dword ptr [rip + 0x36a5f2c]              ; 0x143f92e44 DAT_143f92e44 (.bss)
  0001408ecf18: jae      0x1408ed0b3                                 
  0001408ecf1e: lea      rcx, [rip + 0x36a5f1b]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  0001408ecf25: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  0001408ecf2a: mov      rbx, r13                                    
  0001408ecf2d: mov      ecx, dword ptr [rax]                        
  0001408ecf2f: cmp      dword ptr [r15], ecx                        
  0001408ecf32: cmove    rbx, rax                                    
  0001408ecf36: test     rbx, rbx                                    
  0001408ecf39: je       0x1408ed0af                                 
  0001408ecf3f: mov      r9, qword ptr [rbp + 0x758]                 
  0001408ecf46: cmp      rbx, qword ptr [r9 + 0x10]                  
  0001408ecf4a: je       0x1408ed0af                                 
  0001408ecf50: cmp      esi, 0x16b000                               
  0001408ecf56: jge      0x1408ecf71                                 
  0001408ecf58: mov      edx, dword ptr [r9 + 0x2c]                  
  0001408ecf5c: mov      r8, rbx                                     
  0001408ecf5f: mov      rcx, qword ptr [rsp + 0x48]                 
  0001408ecf64: call     0x14057ad80                                   ; FUN_14057ad80 (34B)
  0001408ecf69: test     al, al                                      
  0001408ecf6b: je       0x1408ed0af                                 
  0001408ecf71: movsx    ecx, byte ptr [rdi]                         
  0001408ecf74: movdqa   xmmword ptr [rbp - 0x70], xmm6              
  0001408ecf79: test     ecx, ecx                                    
  0001408ecf7b: je       0x1408ecfc3                                 
  0001408ecf7d: sub      ecx, 1                                      
  0001408ecf80: je       0x1408ecfc3                                 
  0001408ecf82: sub      ecx, 1                                      
  0001408ecf85: je       0x1408ecfaf                                 
  0001408ecf87: sub      ecx, 1                                      
  0001408ecf8a: je       0x1408ecf9b                                 
  0001408ecf8c: cmp      ecx, 1                                      
  0001408ecf8f: je       0x1408ecf9b                                 
  0001408ecf91: xorps    xmm0, xmm0                                  
  0001408ecf94: movdqu   xmmword ptr [rbp - 0x20], xmm0              
  0001408ecf99: jmp      0x1408ecfd9                                 
  0001408ecf9b: mov      rax, qword ptr [rbp - 0x58]                 
  0001408ecf9f: mov      rax, qword ptr [rax]                        
  0001408ecfa2: shl      rax, 5                                      
  0001408ecfa6: movups   xmm0, xmmword ptr [rax + 0xf0]              
  0001408ecfad: jmp      0x1408ecfd5                                 
  0001408ecfaf: mov      rax, qword ptr [rbp - 0x58]                 
  0001408ecfb3: mov      rax, qword ptr [rax]                        
  0001408ecfb6: shl      rax, 5                                      
  0001408ecfba: movups   xmm0, xmmword ptr [rax + 0x100]             
  0001408ecfc1: jmp      0x1408ecfd5                                 
  0001408ecfc3: mov      rax, qword ptr [rbp - 0x58]                 
  0001408ecfc7: mov      rax, qword ptr [rax]                        
  0001408ecfca: shl      rax, 5                                      
  0001408ecfce: movups   xmm0, xmmword ptr [rax + 0x110]             
  0001408ecfd5: movups   xmmword ptr [rbp - 0x20], xmm0              
  0001408ecfd9: mov      rcx, qword ptr [rbp - 0x68]                 
  0001408ecfdd: mov      rdx, r14                                    
  0001408ecfe0: or       rdx, qword ptr [rbp - 0x20]                 
  0001408ecfe4: or       rcx, qword ptr [rbp - 0x18]                 
  0001408ecfe8: mov      qword ptr [rbp - 0x70], rdx                 
  0001408ecfec: mov      qword ptr [rbp - 0x68], rcx                 
  0001408ecff0: test     rdx, rdx                                    
  0001408ecff3: je       0x1408ed044                                 
  0001408ecff5: movzx    eax, dl                                     
  0001408ecff8: shr      al, 1                                       
  0001408ecffa: test     al, 1                                       
  0001408ecffc: je       0x1408ed006                                 
  0001408ecffe: or       rcx, 0x1c                                   
  0001408ed002: mov      qword ptr [rbp - 0x68], rcx                 
  0001408ed006: movzx    eax, dl                                     
  0001408ed009: shr      al, 2                                       
  0001408ed00c: test     al, 1                                       
  0001408ed00e: je       0x1408ed018                                 
  0001408ed010: or       rcx, 0x1a                                   
  0001408ed014: mov      qword ptr [rbp - 0x68], rcx                 
  0001408ed018: movzx    eax, dl                                     
  0001408ed01b: shr      al, 3                                       
  0001408ed01e: test     al, 1                                       
  0001408ed020: je       0x1408ed02a                                 
  0001408ed022: or       rcx, 0x16                                   
  0001408ed026: mov      qword ptr [rbp - 0x68], rcx                 
  0001408ed02a: movzx    eax, dl                                     
  0001408ed02d: shr      al, 4                                       
  0001408ed030: test     al, 1                                       
  0001408ed032: je       0x1408ed03c                                 
  0001408ed034: or       rcx, 0xe                                    
  0001408ed038: mov      qword ptr [rbp - 0x68], rcx                 
  0001408ed03c: and      rdx, 0xffffffffffffffe1                     
  0001408ed040: mov      qword ptr [rbp - 0x70], rdx                 
  0001408ed044: movabs   rax, 0x3fffffffffffffff                     
  0001408ed04e: lea      r9, [rbp - 0x38]                            
  0001408ed052: mov      qword ptr [rbp - 0x38], rax                 
  0001408ed056: lea      rcx, [rbp - 0x70]                           
  0001408ed05a: lea      rax, [rip + 0x32c6ba3]                        ; 0x143bb3c04 DAT_143bb3c04 (.data, init=0x3f8000000000000f)
  0001408ed061: mov      rdx, rbx                                    
  0001408ed064: mov      qword ptr [rsp + 0x20], rax                 
  0001408ed069: mov      rax, qword ptr [rsp + 0x78]                 
  0001408ed06e: mov      r8, qword ptr [rax]                         
  0001408ed071: call     0x14054e800                                   ; FUN_14054e800 (34B)
  0001408ed076: test     al, al                                      
  0001408ed078: je       0x1408ed0af                                 
  0001408ed07a: movzx    edx, byte ptr [rsp + 0x32]                  
  0001408ed07f: lea      r8, [rip + 0x32c6b7e]                         ; 0x143bb3c04 DAT_143bb3c04 (.data, init=0x3f8000000000000f)
  0001408ed086: mov      rcx, rbx                                    
  0001408ed089: call     0x140587cd0                                   ; FUN_140587cd0 (54B)
  0001408ed08e: cmp      eax, 4                                      
  0001408ed091: jne      0x1408ed0af                                 
  0001408ed093: mov      ecx, dword ptr [rsp + 0x34]                 
  0001408ed097: movsx    eax, byte ptr [rdi]                         
  0001408ed09a: mov      qword ptr [rbp + rcx*8 + 0x70], rbx         
  0001408ed09f: mov      ebx, dword ptr [rsp + 0x34]                 
  0001408ed0a3: inc      ebx                                         
  0001408ed0a5: mov      dword ptr [rbp + rcx*4 + 0x58], eax         
  0001408ed0a9: mov      dword ptr [rsp + 0x34], ebx                 
  0001408ed0ad: jmp      0x1408ed0b3                                 
  0001408ed0af: mov      ebx, dword ptr [rsp + 0x34]                 
  0001408ed0b3: add      r15, 4                                      
  0001408ed0b7: inc      rdi                                         
  0001408ed0ba: sub      r12, 1                                      
  0001408ed0be: jne      0x1408ecf00                                 
  0001408ed0c4: mov      esi, dword ptr [rsp + 0x38]                 
  0001408ed0c8: mov      r14d, dword ptr [rbp - 0x5c]                
  0001408ed0cc: movzx    edi, byte ptr [rsp + 0x30]                  
  0001408ed0d1: movzx    edx, byte ptr [rsp + 0x32]                  
  0001408ed0d6: lea      rcx, [rbp + 0x10]                           
  0001408ed0da: mov      dword ptr [rsp + 0x38], r13d                
  0001408ed0df: call     0x14054f640                                 
  0001408ed0e4: mov      r12, qword ptr [rsp + 0x78]                 
  0001408ed0e9: mov      dword ptr [rbp - 0x28], eax                 
  0001408ed0ec: mov      rcx, qword ptr [r12]                        
  0001408ed0f0: call     0x14057c330                                   ; FUN_14057c330 (103B)
  0001408ed0f5: mov      ecx, dword ptr [rip + 0x36a23a5]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001408ed0fb: lea      r9, [rip - 0x8ed102]                          ; 0x140000000 
  0001408ed102: movaps   xmm6, xmmword ptr [rsp + 0x7f0]             
  0001408ed10a: add      rax, 0x110                                  
  0001408ed110: mov      qword ptr [rsp + 0x58], r13                 
  0001408ed115: cmp      ecx, 0xf                                    
  0001408ed118: ja       0x1408ed236                                 
