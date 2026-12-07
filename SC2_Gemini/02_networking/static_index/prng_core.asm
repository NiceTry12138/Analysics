
=== FUN_1401881e0 @ 0x1401881e0 [0x1401881e0..0x1401882b9, total=217B, showing=217B] ===
  0001401881e0: mov      qword ptr [rsp + 8], rbx                    
  0001401881e5: mov      qword ptr [rsp + 0x10], rdi                 
  0001401881ea: mov      edx, dword ptr [rcx + 4]                    
  0001401881ed: mov      rdi, rcx                                    
  0001401881f0: movzx    r9d, dl                                     
  0001401881f4: mov      eax, edx                                    
  0001401881f6: shr      eax, 8                                      
  0001401881f9: mov      ebx, 0xb8                                   
  0001401881fe: movzx    r8d, al                                     
  000140188202: mov      ecx, 0xfffffffc                             
  000140188207: mov      eax, edx                                    
  000140188209: mov      r11d, 0xc8                                  
  00014018820f: shr      eax, 0x18                                   
  000140188212: mov      r10d, 0xd4                                  
  000140188218: cmp      eax, 4                                      
  00014018821b: cmovae   ebx, ecx                                    
  00014018821e: mov      ecx, 0xfffffff4                             
  000140188223: add      ebx, eax                                    
  000140188225: mov      eax, edx                                    
  000140188227: and      eax, 0xff0000                               
  00014018822c: cmp      eax, 0xc0000                                
  000140188231: cmovae   r11d, ecx                                   
  000140188235: shr      edx, 0x10                                   
  000140188238: movzx    eax, dl                                     
  00014018823b: add      r11d, eax                                   
  00014018823e: mov      eax, 0xffffffe8                             
  000140188243: cmp      r8d, 0x18                                   
  000140188247: cmovae   r10d, eax                                   
  00014018824b: mov      eax, 0xffffffe4                             
  000140188250: add      r10d, r8d                                   
  000140188253: mov      r8d, 0xd8                                   
  000140188259: cmp      r9d, 0x1c                                   
  00014018825d: cmovae   r8d, eax                                    
  000140188261: movsxd   rax, ebx                                    
  000140188264: shl      ebx, 8                                      
  000140188267: add      r8d, r9d                                    
  00014018826a: or       ebx, r11d                                   
  00014018826d: lea      r9, [rip + 0x2930f6c]                         ; 0x142ab91e0 .rdata 0x142ab91e0 (u32=0x9927148e, f32=-8.6378e-24, f64=2.2938e-266)
  000140188274: shl      ebx, 8                                      
  000140188277: mov      edx, dword ptr [rax + r9]                   
  00014018827b: or       ebx, r10d                                   
  00014018827e: rol      edx, 1                                      
  000140188280: movsxd   rax, r11d                                   
  000140188283: shl      ebx, 8                                      
  000140188286: or       ebx, r8d                                    
  000140188289: mov      ecx, dword ptr [rax + r9]                   
  00014018828d: rol      ecx, 2                                      
  000140188290: xor      edx, ecx                                    
  000140188292: movsxd   rax, r10d                                   
  000140188295: mov      ecx, dword ptr [rax + r9]                   
  000140188299: movsxd   rax, r8d                                    
  00014018829c: rol      ecx, 3                                      
  00014018829f: xor      edx, ecx                                    
  0001401882a1: xor      edx, dword ptr [rax + r9]                   
  0001401882a5: add      edx, dword ptr [rdi]                        
  0001401882a7: mov      dword ptr [rdi + 4], ebx                    
  0001401882aa: mov      eax, edx                                    
  0001401882ac: mov      rbx, qword ptr [rsp + 8]                    
  0001401882b1: mov      dword ptr [rdi], edx                        
  0001401882b3: mov      rdi, qword ptr [rsp + 0x10]                 
  0001401882b8: ret                                                  

=== 0x140188830 [no .pdata, showing=120B] ===
  000140188830: mov      dword ptr [rcx], edx                        
  000140188832: mov      r9d, edx                                    
  000140188835: mov      r10, rcx                                    
  000140188838: mov      eax, 0x22b63cbf                             
  00014018883d: mul      edx                                         
  00014018883f: mov      r8d, r9d                                    
  000140188842: mov      ecx, r9d                                    
  000140188845: shr      edx, 3                                      
  000140188848: imul     eax, edx, 0x3b                              
  00014018884b: sub      r8d, eax                                    
  00014018884e: mov      eax, 0x4325c53f                             
  000140188853: mul      r9d                                         
  000140188856: shl      r8d, 0xa                                    
  00014018885a: shr      edx, 4                                      
  00014018885d: imul     eax, edx, 0x3d                              
  000140188860: sub      ecx, eax                                    
  000140188862: mov      eax, 0x3521cfb3                             
  000140188867: mul      r9d                                         
  00014018886a: shl      ecx, 2                                      
  00014018886d: mov      eax, r9d                                    
  000140188870: sub      eax, edx                                    
  000140188872: or       r8d, ecx                                    
  000140188875: shr      eax, 1                                      
  000140188877: mov      ecx, r9d                                    
  00014018887a: add      eax, edx                                    
  00014018887c: shr      eax, 5                                      
  00014018887f: imul     eax, eax, 0x35                              
  000140188882: sub      ecx, eax                                    
  000140188884: mov      eax, 0xae4c415d                             
  000140188889: mul      r9d                                         
  00014018888c: shl      ecx, 0x12                                   
  00014018888f: shr      edx, 5                                      
  000140188892: or       r8d, ecx                                    
  000140188895: imul     eax, edx, 0x11                              
  000140188898: add      eax, r9d                                    
  00014018889b: shl      eax, 0x1a                                   
  00014018889e: or       r8d, eax                                    
  0001401888a1: mov      dword ptr [r10 + 4], r8d                    
  0001401888a5: ret                                                  
  0001401888a6: int3                                                 
  0001401888a7: int3                                                 
