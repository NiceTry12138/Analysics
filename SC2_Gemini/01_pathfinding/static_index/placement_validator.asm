
=== FUN_1406b2e80 @ 0x1406b2e80 [0x1406b2e80..0x1406b2f6a, total=234B, showing=234B] ===
  0001406b2e80: mov      qword ptr [rsp + 0x20], rbp                 
  0001406b2e85: mov      qword ptr [rsp + 0x10], rdx                 
  0001406b2e8a: push     rsi                                         
  0001406b2e8b: push     rdi                                         
  0001406b2e8c: push     r14                                         
  0001406b2e8e: sub      rsp, 0x30                                   
  0001406b2e92: mov      ebp, r9d                                    
  0001406b2e95: mov      rsi, r8                                     
  0001406b2e98: mov      rdi, rdx                                    
  0001406b2e9b: mov      qword ptr [rsp + 0x60], rbx                 
  0001406b2ea0: mov      r14, rcx                                    
  0001406b2ea3: mov      eax, dword ptr [r14]                        
  0001406b2ea6: inc      eax                                         
  0001406b2ea8: cmp      eax, dword ptr [r14 + 8]                    
  0001406b2eac: jbe      0x1406b2ebc                                 
  0001406b2eae: test     dword ptr [r14 + 0xc], 0x7fffffff           
  0001406b2eb6: jbe      0x1406b2f57                                 
  0001406b2ebc: mov      r8d, dword ptr [rsp + 0x5c]                 
  0001406b2ec1: mov      r9, rsi                                     
  0001406b2ec4: shr      r9, 0x20                                    
  0001406b2ec8: mov      ecx, esi                                    
  0001406b2eca: sub      r9d, r8d                                    
  0001406b2ecd: sub      ecx, edi                                    
  0001406b2ecf: movsxd   rax, r9d                                    
  0001406b2ed2: imul     rax, rax                                    
  0001406b2ed6: movsxd   rdx, ecx                                    
  0001406b2ed9: imul     rdx, rdx                                    
  0001406b2edd: add      rdx, rax                                    
  0001406b2ee0: cmp      rdx, rbp                                    
  0001406b2ee3: jb       0x1406b2f57                                 
  0001406b2ee5: test     ecx, ecx                                    
  0001406b2ee7: jns      0x1406b2eeb                                 
  0001406b2ee9: inc      ecx                                         
  0001406b2eeb: mov      eax, r9d                                    
  0001406b2eee: sar      ecx, 1                                      
  0001406b2ef0: cdq                                                  
  0001406b2ef1: add      ecx, edi                                    
  0001406b2ef3: sub      eax, edx                                    
  0001406b2ef5: mov      dword ptr [rsp + 0x50], ecx                 
  0001406b2ef9: sar      eax, 1                                      
  0001406b2efb: add      eax, r8d                                    
  0001406b2efe: mov      dword ptr [rsp + 0x20], ecx                 
  0001406b2f02: mov      dword ptr [rsp + 0x54], eax                 
  0001406b2f06: mov      rbx, qword ptr [rsp + 0x50]                 
  0001406b2f0b: mov      rax, rbx                                    
  0001406b2f0e: shr      rax, 0x20                                   
  0001406b2f12: movsxd   rdx, eax                                    
  0001406b2f15: mov      dword ptr [rsp + 0x24], eax                 
  0001406b2f19: movsxd   rax, ecx                                    
  0001406b2f1c: mov      rcx, r14                                    
  0001406b2f1f: imul     rdx, rdx                                    
  0001406b2f23: imul     rax, rax                                    
  0001406b2f27: add      rax, rdx                                    
  0001406b2f2a: lea      rdx, [rsp + 0x20]                           
  0001406b2f2f: mov      qword ptr [rsp + 0x28], rax                 
  0001406b2f34: call     0x1406b5b40                                   ; FUN_1406b5b40 (45B)
  0001406b2f39: mov      r9d, ebp                                    
  0001406b2f3c: mov      r8, rbx                                     
  0001406b2f3f: mov      rdx, rdi                                    
  0001406b2f42: mov      rcx, r14                                    
  0001406b2f45: call     0x1406b2e80                                 
  0001406b2f4a: mov      rdi, rbx                                    
  0001406b2f4d: mov      qword ptr [rsp + 0x58], rbx                 
  0001406b2f52: jmp      0x1406b2ea3                                 
  0001406b2f57: mov      rbx, qword ptr [rsp + 0x60]                 
  0001406b2f5c: mov      rbp, qword ptr [rsp + 0x68]                 
  0001406b2f61: add      rsp, 0x30                                   
  0001406b2f65: pop      r14                                         
  0001406b2f67: pop      rdi                                         
  0001406b2f68: pop      rsi                                         
  0001406b2f69: ret                                                  

=== FUN_1406b97a0 @ 0x1406b97a0 [0x1406b97a0..0x1406b9e00, total=1632B, showing=1632B] ===
  0001406b97a0: mov      qword ptr [rsp + 0x20], r9                  
  0001406b97a5: mov      qword ptr [rsp + 0x10], rdx                 
  0001406b97aa: mov      qword ptr [rsp + 8], rcx                    
  0001406b97af: push     rbp                                         
  0001406b97b0: push     rbx                                         
  0001406b97b1: push     rsi                                         
  0001406b97b2: push     rdi                                         
  0001406b97b3: push     r12                                         
  0001406b97b5: push     r13                                         
  0001406b97b7: push     r14                                         
  0001406b97b9: push     r15                                         
  0001406b97bb: lea      rbp, [rsp - 0xfa8]                          
  0001406b97c3: mov      eax, 0x10a8                                 
  0001406b97c8: call     0x141bba710                                   ; FUN_141bba710 (78B)
  0001406b97cd: sub      rsp, rax                                    
  0001406b97d0: mov      rax, qword ptr [rbp + 0x1040]               
  0001406b97d7: mov      rdi, r9                                     
  0001406b97da: mov      r15d, dword ptr [rdx]                       
  0001406b97dd: xor      r9d, r9d                                    
  0001406b97e0: mov      edx, dword ptr [rdx + 4]                    
  0001406b97e3: mov      r12d, r9d                                   
  0001406b97e6: mov      ebx, dword ptr [rbp + 0x1058]               
  0001406b97ec: sub      r15d, dword ptr [rax]                       
  0001406b97ef: sub      edx, dword ptr [rax + 4]                    
  0001406b97f2: movsxd   rcx, r15d                                   
  0001406b97f5: imul     rcx, rcx                                    
  0001406b97f9: movsxd   rax, edx                                    
  0001406b97fc: imul     rax, rax                                    
  0001406b9800: sar      rcx, 0xc                                    
  0001406b9804: sar      rax, 0xc                                    
  0001406b9808: mov      dword ptr [rsp + 0x40], 1                   
  0001406b9810: mov      dword ptr [rsp + 0x30], r9d                 
  0001406b9815: mov      dword ptr [rsp + 0x20], r9d                 
  0001406b981a: cmp      ecx, eax                                    
  0001406b981c: jl       0x1406b982e                                 
  0001406b981e: sar      r15d, 0x1f                                  
  0001406b9822: mov      r14d, r9d                                   
  0001406b9825: and      r15d, 0xfffffffe                            
  0001406b9829: inc      r15d                                        
  0001406b982c: jmp      0x1406b9842                                 
  0001406b982e: test     edx, edx                                    
  0001406b9830: mov      eax, 0xffffffff                             
  0001406b9835: mov      r14d, 1                                     
  0001406b983b: mov      r15d, r9d                                   
  0001406b983e: cmovle   r14d, eax                                   
  0001406b9842: movsxd   rax, r8d                                    
  0001406b9845: imul     rax, rax                                    
  0001406b9849: mov      dword ptr [rbp + 0x1000], r14d              
  0001406b9850: mov      qword ptr [rsp + 0x68], rax                 
  0001406b9855: call     0x14055cfa0                                 
  0001406b985a: xor      r9d, r9d                                    
  0001406b985d: lea      r8, [rbp + 0x1038]                          
  0001406b9864: lea      rcx, [rsp + 0x48]                           
  0001406b9869: mov      rsi, qword ptr [rax]                        
  0001406b986c: mov      rax, qword ptr [rbp + 0x1030]               
  0001406b9873: mov      qword ptr [rsp + 0x38], rsi                 
  0001406b9878: mov      r13d, dword ptr [rax]                       
  0001406b987b: movsxd   rax, dword ptr [rbp + 0x1038]               
  0001406b9882: imul     rax, rax                                    
  0001406b9886: mov      byte ptr [rbp + 0x1038], 0x10               
  0001406b988d: sar      rax, 0xc                                    
  0001406b9891: mov      qword ptr [rsp + 0x60], rax                 
  0001406b9896: movabs   rax, 0x8000000000000000                     
  0001406b98a0: mov      qword ptr [rsp + 0x48], rax                 
  0001406b98a5: mov      rax, qword ptr [rdi]                        
  0001406b98a8: mov      rdx, rax                                    
  0001406b98ab: shl      rax, 5                                      
  0001406b98af: shr      rdx, 0x3b                                   
  0001406b98b3: mov      rax, qword ptr [rax + 0x18]                 
  0001406b98b7: mov      rdx, qword ptr [rax + rdx*8]                
  0001406b98bb: add      rdx, 0x1b8                                  
  0001406b98c2: call     0x142382480                                   ; FUN_142382480 (135B)
  0001406b98c7: mov      rax, qword ptr [rsp + 0x48]                 
  0001406b98cc: shl      rax, 5                                      
  0001406b98d0: test     rax, rax                                    
  0001406b98d3: je       0x1406b98e2                                 
  0001406b98d5: cmp      dword ptr [rax + 0x94], 4                   
  0001406b98dc: jne      0x1406b98e2                                 
  0001406b98de: xor      dl, dl                                      
  0001406b98e0: jmp      0x1406b98e4                                 
  0001406b98e2: mov      dl, 1                                       
  0001406b98e4: mov      rax, qword ptr [rdi]                        
  0001406b98e7: xor      edi, edi                                    
  0001406b98e9: mov      rcx, rax                                    
  0001406b98ec: shl      rax, 5                                      
  0001406b98f0: shr      rcx, 0x3b                                   
  0001406b98f4: mov      rax, qword ptr [rax + 0x18]                 
  0001406b98f8: mov      rcx, qword ptr [rax + rcx*8]                
  0001406b98fc: movzx    eax, dl                                     
  0001406b98ff: cmp      dword ptr [rcx + 0x250], edi                
  0001406b9905: cmovg    edi, eax                                    
  0001406b9908: mov      byte ptr [rbp + 0x1038], dil                
  0001406b990f: test     dil, dil                                    
  0001406b9912: je       0x1406b9966                                 
  0001406b9914: mov      rcx, qword ptr [rbp + 0x1008]               
  0001406b991b: call     0x14058a500                                 
  0001406b9920: mov      byte ptr [rbp + 0x1038], dil                
  0001406b9927: test     rax, rax                                    
  0001406b992a: je       0x1406b9966                                 
  0001406b992c: mov      rcx, qword ptr [rax + 0x18]                 
  0001406b9930: mov      byte ptr [rbp + 0x1038], dil                
  0001406b9937: test     rcx, rcx                                    
  0001406b993a: je       0x1406b9966                                 
  0001406b993c: mov      eax, dword ptr [rcx + 0x2074]               
  0001406b9942: cmp      dword ptr [rcx + 0x206c], eax               
  0001406b9948: jge      0x1406b995f                                 
  0001406b994a: mov      eax, dword ptr [rcx + 0x2078]               
  0001406b9950: mov      byte ptr [rbp + 0x1038], r12b               
  0001406b9957: cmp      dword ptr [rcx + 0x2070], eax               
  0001406b995d: jl       0x1406b9966                                 
  0001406b995f: mov      byte ptr [rbp + 0x1038], 1                  
  0001406b9966: mov      edx, dword ptr [rbp + 0x1060]               
  0001406b996c: lea      rcx, [rbp - 0x80]                           
  0001406b9970: call     0x14078d2c0                                 
  0001406b9975: mov      edi, dword ptr [rsp + 0x3c]                 
  0001406b9979: xor      r11d, r11d                                  
  0001406b997c: mov      qword ptr [rsp + 0x50], r11                 
  0001406b9981: mov      ecx, r11d                                   
  0001406b9984: jmp      0x1406b9990                                 
  0001406b9986: xor      r11d, r11d                                  
  0001406b9989: nop      dword ptr [rax]                             
  0001406b9990: mov      rax, qword ptr [rbp + 0x1040]               
  0001406b9997: mov      edx, dword ptr [rsp + 0x30]                 
  0001406b999b: shl      edx, 0xc                                    
  0001406b999e: shl      ecx, 0xc                                    
  0001406b99a1: add      edx, dword ptr [rax]                        
  0001406b99a3: add      ecx, dword ptr [rax + 4]                    
  0001406b99a6: mov      rax, qword ptr [rbp + 0x1020]               
  0001406b99ad: mov      dword ptr [rsp + 0x28], edx                 
  0001406b99b1: sar      edx, 0xc                                    
  0001406b99b4: mov      dword ptr [rsp + 0x2c], ecx                 
  0001406b99b8: movups   xmm0, xmmword ptr [rax]                     
  0001406b99bb: sar      ecx, 0xc                                    
  0001406b99be: movaps   xmmword ptr [rbp - 0x70], xmm0              
  0001406b99c2: mov      r9d, dword ptr [rbp - 0x68]                 
  0001406b99c6: mov      r10d, dword ptr [rbp - 0x6c]                
  0001406b99ca: add      r9d, edx                                    
  0001406b99cd: add      r10d, ecx                                   
  0001406b99d0: movd     r8d, xmm0                                   
  0001406b99d5: mov      eax, r9d                                    
  0001406b99d8: mov      dword ptr [rbp - 0x6c], r10d                
  0001406b99dc: mov      dword ptr [rbp - 0x68], r9d                 
  0001406b99e0: add      r8d, edx                                    
  0001406b99e3: mov      edx, dword ptr [rbp - 0x64]                 
  0001406b99e6: add      edx, ecx                                    
  0001406b99e8: mov      dword ptr [rbp - 0x70], r8d                 
  0001406b99ec: sub      eax, r8d                                    
  0001406b99ef: mov      dword ptr [rbp - 0x64], edx                 
  0001406b99f2: cmp      eax, 0x20                                   
  0001406b99f5: jbe      0x1406b9a12                                 
  0001406b99f7: add      r8d, r9d                                    
  0001406b99fa: jns      0x1406b99ff                                 
  0001406b99fc: inc      r8d                                         
  0001406b99ff: sar      r8d, 1                                      
  0001406b9a02: add      r8d, -0x10                                  
  0001406b9a06: mov      dword ptr [rbp - 0x70], r8d                 
  0001406b9a0a: lea      r9d, [r8 + 0x20]                            
  0001406b9a0e: mov      dword ptr [rbp - 0x68], r9d                 
  0001406b9a12: mov      eax, edx                                    
  0001406b9a14: sub      eax, r10d                                   
  0001406b9a17: cmp      eax, 0x20                                   
  0001406b9a1a: jbe      0x1406b9a36                                 
  0001406b9a1c: add      r10d, edx                                   
  0001406b9a1f: jns      0x1406b9a24                                 
  0001406b9a21: inc      r10d                                        
  0001406b9a24: sar      r10d, 1                                     
  0001406b9a27: add      r10d, -0x10                                 
  0001406b9a2b: mov      dword ptr [rbp - 0x6c], r10d                
  0001406b9a2f: lea      edx, [r10 + 0x20]                           
  0001406b9a33: mov      dword ptr [rbp - 0x64], edx                 
  0001406b9a36: mov      eax, r9d                                    
  0001406b9a39: lea      rcx, [rbp - 0x60]                           
  0001406b9a3d: sub      eax, r8d                                    
  0001406b9a40: cdqe                                                 
  0001406b9a42: sub      r10d, edx                                   
  0001406b9a45: lea      rcx, [rcx + rax*4]                          
  0001406b9a49: nop      dword ptr [rax]                             
  0001406b9a50: sub      r8d, r9d                                    
  0001406b9a53: movsxd   rax, r8d                                    
  0001406b9a56: mov      dword ptr [rcx + rax*4], r11d               
  0001406b9a5a: add      rax, 1                                      
  0001406b9a5e: js       0x1406b9a56                                 
  0001406b9a60: sub      rcx, -0x80                                  
  0001406b9a64: add      r10d, 1                                     
  0001406b9a68: jns      0x1406b9a74                                 
  0001406b9a6a: mov      r9d, dword ptr [rbp - 0x68]                 
  0001406b9a6e: mov      r8d, dword ptr [rbp - 0x70]                 
  0001406b9a72: jmp      0x1406b9a50                                 
  0001406b9a74: mov      r8, qword ptr [rbp + 0x1010]                
  0001406b9a7b: lea      r9, [rsp + 0x44]                            
  0001406b9a80: lea      rdx, [rsp + 0x50]                           
  0001406b9a85: lea      rcx, [rbp - 0x70]                           
  0001406b9a89: call     0x1406b43b0                                   ; FUN_1406b43b0 (446B)
  0001406b9a8e: test     al, al                                      
  0001406b9a90: je       0x1406b9dc1                                 
  0001406b9a96: mov      ecx, dword ptr [rsp + 0x20]                 
  0001406b9a9a: add      r12d, 2                                     
  0001406b9a9e: add      ecx, dword ptr [rbp + 0x1000]               
  0001406b9aa4: add      dword ptr [rsp + 0x30], r15d                
  0001406b9aa9: mov      eax, dword ptr [rsp + 0x40]                 
  0001406b9aad: mov      dword ptr [rsp + 0x20], ecx                 
  0001406b9ab1: cmp      r12d, eax                                   
  0001406b9ab4: jb       0x1406b9ad5                                 
  0001406b9ab6: inc      eax                                         
  0001406b9ab8: mov      dword ptr [rbp + 0x1000], r15d              
  0001406b9abf: mov      dword ptr [rsp + 0x40], eax                 
  0001406b9ac3: mov      r12d, 1                                     
  0001406b9ac9: and      eax, 1                                      
  0001406b9acc: mov      r15d, r14d                                  
  0001406b9acf: sub      r12d, eax                                   
  0001406b9ad2: neg      r15d                                        
  0001406b9ad5: mov      eax, dword ptr [rsp + 0x28]                 
  0001406b9ad9: mov      r11d, 0                                     
  0001406b9adf: mov      r14d, dword ptr [rbp + 0x1000]              
  0001406b9ae6: test     eax, eax                                    
  0001406b9ae8: js       0x1406b9990                                 
  0001406b9aee: cmp      eax, esi                                    
  0001406b9af0: jg       0x1406b9990                                 
  0001406b9af6: mov      eax, dword ptr [rsp + 0x2c]                 
  0001406b9afa: test     eax, eax                                    
  0001406b9afc: js       0x1406b9990                                 
  0001406b9b02: cmp      eax, edi                                    
  0001406b9b04: jg       0x1406b9990                                 
  0001406b9b0a: mov      r8, qword ptr [rbp + 0x1018]                
  0001406b9b11: lea      r9, [rsp + 0x44]                            
  0001406b9b16: lea      rdx, [rsp + 0x28]                           
  0001406b9b1b: lea      rcx, [rbp - 0x70]                           
  0001406b9b1f: call     0x1406b4570                                   ; FUN_1406b4570 (191B)
  0001406b9b24: mov      r8, qword ptr [rbp + 0x1020]                
  0001406b9b2b: lea      r9, [rsp + 0x44]                            
  0001406b9b30: lea      rdx, [rsp + 0x28]                           
  0001406b9b35: lea      rcx, [rbp - 0x70]                           
  0001406b9b39: call     0x1406b38e0                                   ; FUN_1406b38e0 (191B)
  0001406b9b3e: mov      edx, dword ptr [rbp - 0x70]                 
  0001406b9b41: xor      eax, eax                                    
  0001406b9b43: mov      r8d, dword ptr [rbp - 0x68]                 
  0001406b9b47: cmp      edx, r8d                                    
  0001406b9b4a: jge      0x1406b9ba5                                 
  0001406b9b4c: mov      ecx, dword ptr [rbp - 0x6c]                 
  0001406b9b4f: mov      r11d, dword ptr [rbp - 0x64]                
  0001406b9b53: cmp      ecx, r11d                                   
  0001406b9b56: jge      0x1406b9ba5                                 
  0001406b9b58: sub      r8d, edx                                    
  0001406b9b5b: lea      r9, [rbp - 0x60]                            
  0001406b9b5f: sub      r11d, ecx                                   
  0001406b9b62: xor      r10d, r10d                                  
  0001406b9b65: nop      word ptr [rax + rax]                        
  0001406b9b70: xor      ecx, ecx                                    
  0001406b9b72: mov      rdx, r9                                     
  0001406b9b75: nop      word ptr [rax + rax]                        
  0001406b9b80: or       eax, dword ptr [rdx]                        
  0001406b9b82: lea      rdx, [rdx + 4]                              
  0001406b9b86: inc      ecx                                         
  0001406b9b88: cmp      ecx, r8d                                    
  0001406b9b8b: jl       0x1406b9b80                                 
  0001406b9b8d: sub      r9, -0x80                                   
  0001406b9b91: inc      r10d                                        
  0001406b9b94: cmp      r10d, r11d                                  
  0001406b9b97: jl       0x1406b9b70                                 
  0001406b9b99: mov      ecx, dword ptr [rsp + 0x20]                 
  0001406b9b9d: test     eax, eax                                    
  0001406b9b9f: jne      0x1406b9986                                 
  0001406b9ba5: cmp      byte ptr [rbp + 0x1038], 0                  
  0001406b9bac: je       0x1406b9c4c                                 
  0001406b9bb2: mov      edx, dword ptr [rbp + 0x1060]               
  0001406b9bb8: lea      rcx, [rsp + 0x70]                           
  0001406b9bbd: call     0x14078d210                                 
  0001406b9bc2: lea      rdx, [rsp + 0x28]                           
  0001406b9bc7: lea      rcx, [rsp + 0x70]                           
  0001406b9bcc: call     0x140790890                                   ; FUN_140790890 (62B)
  0001406b9bd1: mov      r14d, dword ptr [rbp + 0x1000]              
  0001406b9bd8: mov      ecx, dword ptr [rsp + 0x20]                 
  0001406b9bdc: test     al, al                                      
  0001406b9bde: je       0x1406b9986                                 
  0001406b9be4: xor      eax, eax                                    
  0001406b9be6: lea      r9, [rsp + 0x38]                            
  0001406b9beb: mov      qword ptr [rsp + 0x38], rax                 
  0001406b9bf0: lea      rdx, [rsp + 0x28]                           
  0001406b9bf5: mov      rax, qword ptr [rbp + 0x1008]               
  0001406b9bfc: lea      rcx, [rbp - 0x80]                           
  0001406b9c00: mov      rax, qword ptr [rax]                        
  0001406b9c03: mov      r8, rax                                     
  0001406b9c06: shl      rax, 5                                      
  0001406b9c0a: shr      r8, 0x3b                                    
  0001406b9c0e: mov      rax, qword ptr [rax + 0x18]                 
  0001406b9c12: mov      r8, qword ptr [rax + r8*8]                  
  0001406b9c16: add      r8, 0x258                                   
  0001406b9c1d: call     0x140792dc0                                 
  0001406b9c22: test     al, al                                      
  0001406b9c24: je       0x1406b9c4c                                 
  0001406b9c26: mov      ecx, dword ptr [rsp + 0x3c]                 
  0001406b9c2a: xor      ecx, dword ptr [rsp + 0x2c]                 
  0001406b9c2e: mov      eax, dword ptr [rsp + 0x38]                 
  0001406b9c32: xor      eax, dword ptr [rsp + 0x28]                 
  0001406b9c36: or       ecx, eax                                    
  0001406b9c38: mov      ecx, dword ptr [rsp + 0x20]                 
  0001406b9c3c: je       0x1406b9986                                 
  0001406b9c42: mov      rax, qword ptr [rsp + 0x38]                 
  0001406b9c47: mov      qword ptr [rsp + 0x28], rax                 
  0001406b9c4c: movzx    edx, byte ptr [rbp + 0x1028]                
  0001406b9c53: cmp      dl, 0x10                                    
  0001406b9c56: je       0x1406b9c89                                 
  0001406b9c58: mov      rax, qword ptr [rsp + 0x28]                 
  0001406b9c5d: movzx    r8d, dl                                     
  0001406b9c61: mov      ecx, dword ptr [rsp + 0x28]                 
  0001406b9c65: shr      rax, 0x20                                   
  0001406b9c69: sar      eax, 0xc                                    
  0001406b9c6c: mov      edx, eax                                    
  0001406b9c6e: sar      ecx, 0xc                                    
  0001406b9c71: call     0x140599da0                                 
  0001406b9c76: mov      r14d, dword ptr [rbp + 0x1000]              
  0001406b9c7d: mov      ecx, dword ptr [rsp + 0x20]                 
  0001406b9c81: test     al, al                                      
  0001406b9c83: je       0x1406b9986                                 
  0001406b9c89: cmp      byte ptr [rbp + 0x1050], 0                  
  0001406b9c90: je       0x1406b9cbd                                 
  0001406b9c92: mov      rdx, qword ptr [rbp + 0x1048]               
  0001406b9c99: lea      r8, [rsp + 0x28]                            
  0001406b9c9e: mov      rcx, qword ptr [rip + 0x3b1f893]              ; 0x1441d9538 DAT_1441d9538 (.bss)
  0001406b9ca5: call     0x1407970a0                                   ; FUN_1407970a0 (122B)
  0001406b9caa: mov      r14d, dword ptr [rbp + 0x1000]              
  0001406b9cb1: mov      ecx, dword ptr [rsp + 0x20]                 
  0001406b9cb5: test     al, al                                      
  0001406b9cb7: je       0x1406b9986                                 
  0001406b9cbd: test     ebx, ebx                                    
  0001406b9cbf: je       0x1406b9d04                                 
  0001406b9cc1: cmp      ebx, 0x7fffffff                             
  0001406b9cc7: je       0x1406b9d04                                 
  0001406b9cc9: mov      r8d, dword ptr [rsp + 0x2c]                 
  0001406b9cce: lea      rcx, [rsp + 0x58]                           
  0001406b9cd3: mov      edx, dword ptr [rsp + 0x28]                 
  0001406b9cd7: sar      r8d, 0xc                                    
  0001406b9cdb: sar      edx, 0xc                                    
  0001406b9cde: call     0x1406db450                                 
  0001406b9ce3: mov      r14d, dword ptr [rbp + 0x1000]              
  0001406b9cea: mov      ecx, ebx                                    
  0001406b9cec: sub      ecx, dword ptr [rax]                        
  0001406b9cee: mov      eax, ecx                                    
  0001406b9cf0: mov      ecx, dword ptr [rsp + 0x20]                 
  0001406b9cf4: cdq                                                  
  0001406b9cf5: xor      eax, edx                                    
  0001406b9cf7: sub      eax, edx                                    
  0001406b9cf9: cmp      eax, 0x1000                                 
  0001406b9cfe: jge      0x1406b9986                                 
  0001406b9d04: mov      eax, dword ptr [rsp + 0x2c]                 
  0001406b9d08: mov      ecx, dword ptr [rsp + 0x28]                 
  0001406b9d0c: test     r13d, r13d                                  
  0001406b9d0f: je       0x1406b9d68                                 
  0001406b9d11: mov      rdx, qword ptr [rbp + 0x1030]               
  0001406b9d18: xor      r10d, r10d                                  
  0001406b9d1b: mov      r11, qword ptr [rdx + 0x10]                 
  0001406b9d1f: nop                                                  
  0001406b9d20: mov      edx, dword ptr [r11 + r10*8 + 4]            
  0001406b9d25: lea      r8, [r11 + r10*8]                           
  0001406b9d29: sub      edx, eax                                    
  0001406b9d2b: movsxd   r9, edx                                     
  0001406b9d2e: mov      edx, dword ptr [r8]                         
  0001406b9d31: sub      edx, ecx                                    
  0001406b9d33: imul     r9, r9                                      
  0001406b9d37: movsxd   r8, edx                                     
  0001406b9d3a: imul     r8, r8                                      
  0001406b9d3e: sar      r9, 0xc                                     
  0001406b9d42: sar      r8, 0xc                                     
  0001406b9d46: add      r8d, r9d                                    
  0001406b9d49: cmp      r8d, dword ptr [rsp + 0x60]                 
  0001406b9d4e: jle      0x1406b9d68                                 
  0001406b9d50: inc      r10d                                        
  0001406b9d53: cmp      r10d, r13d                                  
  0001406b9d56: jb       0x1406b9d20                                 
  0001406b9d58: mov      r14d, dword ptr [rbp + 0x1000]              
  0001406b9d5f: mov      ecx, dword ptr [rsp + 0x20]                 
  0001406b9d63: jmp      0x1406b9986                                 
  0001406b9d68: mov      r8, qword ptr [rbp + 0xff8]                 
  0001406b9d6f: mov      r14d, dword ptr [rbp + 0x1000]              
  0001406b9d76: sub      eax, dword ptr [r8 + 4]                     
  0001406b9d7a: sub      ecx, dword ptr [r8]                         
  0001406b9d7d: movsxd   rdx, eax                                    
  0001406b9d80: movsxd   rax, ecx                                    
  0001406b9d83: mov      ecx, dword ptr [rsp + 0x20]                 
  0001406b9d87: imul     rax, rax                                    
  0001406b9d8b: imul     rdx, rdx                                    
  0001406b9d8f: add      rax, rdx                                    
  0001406b9d92: cmp      rax, qword ptr [rsp + 0x68]                 
  0001406b9d97: ja       0x1406b9986                                 
  0001406b9d9d: mov      rcx, qword ptr [rbp + 0xff0]                
  0001406b9da4: xor      edx, edx                                    
  0001406b9da6: mov      rax, qword ptr [rsp + 0x28]                 
  0001406b9dab: mov      qword ptr [r8], rax                         
  0001406b9dae: mov      dword ptr [rcx], edx                        
  0001406b9db0: mov      rax, qword ptr [rip + 0x38354d1]              ; 0x143eef288 DAT_143eef288 (.bss)
  0001406b9db7: mov      qword ptr [rcx + 8], rdx                    
  0001406b9dbb: mov      qword ptr [rcx + 0x18], rdx                 
  0001406b9dbf: jmp      0x1406b9de5                                 
  0001406b9dc1: mov      rcx, qword ptr [rbp + 0xff0]                
  0001406b9dc8: mov      dword ptr [rcx], 0x28                       
  0001406b9dce: mov      rax, qword ptr [rip + 0x38354b3]              ; 0x143eef288 DAT_143eef288 (.bss)
  0001406b9dd5: mov      qword ptr [rcx + 8], 0                      
  0001406b9ddd: mov      qword ptr [rcx + 0x18], 0                   
  0001406b9de5: mov      qword ptr [rcx + 0x10], rax                 
  0001406b9de9: mov      rax, rcx                                    
  0001406b9dec: add      rsp, 0x10a8                                 
  0001406b9df3: pop      r15                                         
  0001406b9df5: pop      r14                                         
  0001406b9df7: pop      r13                                         
  0001406b9df9: pop      r12                                         
  0001406b9dfb: pop      rdi                                         
  0001406b9dfc: pop      rsi                                         
  0001406b9dfd: pop      rbx                                         
  0001406b9dfe: pop      rbp                                         
  0001406b9dff: ret                                                  

=== FUN_1406b7925 @ 0x1406b7925 [0x1406b7925..0x1406b9687, total=7522B, showing=7522B] ===
  0001406b7925: mov      qword ptr [rsp + 0x4268], rsi               
  0001406b792d: mov      esi, 0x7fffffff                             
  0001406b7932: mov      qword ptr [rsp + 0x4260], rdi               
  0001406b793a: mov      rdi, qword ptr [r8 + 8]                     
  0001406b793e: mov      qword ptr [rsp + 0x4258], r13               
  0001406b7946: mov      qword ptr [rbp + 0x40], rdi                 
  0001406b794a: mov      qword ptr [rbp - 0x78], rdi                 
  0001406b794e: cmp      edi, esi                                    
  0001406b7950: jne      0x1406b7968                                 
  0001406b7952: mov      rax, rdi                                    
  0001406b7955: shr      rax, 0x20                                   
  0001406b7959: cmp      eax, esi                                    
  0001406b795b: jne      0x1406b7968                                 
  0001406b795d: mov      rdi, qword ptr [rdx]                        
  0001406b7960: mov      qword ptr [rbp + 0x40], rdi                 
  0001406b7964: mov      qword ptr [rbp - 0x78], rdi                 
  0001406b7968: mov      rax, qword ptr [r8 + 0x10]                  
  0001406b796c: mov      qword ptr [rbp + 0x48], rax                 
  0001406b7970: cmp      eax, esi                                    
  0001406b7972: jne      0x1406b7983                                 
  0001406b7974: shr      rax, 0x20                                   
  0001406b7978: cmp      eax, esi                                    
  0001406b797a: jne      0x1406b7983                                 
  0001406b797c: mov      rax, qword ptr [rdx]                        
  0001406b797f: mov      qword ptr [rbp + 0x48], rax                 
  0001406b7983: mov      rax, qword ptr [rip + 0x3b21bae]              ; 0x1441d9538 DAT_1441d9538 (.bss)
  0001406b798a: mov      rcx, rbx                                    
  0001406b798d: mov      qword ptr [rbp + 0x50], rax                 
  0001406b7991: call     0x14058a500                                 
  0001406b7996: mov      qword ptr [rbp + 0x38], rax                 
  0001406b799a: test     rax, rax                                    
  0001406b799d: je       0x1406b79bc                                 
  0001406b799f: mov      rdx, qword ptr [rax + 0x18]                 
  0001406b79a3: test     rdx, rdx                                    
  0001406b79a6: je       0x1406b79bc                                 
  0001406b79a8: mov      ecx, dword ptr [rdx + 0x54]                 
  0001406b79ab: cmp      dword ptr [rdx + 0x4c], ecx                 
  0001406b79ae: jge      0x1406b79bc                                 
  0001406b79b0: mov      ecx, dword ptr [rdx + 0x58]                 
  0001406b79b3: mov      byte ptr [rbp - 0x7f], 1                    
  0001406b79b7: cmp      dword ptr [rdx + 0x50], ecx                 
  0001406b79ba: jl       0x1406b79c0                                 
  0001406b79bc: mov      byte ptr [rbp - 0x7f], 0                    
  0001406b79c0: mov      byte ptr [rbp + 0x41b8], 0x10               
  0001406b79c7: lea      r8, [rbp + 0x41b8]                          
  0001406b79ce: movabs   rax, 0x8000000000000000                     
  0001406b79d8: lea      rcx, [rbp + 0x30]                           
  0001406b79dc: mov      qword ptr [rbp + 0x30], rax                 
  0001406b79e0: xor      r9d, r9d                                    
  0001406b79e3: mov      rax, qword ptr [rbx]                        
  0001406b79e6: mov      rdx, rax                                    
  0001406b79e9: shl      rax, 5                                      
  0001406b79ed: shr      rdx, 0x3b                                   
  0001406b79f1: mov      rax, qword ptr [rax + 0x18]                 
  0001406b79f5: mov      rdx, qword ptr [rax + rdx*8]                
  0001406b79f9: add      rdx, 0x1b8                                  
  0001406b7a00: call     0x142382480                                   ; FUN_142382480 (135B)
  0001406b7a05: mov      rax, qword ptr [rbp + 0x30]                 
  0001406b7a09: xor      r15d, r15d                                  
  0001406b7a0c: shl      rax, 5                                      
  0001406b7a10: test     rax, rax                                    
  0001406b7a13: je       0x1406b7a20                                 
  0001406b7a15: mov      ecx, dword ptr [rax + 0x94]                 
  0001406b7a1b: mov      dword ptr [rbp - 0x1c], ecx                 
  0001406b7a1e: jmp      0x1406b7a24                                 
  0001406b7a20: mov      dword ptr [rbp - 0x1c], r15d                
  0001406b7a24: movzx    eax, byte ptr [rbx + 0x34]                  
  0001406b7a28: lea      r13, [rbx + 0x34]                           
  0001406b7a2c: shr      al, 1                                       
  0001406b7a2e: mov      qword ptr [rbp - 0x30], r13                 
  0001406b7a32: test     al, 1                                       
  0001406b7a34: jne      0x1406b7b9a                                 
  0001406b7a3a: cmp      byte ptr [rbp - 0x7f], r15b                 
  0001406b7a3e: jne      0x1406b7ba4                                 
  0001406b7a44: mov      rax, qword ptr [rbx + 0x20]                 
  0001406b7a48: test     rax, rax                                    
  0001406b7a4b: je       0x1406b963c                                 
  0001406b7a51: test     byte ptr [rax + 0x31], 2                    
  0001406b7a55: je       0x1406b963c                                 
  0001406b7a5b: cmp      byte ptr [rbx + 0x36], 0x10                 
  0001406b7a5f: jne      0x1406b963c                                 
  0001406b7a65: mov      rax, qword ptr [rip + 0x383781c]              ; 0x143eef288 DAT_143eef288 (.bss)
  0001406b7a6c: mov      rcx, qword ptr [rbp + 0x50]                 
  0001406b7a70: mov      qword ptr [rbp + 0x68], rax                 
  0001406b7a74: mov      dword ptr [rbp + 0x58], 0x28                
  0001406b7a7b: mov      qword ptr [rbp + 0x60], r15                 
  0001406b7a7f: mov      qword ptr [rbp + 0x70], r15                 
  0001406b7a83: call     0x140792790                                 
  0001406b7a88: mov      rcx, qword ptr [rbp + 0x50]                 
  0001406b7a8c: lea      rdx, [rbp + 0x110]                          
  0001406b7a93: mov      r8d, eax                                    
  0001406b7a96: call     0x140791890                                 
  0001406b7a9b: movzx    eax, byte ptr [rbp - 0x28]                  
  0001406b7a9f: lea      r8, [rip - 0x6b7aa6]                          ; 0x140000000 
  0001406b7aa6: lea      rcx, [rbp + 0x110]                          
  0001406b7aad: mov      edx, dword ptr [r8 + rax*4 + 0x4046ba0]     
  0001406b7ab5: not      edx                                         
  0001406b7ab7: call     0x1407a08c0                                   ; FUN_1407a08c0 (86B)
  0001406b7abc: mov      edx, dword ptr [rbp - 0x1c]                 
  0001406b7abf: lea      rcx, [rbp + 0x110]                          
  0001406b7ac6: call     0x1407a0d80                                   ; FUN_1407a0d80 (86B)
  0001406b7acb: lea      rcx, [rbp + 0x110]                          
  0001406b7ad2: call     0x1407928d0                                   ; FUN_1407928d0 (29B)
  0001406b7ad7: mov      r8d, eax                                    
  0001406b7ada: mov      rdx, rbx                                    
  0001406b7add: mov      rcx, r14                                    
  0001406b7ae0: call     0x1406b9e00                                   ; FUN_1406b9e00 (125B)
  0001406b7ae5: test     al, al                                      
  0001406b7ae7: je       0x1406b7b44                                 
  0001406b7ae9: mov      rbx, qword ptr [rip + 0x3837798]              ; 0x143eef288 DAT_143eef288 (.bss)
  0001406b7af0: mov      qword ptr [rbp - 0x50], r15                 
  0001406b7af4: mov      qword ptr [rbp - 0x48], rbx                 
  0001406b7af8: mov      dword ptr [rbp + 0x58], r15d                
  0001406b7afc: cmp      qword ptr [rbp + 0x68], rbx                 
  0001406b7b00: je       0x1406b7b3e                                 
  0001406b7b02: lea      rcx, [rbp - 0x50]                           
  0001406b7b06: call     0x14018b560                                 
  0001406b7b0b: mov      edx, dword ptr [rax]                        
  0001406b7b0d: lea      rcx, [rax + 8]                              
  0001406b7b11: mov      eax, dword ptr [rax + 4]                    
  0001406b7b14: shr      eax, 1                                      
  0001406b7b16: shr      edx, 2                                      
  0001406b7b19: test     al, 1                                       
  0001406b7b1b: je       0x1406b7b20                                 
  0001406b7b1d: mov      rcx, qword ptr [rcx]                        
  0001406b7b20: mov      eax, edx                                    
  0001406b7b22: lea      rdx, [rbp - 0x18]                           
  0001406b7b26: add      rax, rcx                                    
  0001406b7b29: mov      qword ptr [rbp - 0x18], rcx                 
  0001406b7b2d: lea      rcx, [rbp + 0x60]                           
  0001406b7b31: mov      qword ptr [rbp - 0x10], rax                 
  0001406b7b35: mov      qword ptr [rbp + 0x68], rbx                 
  0001406b7b39: call     0x14018a9f0                                   ; FUN_14018a9f0 (66B)
  0001406b7b3e: mov      qword ptr [rbp + 0x70], r15                 
  0001406b7b42: jmp      0x1406b7b48                                 
  0001406b7b44: mov      r15, qword ptr [rbp + 0x70]                 
  0001406b7b48: mov      eax, dword ptr [rbp + 0x58]                 
  0001406b7b4b: lea      rbx, [rbp + 0x290]                          
  0001406b7b52: mov      dword ptr [r12], eax                        
  0001406b7b56: mov      edi, 0xb                                    
  0001406b7b5b: mov      rax, qword ptr [rbp + 0x60]                 
  0001406b7b5f: mov      qword ptr [r12 + 8], rax                    
  0001406b7b64: mov      rax, qword ptr [rbp + 0x68]                 
  0001406b7b68: mov      qword ptr [r12 + 0x10], rax                 
  0001406b7b6d: mov      qword ptr [r12 + 0x18], r15                 
  0001406b7b72: nop      dword ptr [rax]                             
  0001406b7b76: nop      word ptr [rax + rax]                        
  0001406b7b80: sub      rbx, 0x20                                   
  0001406b7b84: xor      r8d, r8d                                    
  0001406b7b87: xor      edx, edx                                    
  0001406b7b89: mov      rcx, rbx                                    
  0001406b7b8c: call     qword ptr [rbx - 8]                         
  0001406b7b8f: sub      rdi, 1                                      
  0001406b7b93: jne      0x1406b7b80                                 
  0001406b7b95: jmp      0x1406b966f                                 
  0001406b7b9a: cmp      byte ptr [rbp - 0x7f], r15b                 
  0001406b7b9e: je       0x1406b963c                                 
  0001406b7ba4: mov      rax, qword ptr [rbp + 0x38]                 
  0001406b7ba8: mov      dword ptr [rbp + 0x58], r15d                
  0001406b7bac: mov      dword ptr [rbp - 0x20], 1                   
  0001406b7bb3: test     rax, rax                                    
  0001406b7bb6: je       0x1406b7bfc                                 
  0001406b7bb8: cmp      qword ptr [rax + 0x20], r15                 
  0001406b7bbc: je       0x1406b7bfc                                 
  0001406b7bbe: mov      rcx, rbx                                    
  0001406b7bc1: call     0x14058a500                                 
  0001406b7bc6: test     rax, rax                                    
  0001406b7bc9: je       0x1406b7bfc                                 
  0001406b7bcb: mov      rcx, qword ptr [rax + 0x18]                 
  0001406b7bcf: test     rcx, rcx                                    
  0001406b7bd2: je       0x1406b7bfc                                 
  0001406b7bd4: mov      rax, qword ptr [r14]                        
  0001406b7bd7: mov      r13, qword ptr [rbp + 0x38]                 
  0001406b7bdb: mov      qword ptr [rbp - 0x50], rax                 
  0001406b7bdf: mov      rax, qword ptr [rbx + 0x28]                 
  0001406b7be3: mov      qword ptr [rbp - 0x48], rcx                 
  0001406b7be7: movups   xmm0, xmmword ptr [rbp - 0x50]              
  0001406b7beb: mov      dword ptr [rbp + 0x58], 1                   
  0001406b7bf2: mov      qword ptr [rbp - 0x18], rax                 
  0001406b7bf6: movups   xmmword ptr [rbp + 0x60], xmm0              
  0001406b7bfa: jmp      0x1406b7c19                                 
  0001406b7bfc: mov      rax, qword ptr [rbx + 0x28]                 
  0001406b7c00: mov      qword ptr [rbp - 0x30], r13                 
  0001406b7c04: mov      r13, qword ptr [rbp + 0x38]                 
  0001406b7c08: mov      qword ptr [rbp - 0x18], rax                 
  0001406b7c0c: mov      byte ptr [rbp - 0x7e], 1                    
  0001406b7c10: test     r13, r13                                    
  0001406b7c13: je       0x1406b7cca                                 
  0001406b7c19: mov      rcx, qword ptr [r13 + 0x18]                 
  0001406b7c1d: test     rcx, rcx                                    
  0001406b7c20: je       0x1406b7ca8                                 
  0001406b7c26: mov      r8, r14                                     
  0001406b7c29: lea      rdx, [rbp + 0x41b8]                         
  0001406b7c30: call     0x1406bbea0                                 
  0001406b7c35: mov      rcx, qword ptr [rax]                        
  0001406b7c38: mov      qword ptr [r14], rcx                        
  0001406b7c3b: mov      rdx, qword ptr [r13 + 0x18]                 
  0001406b7c3f: mov      eax, dword ptr [rdx + 0x2074]               
  0001406b7c45: sub      eax, dword ptr [rdx + 0x206c]               
  0001406b7c4b: je       0x1406b7ca4                                 
  0001406b7c4d: mov      ecx, dword ptr [rdx + 0x2078]               
  0001406b7c53: sub      ecx, dword ptr [rdx + 0x2070]               
  0001406b7c59: je       0x1406b7ca4                                 
  0001406b7c5b: neg      eax                                         
  0001406b7c5d: neg      ecx                                         
  0001406b7c5f: shl      eax, 0xb                                    
  0001406b7c62: and      eax, 0x800                                  
  0001406b7c67: shl      ecx, 0xb                                    
  0001406b7c6a: sub      edi, eax                                    
  0001406b7c6c: and      ecx, 0x800                                  
  0001406b7c72: add      edi, 0x800                                  
  0001406b7c78: and      edi, 0xfffff000                             
  0001406b7c7e: or       edi, eax                                    
  0001406b7c80: mov      eax, dword ptr [rbp - 0x74]                 
  0001406b7c83: sub      eax, ecx                                    
  0001406b7c85: mov      dword ptr [rbp + 0x41b8], edi               
  0001406b7c8b: add      eax, 0x800                                  
  0001406b7c90: and      eax, 0xfffff000                             
  0001406b7c95: or       eax, ecx                                    
  0001406b7c97: mov      dword ptr [rbp + 0x41bc], eax               
  0001406b7c9d: mov      rdi, qword ptr [rbp + 0x41b8]               
  0001406b7ca4: mov      qword ptr [rbp + 0x40], rdi                 
  0001406b7ca8: mov      rax, qword ptr [r13 + 0x20]                 
  0001406b7cac: mov      byte ptr [rbp - 0x7e], 1                    
  0001406b7cb0: test     rax, rax                                    
  0001406b7cb3: je       0x1406b7cca                                 
  0001406b7cb5: mov      rax, qword ptr [rax + 0x30]                 
  0001406b7cb9: shl      rax, 5                                      
  0001406b7cbd: movzx    ecx, byte ptr [rax + 0x8c]                  
  0001406b7cc4: and      cl, 1                                       
  0001406b7cc7: mov      byte ptr [rbp - 0x7e], cl                   
  0001406b7cca: mov      edx, dword ptr [rbx + 0x30]                 
  0001406b7ccd: cmp      edx, 0x16b000                               
  0001406b7cd3: jge      0x1406b7e3f                                 
  0001406b7cd9: mov      rax, qword ptr [rbx]                        
  0001406b7cdc: mov      r8d, edi                                    
  0001406b7cdf: mov      rcx, rax                                    
  0001406b7ce2: shl      rax, 5                                      
  0001406b7ce6: shr      rcx, 0x3b                                   
  0001406b7cea: mov      rax, qword ptr [rax + 0x18]                 
  0001406b7cee: mov      rcx, qword ptr [rax + rcx*8]                
  0001406b7cf2: mov      eax, dword ptr [rcx + 0x258]                
  0001406b7cf8: cmp      eax, edx                                    
  0001406b7cfa: mov      rcx, rdi                                    
  0001406b7cfd: cmovl    eax, edx                                    
  0001406b7d00: shr      rcx, 0x20                                   
  0001406b7d04: sub      r8d, eax                                    
  0001406b7d07: mov      ebx, ecx                                    
  0001406b7d09: sub      ebx, eax                                    
  0001406b7d0b: sar      r8d, 0xc                                    
  0001406b7d0f: sar      ebx, 0xc                                    
  0001406b7d12: mov      r13d, r8d                                   
  0001406b7d15: lea      r11d, [rax + 0xfff]                         
  0001406b7d1c: mov      dword ptr [rbp - 0x50], r8d                 
  0001406b7d20: add      eax, 0xfff                                  
  0001406b7d25: mov      dword ptr [rbp - 0x4c], ebx                 
  0001406b7d28: add      eax, ecx                                    
  0001406b7d2a: add      r11d, edi                                   
  0001406b7d2d: sar      eax, 0xc                                    
  0001406b7d30: sar      r11d, 0xc                                   
  0001406b7d34: mov      dword ptr [rbp - 0x44], eax                 
  0001406b7d37: mov      ecx, r11d                                   
  0001406b7d3a: mov      dword ptr [rbp - 0x48], r11d                
  0001406b7d3e: sub      ecx, r8d                                    
  0001406b7d41: mov      dword ptr [rbp + 0x41b8], eax               
  0001406b7d47: movups   xmm0, xmmword ptr [rbp - 0x50]              
  0001406b7d4b: movaps   xmmword ptr [rbp + 0x2130], xmm0            
  0001406b7d52: cmp      ecx, 0x20                                   
  0001406b7d55: jbe      0x1406b7d78                                 
  0001406b7d57: lea      eax, [r11 + r8]                             
  0001406b7d5b: cdq                                                  
  0001406b7d5c: sub      eax, edx                                    
  0001406b7d5e: sar      eax, 1                                      
  0001406b7d60: lea      r13d, [rax - 0x10]                          
  0001406b7d64: lea      r10d, [r13 + 0x20]                          
  0001406b7d68: mov      dword ptr [rbp + 0x2130], r13d              
  0001406b7d6f: mov      dword ptr [rbp + 0x2138], r10d              
  0001406b7d76: jmp      0x1406b7d7f                                 
  0001406b7d78: mov      r10d, dword ptr [rbp + 0x2138]              
  0001406b7d7f: mov      r14d, dword ptr [rbp + 0x213c]              
  0001406b7d86: mov      eax, r14d                                   
  0001406b7d89: mov      r9d, dword ptr [rbp + 0x2134]               
  0001406b7d90: sub      eax, r9d                                    
  0001406b7d93: cmp      eax, 0x20                                   
  0001406b7d96: jbe      0x1406b7db7                                 
  0001406b7d98: lea      eax, [r9 + r14]                             
  0001406b7d9c: cdq                                                  
  0001406b7d9d: sub      eax, edx                                    
  0001406b7d9f: sar      eax, 1                                      
  0001406b7da1: lea      r9d, [rax - 0x10]                           
  0001406b7da5: lea      r14d, [r9 + 0x20]                           
  0001406b7da9: mov      dword ptr [rbp + 0x2134], r9d               
  0001406b7db0: mov      dword ptr [rbp + 0x213c], r14d              
  0001406b7db7: mov      eax, dword ptr [rbp + 0x41b8]               
  0001406b7dbd: mov      dword ptr [rbp - 0x44], eax                 
  0001406b7dc0: mov      dword ptr [rbp - 0x50], r8d                 
  0001406b7dc4: mov      dword ptr [rbp - 0x4c], ebx                 
  0001406b7dc7: mov      dword ptr [rbp - 0x48], r11d                
  0001406b7dcb: movups   xmm0, xmmword ptr [rbp - 0x50]              
  0001406b7dcf: movaps   xmmword ptr [rbp + 0x110], xmm0             
  0001406b7dd6: cmp      ecx, 0x20                                   
  0001406b7dd9: jbe      0x1406b7dfb                                 
  0001406b7ddb: lea      eax, [r11 + r8]                             
  0001406b7ddf: cdq                                                  
  0001406b7de0: sub      eax, edx                                    
  0001406b7de2: sar      eax, 1                                      
  0001406b7de4: lea      r8d, [rax - 0x10]                           
  0001406b7de8: lea      ebx, [r8 + 0x20]                            
  0001406b7dec: mov      dword ptr [rbp + 0x110], r8d                
  0001406b7df3: mov      dword ptr [rbp + 0x118], ebx                
  0001406b7df9: jmp      0x1406b7e08                                 
  0001406b7dfb: mov      ebx, dword ptr [rbp + 0x118]                
  0001406b7e01: mov      r8d, dword ptr [rbp + 0x110]                
  0001406b7e08: mov      ecx, dword ptr [rbp + 0x11c]                
  0001406b7e0e: mov      eax, ecx                                    
  0001406b7e10: mov      r11d, dword ptr [rbp + 0x114]               
  0001406b7e17: sub      eax, r11d                                   
  0001406b7e1a: cmp      eax, 0x20                                   
  0001406b7e1d: jbe      0x1406b7ee4                                 
  0001406b7e23: lea      eax, [r11 + rcx]                            
  0001406b7e27: cdq                                                  
  0001406b7e28: sub      eax, edx                                    
  0001406b7e2a: sar      eax, 1                                      
  0001406b7e2c: lea      r11d, [rax - 0x10]                          
  0001406b7e30: lea      ecx, [r11 + 0x20]                           
  0001406b7e34: mov      dword ptr [rbp + 0x11c], ecx                
  0001406b7e3a: jmp      0x1406b7edd                                 
  0001406b7e3f: mov      rcx, rdi                                    
  0001406b7e42: mov      edx, edi                                    
  0001406b7e44: sar      edx, 0xc                                    
  0001406b7e47: mov      dword ptr [rbp + 0x41b8], edx               
  0001406b7e4d: shr      rcx, 0x20                                   
  0001406b7e51: sar      ecx, 0xc                                    
  0001406b7e54: lea      r8d, [rdx - 0x10]                           
  0001406b7e58: mov      dword ptr [rbp + 0x41bc], ecx               
  0001406b7e5e: mov      rax, qword ptr [rbp + 0x41b8]               
  0001406b7e65: lea      r10d, [r8 + 0x20]                           
  0001406b7e69: mov      qword ptr [rbp + 0x2130], rax               
  0001406b7e70: mov      ebx, r10d                                   
  0001406b7e73: mov      r9d, dword ptr [rbp + 0x2134]               
  0001406b7e7a: mov      r13d, r8d                                   
  0001406b7e7d: add      r9d, -0x10                                  
  0001406b7e81: mov      dword ptr [rbp + 0x41b8], edx               
  0001406b7e87: mov      dword ptr [rbp + 0x41bc], ecx               
  0001406b7e8d: mov      rax, qword ptr [rbp + 0x41b8]               
  0001406b7e94: mov      qword ptr [rbp + 0x110], rax                
  0001406b7e9b: mov      r11d, dword ptr [rbp + 0x114]               
  0001406b7ea2: lea      r14d, [r9 + 0x20]                           
  0001406b7ea6: add      r11d, -0x10                                 
  0001406b7eaa: mov      dword ptr [rbp + 0x2130], r8d               
  0001406b7eb1: mov      dword ptr [rbp + 0x2134], r9d               
  0001406b7eb8: mov      dword ptr [rbp + 0x2138], r10d              
  0001406b7ebf: mov      dword ptr [rbp + 0x213c], r14d              
  0001406b7ec6: lea      eax, [r11 + 0x20]                           
  0001406b7eca: mov      dword ptr [rbp + 0x110], r8d                
  0001406b7ed1: mov      dword ptr [rbp + 0x11c], eax                
  0001406b7ed7: mov      dword ptr [rbp + 0x118], ebx                
  0001406b7edd: mov      dword ptr [rbp + 0x114], r11d               
  0001406b7ee4: mov      eax, r10d                                   
  0001406b7ee7: lea      rdx, [rbp + 0x2140]                         
  0001406b7eee: sub      eax, r13d                                   
  0001406b7ef1: cdqe                                                 
  0001406b7ef3: sub      r9d, r14d                                   
  0001406b7ef6: lea      rdx, [rdx + rax*4]                          
  0001406b7efa: nop      word ptr [rax + rax]                        
  0001406b7f00: mov      eax, dword ptr [rbp + 0x2130]               
  0001406b7f06: sub      eax, r10d                                   
  0001406b7f09: movsxd   rcx, eax                                    
  0001406b7f0c: nop      dword ptr [rax]                             
  0001406b7f10: mov      dword ptr [rdx + rcx*4], r15d               
  0001406b7f14: add      rcx, 1                                      
  0001406b7f18: js       0x1406b7f10                                 
  0001406b7f1a: sub      rdx, -0x80                                  
  0001406b7f1e: add      r9d, 1                                      
  0001406b7f22: jns      0x1406b7f2d                                 
  0001406b7f24: mov      r10d, dword ptr [rbp + 0x2138]              
  0001406b7f2b: jmp      0x1406b7f00                                 
  0001406b7f2d: mov      eax, ebx                                    
  0001406b7f2f: lea      rcx, [rbp + 0x120]                          
  0001406b7f36: sub      eax, r8d                                    
  0001406b7f39: sub      r11d, dword ptr [rbp + 0x11c]               
  0001406b7f40: cdqe                                                 
  0001406b7f42: lea      rcx, [rcx + rax*4]                          
  0001406b7f46: nop      word ptr [rax + rax]                        
  0001406b7f50: sub      r8d, ebx                                    
  0001406b7f53: movsxd   rax, r8d                                    
  0001406b7f56: nop      word ptr [rax + rax]                        
  0001406b7f60: mov      dword ptr [rcx + rax*4], 3                  
  0001406b7f67: add      rax, 1                                      
  0001406b7f6b: js       0x1406b7f60                                 
  0001406b7f6d: sub      rcx, -0x80                                  
  0001406b7f71: add      r11d, 1                                     
  0001406b7f75: jns      0x1406b7f86                                 
  0001406b7f77: mov      ebx, dword ptr [rbp + 0x118]                
  0001406b7f7d: mov      r8d, dword ptr [rbp + 0x110]                
  0001406b7f84: jmp      0x1406b7f50                                 
  0001406b7f86: mov      rcx, qword ptr [rbp + 0x41b0]               
  0001406b7f8d: mov      byte ptr [rbp - 0x5c], 1                    
  0001406b7f91: mov      rax, qword ptr [rcx]                        
  0001406b7f94: mov      rcx, rax                                    
  0001406b7f97: shl      rax, 5                                      
  0001406b7f9b: shr      rcx, 0x3b                                   
  0001406b7f9f: mov      rax, qword ptr [rax + 0x18]                 
  0001406b7fa3: mov      rcx, qword ptr [rax + rcx*8]                
  0001406b7fa7: mov      eax, dword ptr [rcx + 0x48]                 
  0001406b7faa: mov      dword ptr [rbp + 0x28], eax                 
  0001406b7fad: mov      rax, qword ptr [rbp - 0x30]                 
  0001406b7fb1: movzx    eax, byte ptr [rax]                         
  0001406b7fb4: shr      al, 4                                       
  0001406b7fb7: and      al, 1                                       
  0001406b7fb9: mov      byte ptr [rbp + 0x41b8], al                 
  0001406b7fbf: mov      rax, qword ptr [rbp + 0x30]                 
  0001406b7fc3: shl      rax, 5                                      
  0001406b7fc7: test     rax, rax                                    
  0001406b7fca: je       0x1406b80d3                                 
  0001406b7fd0: cmp      dword ptr [rax + 0x94], 4                   
  0001406b7fd7: jne      0x1406b80d3                                 
  0001406b7fdd: movzx    ecx, byte ptr [rbp - 0x28]                  
  0001406b7fe1: call     0x14055cf60                                 
  0001406b7fe6: mov      r13d, dword ptr [rbp + 0x110]               
  0001406b7fed: lea      rcx, [rbp + 0x110]                          
  0001406b7ff4: mov      r11d, dword ptr [rbp + 0x114]               
  0001406b7ffb: mov      r10d, dword ptr [rax]                       
  0001406b7ffe: lea      r9, [rax + 0xc]                             
  0001406b8002: cmp      r10d, r13d                                  
  0001406b8005: mov      dword ptr [rbp - 0x64], r10d                
  0001406b8009: lea      rdx, [rax + 4]                              
  0001406b800d: cmovge   rcx, rax                                    
  0001406b8011: lea      r8, [rax + 8]                               
  0001406b8015: lea      rax, [rbp + 0x114]                          
  0001406b801c: mov      ebx, dword ptr [rcx]                        
  0001406b801e: mov      ecx, dword ptr [rdx]                        
  0001406b8020: cmp      ecx, r11d                                   
  0001406b8023: mov      dword ptr [rbp - 0x6c], ecx                 
  0001406b8026: lea      rcx, [rbp + 0x118]                          
  0001406b802d: cmovge   rax, rdx                                    
  0001406b8031: mov      r10d, dword ptr [rax]                       
  0001406b8034: mov      eax, dword ptr [r8]                         
  0001406b8037: cmp      dword ptr [rbp + 0x118], eax                
  0001406b803d: mov      eax, dword ptr [r9]                         
  0001406b8040: cmovge   rcx, r8                                     
  0001406b8044: cmp      dword ptr [rbp + 0x11c], eax                
  0001406b804a: mov      edx, dword ptr [rcx]                        
  0001406b804c: lea      rcx, [rbp + 0x11c]                          
  0001406b8053: cmovge   rcx, r9                                     
  0001406b8057: mov      r9d, dword ptr [rcx]                        
  0001406b805a: cmp      ebx, edx                                    
  0001406b805c: jge      0x1406b80c9                                 
  0001406b805e: cmp      r10d, r9d                                   
  0001406b8061: jge      0x1406b80c9                                 
  0001406b8063: sub      edx, dword ptr [rbp - 0x64]                 
  0001406b8066: lea      r8, [rbp + 0x120]                           
  0001406b806d: sub      r9d, dword ptr [rbp - 0x6c]                 
  0001406b8071: mov      eax, r10d                                   
  0001406b8074: sub      eax, r11d                                   
  0001406b8077: mov      r14d, ebx                                   
  0001406b807a: sub      r14d, dword ptr [rbp - 0x64]                
  0001406b807e: sub      ebx, r13d                                   
  0001406b8081: movsxd   rcx, eax                                    
  0001406b8084: shl      rcx, 5                                      
  0001406b8088: movsxd   rax, ebx                                    
  0001406b808b: add      rcx, rax                                    
  0001406b808e: movsxd   r11, r14d                                   
  0001406b8091: sub      rcx, r11                                    
  0001406b8094: sub      r10d, dword ptr [rbp - 0x6c]                
  0001406b8098: lea      r8, [r8 + rcx*4]                            
  0001406b809c: nop      dword ptr [rax]                             
  0001406b80a0: mov      eax, r14d                                   
  0001406b80a3: lea      rcx, [r8 + r11*4]                           
  0001406b80a7: nop      word ptr [rax + rax]                        
  0001406b80b0: inc      eax                                         
  0001406b80b2: mov      dword ptr [rcx], r15d                       
  0001406b80b5: lea      rcx, [rcx + 4]                              
  0001406b80b9: cmp      eax, edx                                    
  0001406b80bb: jl       0x1406b80b0                                 
  0001406b80bd: sub      r8, -0x80                                   
  0001406b80c1: inc      r10d                                        
  0001406b80c4: cmp      r10d, r9d                                   
  0001406b80c7: jl       0x1406b80a0                                 
  0001406b80c9: mov      rbx, qword ptr [rbp - 0x28]                 
  0001406b80cd: mov      byte ptr [rbp - 0x5c], r15b                 
  0001406b80d1: jmp      0x1406b80f9                                 
  0001406b80d3: mov      rbx, qword ptr [rbp - 0x28]                 
  0001406b80d7: movzx    ecx, bl                                     
  0001406b80da: call     0x14055cf60                                 
  0001406b80df: mov      r8, rax                                     
  0001406b80e2: lea      r9, [rip + 0x3c8c827]                         ; 0x144344910 DAT_144344910 (.bss)
  0001406b80e9: lea      rdx, [rbp - 0x70]                           
  0001406b80ed: lea      rcx, [rbp + 0x110]                          
  0001406b80f4: call     0x1406b4be0                                   ; FUN_1406b4be0 (686B)
  0001406b80f9: mov      rax, qword ptr [rbp - 0x30]                 
  0001406b80fd: movzx    eax, byte ptr [rax]                         
  0001406b8100: shr      al, 2                                       
  0001406b8103: test     al, 1                                       
  0001406b8105: je       0x1406b825d                                 
  0001406b810b: movzx    edx, bl                                     
  0001406b810e: lea      rcx, [rip + 0x3aef37b]                        ; 0x1441a7490 DAT_1441a7490 (.bss)
  0001406b8115: call     0x140597d50                                 
  0001406b811a: mov      rbx, rax                                    
  0001406b811d: call     0x14055cf30                                 
  0001406b8122: mov      r13d, dword ptr [rbp + 0x110]               
  0001406b8129: lea      rcx, [rbp + 0x110]                          
  0001406b8130: mov      r10d, dword ptr [rax]                       
  0001406b8133: lea      r9, [rax + 0xc]                             
  0001406b8137: lea      r8, [rax + 8]                               
  0001406b813b: mov      dword ptr [rbp - 0x6c], r10d                
  0001406b813f: lea      rdx, [rax + 4]                              
  0001406b8143: cmp      r10d, r13d                                  
  0001406b8146: mov      r10d, dword ptr [rbp + 0x114]               
  0001406b814d: cmovge   rcx, rax                                    
  0001406b8151: mov      eax, dword ptr [rcx]                        
  0001406b8153: mov      ecx, dword ptr [rdx]                        
  0001406b8155: cmp      ecx, r10d                                   
  0001406b8158: mov      dword ptr [rbp - 0x64], eax                 
  0001406b815b: lea      rax, [rbp + 0x114]                          
  0001406b8162: cmovge   rax, rdx                                    
  0001406b8166: mov      dword ptr [rbp - 0x38], ecx                 
  0001406b8169: mov      edx, dword ptr [rbp - 0x64]                 
  0001406b816c: lea      rcx, [rbp + 0x118]                          
  0001406b8173: mov      r14d, dword ptr [rax]                       
  0001406b8176: mov      eax, dword ptr [r8]                         
  0001406b8179: cmp      dword ptr [rbp + 0x118], eax                
  0001406b817f: mov      eax, dword ptr [r9]                         
  0001406b8182: cmovge   rcx, r8                                     
  0001406b8186: cmp      dword ptr [rbp + 0x11c], eax                
  0001406b818c: mov      r11d, dword ptr [rcx]                       
  0001406b818f: lea      rcx, [rbp + 0x11c]                          
  0001406b8196: cmovge   rcx, r9                                     
  0001406b819a: mov      ecx, dword ptr [rcx]                        
  0001406b819c: cmp      edx, r11d                                   
  0001406b819f: jge      0x1406b825d                                 
  0001406b81a5: cmp      r14d, ecx                                   
  0001406b81a8: jge      0x1406b825d                                 
  0001406b81ae: mov      r8d, dword ptr [rbp - 0x38]                 
  0001406b81b2: mov      eax, r14d                                   
  0001406b81b5: sub      r11d, dword ptr [rbp - 0x6c]                
  0001406b81b9: sub      ecx, r8d                                    
  0001406b81bc: sub      eax, r10d                                   
  0001406b81bf: mov      dword ptr [rbp - 0x38], ecx                 
  0001406b81c2: movsxd   rcx, eax                                    
  0001406b81c5: mov      r12d, edx                                   
  0001406b81c8: sub      r12d, dword ptr [rbp - 0x6c]                
  0001406b81cc: sub      edx, r13d                                   
  0001406b81cf: shl      rcx, 5                                      
  0001406b81d3: lea      r13, [rbp + 0x120]                          
  0001406b81da: movsxd   rax, edx                                    
  0001406b81dd: add      rcx, rax                                    
  0001406b81e0: movsxd   rsi, r12d                                   
  0001406b81e3: sub      rcx, rsi                                    
  0001406b81e6: sub      r14d, r8d                                   
  0001406b81e9: movsxd   rax, r14d                                   
  0001406b81ec: lea      r13, [r13 + rcx*4]                          
  0001406b81f1: lea      r10, [rax*8]                                
  0001406b81f9: nop      dword ptr [rax]                             
  0001406b8200: lea      r9, [rsi*4]                                 
  0001406b8208: mov      r8d, r12d                                   
  0001406b820b: add      r9, r13                                     
  0001406b820e: nop                                                  
  0001406b8210: movsxd   rcx, r8d                                    
  0001406b8213: mov      eax, r8d                                    
  0001406b8216: sar      rcx, 5                                      
  0001406b821a: and      eax, 0x1f                                   
  0001406b821d: add      rcx, r10                                    
  0001406b8220: mov      edx, dword ptr [rbx + rcx*4]                
  0001406b8223: movzx    ecx, al                                     
  0001406b8226: shr      edx, cl                                     
  0001406b8228: test     dl, 1                                       
  0001406b822b: jne      0x1406b8234                                 
  0001406b822d: or       dword ptr [r9], 0x100                       
  0001406b8234: inc      r8d                                         
  0001406b8237: add      r9, 4                                       
  0001406b823b: cmp      r8d, r11d                                   
  0001406b823e: jl       0x1406b8210                                 
  0001406b8240: sub      r13, -0x80                                  
  0001406b8244: inc      r14d                                        
  0001406b8247: add      r10, 8                                      
  0001406b824b: cmp      r14d, dword ptr [rbp - 0x38]                
  0001406b824f: jl       0x1406b8200                                 
  0001406b8251: mov      r12, qword ptr [rbp + 0x41a0]               
  0001406b8258: mov      esi, 0x7fffffff                             
  0001406b825d: mov      r14, qword ptr [rbp - 0x30]                 
  0001406b8261: mov      r13, qword ptr [rbp - 0x28]                 
  0001406b8265: test     byte ptr [r14], 1                           
  0001406b8269: je       0x1406b8439                                 
  0001406b826f: movzx    edx, r13b                                   
  0001406b8273: lea      rcx, [rip + 0x3aef216]                        ; 0x1441a7490 DAT_1441a7490 (.bss)
  0001406b827a: call     0x140597d50                                 
  0001406b827f: mov      ecx, dword ptr [rip + 0x3bca70b]              ; 0x144282990 DAT_144282990 (.bss)
  0001406b8285: mov      rbx, rax                                    
  0001406b8288: add      ecx, dword ptr [rip + 0x37f5756]              ; 0x143ead9e4 DAT_143ead9e4 (.bss)
  0001406b828e: mov      eax, dword ptr [rip + 0x3bca700]              ; 0x144282994 DAT_144282994 (.bss)
  0001406b8294: sub      eax, dword ptr [rip + 0x37f61fe]              ; 0x143eae498 DAT_143eae498 (.bss)
  0001406b829a: add      eax, 0x7a8cb603                             
  0001406b829f: mov      dword ptr [rbp - 0x78], ecx                 
  0001406b82a2: movzx    ecx, r13b                                   
  0001406b82a6: mov      dword ptr [rbp - 0x74], eax                 
  0001406b82a9: call     0x14055cf60                                 
  0001406b82ae: mov      r9, qword ptr [rbp - 0x78]                  
  0001406b82b2: lea      rdx, [rbp - 0x50]                           
  0001406b82b6: add      r9, 0xc                                     
  0001406b82ba: lea      rcx, [rbp + 0x110]                          
  0001406b82c1: mov      r8, rax                                     
  0001406b82c4: call     0x1406b4820                                   ; FUN_1406b4820 (476B)
  0001406b82c9: movzx    r14d, byte ptr [rbp + 0x41b8]               
  0001406b82d1: test     r14b, r14b                                  
  0001406b82d4: je       0x1406b8441                                 
  0001406b82da: call     0x14055cf30                                 
  0001406b82df: mov      r13d, dword ptr [rbp + 0x110]               
  0001406b82e6: lea      rcx, [rbp + 0x110]                          
  0001406b82ed: mov      r10d, dword ptr [rbp + 0x114]               
  0001406b82f4: mov      r14d, dword ptr [rax]                       
  0001406b82f7: lea      rdx, [rax + 4]                              
  0001406b82fb: lea      r9, [rax + 0xc]                             
  0001406b82ff: cmp      r14d, r13d                                  
  0001406b8302: lea      r8, [rax + 8]                               
  0001406b8306: cmovge   rcx, rax                                    
  0001406b830a: cmp      dword ptr [rdx], r10d                       
  0001406b830d: mov      eax, dword ptr [rdx]                        
  0001406b830f: mov      dword ptr [rbp - 0x38], eax                 
  0001406b8312: lea      rax, [rbp + 0x114]                          
  0001406b8319: cmovge   rax, rdx                                    
  0001406b831d: mov      r11d, dword ptr [rcx]                       
  0001406b8320: mov      ecx, dword ptr [rax]                        
  0001406b8322: mov      eax, dword ptr [r8]                         
  0001406b8325: cmp      dword ptr [rbp + 0x118], eax                
  0001406b832b: mov      eax, dword ptr [r9]                         
  0001406b832e: mov      dword ptr [rbp - 0x6c], ecx                 
  0001406b8331: lea      rcx, [rbp + 0x118]                          
  0001406b8338: cmovge   rcx, r8                                     
  0001406b833c: cmp      dword ptr [rbp + 0x11c], eax                
  0001406b8342: mov      edx, dword ptr [rcx]                        
  0001406b8344: lea      rcx, [rbp + 0x11c]                          
  0001406b834b: cmovge   rcx, r9                                     
  0001406b834f: mov      ecx, dword ptr [rcx]                        
  0001406b8351: cmp      r11d, edx                                   
  0001406b8354: jge      0x1406b8435                                 
  0001406b835a: mov      eax, dword ptr [rbp - 0x6c]                 
  0001406b835d: cmp      eax, ecx                                    
  0001406b835f: jge      0x1406b8435                                 
  0001406b8365: sub      eax, r10d                                   
  0001406b8368: sub      edx, r14d                                   
  0001406b836b: mov      r12d, r11d                                  
  0001406b836e: mov      dword ptr [rbp - 0x64], edx                 
  0001406b8371: mov      edx, dword ptr [rbp - 0x38]                 
  0001406b8374: sub      r11d, r13d                                  
  0001406b8377: mov      r13d, dword ptr [rbp - 0x6c]                
  0001406b837b: sub      ecx, edx                                    
  0001406b837d: mov      dword ptr [rbp - 0x38], ecx                 
  0001406b8380: sub      r12d, r14d                                  
  0001406b8383: mov      r14d, dword ptr [rbp - 0x64]                
  0001406b8387: movsxd   rcx, eax                                    
  0001406b838a: shl      rcx, 5                                      
  0001406b838e: movsxd   rax, r11d                                   
  0001406b8391: add      rcx, rax                                    
  0001406b8394: movsxd   r15, r12d                                   
  0001406b8397: sub      rcx, r15                                    
  0001406b839a: lea      rax, [rbp + 0x120]                          
  0001406b83a1: sub      r13d, edx                                   
  0001406b83a4: lea      rcx, [rax + rcx*4]                          
  0001406b83a8: movsxd   rax, r13d                                   
  0001406b83ab: mov      qword ptr [rbp - 0x78], rcx                 
  0001406b83af: lea      r11, [rax*8]                                
  0001406b83b7: nop      word ptr [rax + rax]                        
  0001406b83c0: mov      r10d, r12d                                  
  0001406b83c3: lea      r9, [rcx + r15*4]                           
  0001406b83c7: nop      word ptr [rax + rax]                        
  0001406b83d0: mov      r8d, dword ptr [r9]                         
  0001406b83d3: mov      eax, r10d                                   
  0001406b83d6: and      eax, 0x1f                                   
  0001406b83d9: movsxd   rcx, r10d                                   
  0001406b83dc: sar      rcx, 5                                      
  0001406b83e0: add      rcx, r11                                    
  0001406b83e3: mov      edx, dword ptr [rbx + rcx*4]                
  0001406b83e6: movzx    ecx, al                                     
  0001406b83e9: shr      edx, cl                                     
  0001406b83eb: test     dl, 1                                       
  0001406b83ee: jne      0x1406b83f8                                 
  0001406b83f0: bts      r8d, 8                                      
  0001406b83f5: mov      dword ptr [r9], r8d                         
  0001406b83f8: bt       r8d, 8                                      
  0001406b83fd: jae      0x1406b8406                                 
  0001406b83ff: and      r8d, 0xffffffef                             
  0001406b8403: mov      dword ptr [r9], r8d                         
  0001406b8406: inc      r10d                                        
  0001406b8409: add      r9, 4                                       
  0001406b840d: cmp      r10d, r14d                                  
  0001406b8410: jl       0x1406b83d0                                 
  0001406b8412: mov      rcx, qword ptr [rbp - 0x78]                 
  0001406b8416: inc      r13d                                        
  0001406b8419: sub      rcx, -0x80                                  
  0001406b841d: add      r11, 8                                      
  0001406b8421: mov      qword ptr [rbp - 0x78], rcx                 
  0001406b8425: cmp      r13d, dword ptr [rbp - 0x38]                
  0001406b8429: jl       0x1406b83c0                                 
  0001406b842b: mov      r12, qword ptr [rbp + 0x41a0]               
  0001406b8432: xor      r15d, r15d                                  
  0001406b8435: mov      r13, qword ptr [rbp - 0x28]                 
  0001406b8439: movzx    r14d, byte ptr [rbp + 0x41b8]               
  0001406b8441: mov      rax, qword ptr [rbp - 0x30]                 
  0001406b8445: movzx    eax, byte ptr [rax]                         
  0001406b8448: shr      al, 7                                       
  0001406b844b: test     al, 1                                       
  0001406b844d: je       0x1406b85e8                                 
  0001406b8453: movzx    edx, r13b                                   
  0001406b8457: lea      rcx, [rip + 0x3aef032]                        ; 0x1441a7490 DAT_1441a7490 (.bss)
  0001406b845e: call     0x140597d50                                 
  0001406b8463: movzx    ecx, r13b                                   
  0001406b8467: mov      rbx, rax                                    
  0001406b846a: call     0x14055cf60                                 
  0001406b846f: lea      r9, [rip + 0x3bca53e]                         ; 0x1442829b4 DAT_1442829b4 (.bss)
  0001406b8476: mov      r8, rax                                     
  0001406b8479: lea      rdx, [rbp - 0x50]                           
  0001406b847d: lea      rcx, [rbp + 0x110]                          
  0001406b8484: call     0x1406b4a00                                   ; FUN_1406b4a00 (472B)
  0001406b8489: test     r14b, r14b                                  
  0001406b848c: je       0x1406b85e8                                 
  0001406b8492: call     0x14055cf30                                 
  0001406b8497: mov      r13d, dword ptr [rbp + 0x110]               
  0001406b849e: lea      rcx, [rbp + 0x110]                          
  0001406b84a5: mov      r10d, dword ptr [rbp + 0x114]               
  0001406b84ac: mov      r14d, dword ptr [rax]                       
  0001406b84af: lea      rdx, [rax + 4]                              
  0001406b84b3: lea      r9, [rax + 0xc]                             
  0001406b84b7: cmp      r14d, r13d                                  
  0001406b84ba: lea      r8, [rax + 8]                               
  0001406b84be: cmovge   rcx, rax                                    
  0001406b84c2: cmp      dword ptr [rdx], r10d                       
  0001406b84c5: mov      eax, dword ptr [rdx]                        
  0001406b84c7: mov      dword ptr [rbp - 0x38], eax                 
  0001406b84ca: lea      rax, [rbp + 0x114]                          
  0001406b84d1: cmovge   rax, rdx                                    
  0001406b84d5: mov      r11d, dword ptr [rcx]                       
  0001406b84d8: mov      ecx, dword ptr [rax]                        
  0001406b84da: mov      eax, dword ptr [r8]                         
  0001406b84dd: cmp      dword ptr [rbp + 0x118], eax                
  0001406b84e3: mov      eax, dword ptr [r9]                         
  0001406b84e6: mov      dword ptr [rbp - 0x6c], ecx                 
  0001406b84e9: lea      rcx, [rbp + 0x118]                          
  0001406b84f0: cmovge   rcx, r8                                     
  0001406b84f4: cmp      dword ptr [rbp + 0x11c], eax                
  0001406b84fa: mov      edx, dword ptr [rcx]                        
  0001406b84fc: lea      rcx, [rbp + 0x11c]                          
  0001406b8503: cmovge   rcx, r9                                     
  0001406b8507: mov      ecx, dword ptr [rcx]                        
  0001406b8509: cmp      r11d, edx                                   
  0001406b850c: jge      0x1406b85e8                                 
  0001406b8512: mov      eax, dword ptr [rbp - 0x6c]                 
  0001406b8515: cmp      eax, ecx                                    
  0001406b8517: jge      0x1406b85e8                                 
  0001406b851d: sub      eax, r10d                                   
  0001406b8520: sub      edx, r14d                                   
  0001406b8523: mov      r12d, r11d                                  
  0001406b8526: mov      dword ptr [rbp - 0x64], edx                 
  0001406b8529: mov      edx, dword ptr [rbp - 0x38]                 
  0001406b852c: sub      r11d, r13d                                  
  0001406b852f: mov      r13d, dword ptr [rbp - 0x6c]                
  0001406b8533: sub      ecx, edx                                    
  0001406b8535: mov      dword ptr [rbp - 0x38], ecx                 
  0001406b8538: sub      r12d, r14d                                  
  0001406b853b: mov      r14d, dword ptr [rbp - 0x64]                
  0001406b853f: movsxd   rcx, eax                                    
  0001406b8542: shl      rcx, 5                                      
  0001406b8546: movsxd   rax, r11d                                   
  0001406b8549: add      rcx, rax                                    
  0001406b854c: movsxd   rsi, r12d                                   
  0001406b854f: sub      rcx, rsi                                    
  0001406b8552: lea      rax, [rbp + 0x120]                          
  0001406b8559: sub      r13d, edx                                   
  0001406b855c: lea      rcx, [rax + rcx*4]                          
  0001406b8560: movsxd   rax, r13d                                   
  0001406b8563: mov      qword ptr [rbp - 0x78], rcx                 
  0001406b8567: lea      r11, [rax*8]                                
  0001406b856f: nop                                                  
  0001406b8570: mov      r10d, r12d                                  
  0001406b8573: lea      r9, [rcx + rsi*4]                           
  0001406b8577: nop      word ptr [rax + rax]                        
  0001406b8580: mov      r8d, dword ptr [r9]                         
  0001406b8583: mov      eax, r10d                                   
  0001406b8586: and      eax, 0x1f                                   
  0001406b8589: movsxd   rcx, r10d                                   
  0001406b858c: sar      rcx, 5                                      
  0001406b8590: add      rcx, r11                                    
  0001406b8593: mov      edx, dword ptr [rbx + rcx*4]                
  0001406b8596: movzx    ecx, al                                     
  0001406b8599: shr      edx, cl                                     
  0001406b859b: test     dl, 1                                       
  0001406b859e: jne      0x1406b85a8                                 
  0001406b85a0: bts      r8d, 8                                      
  0001406b85a5: mov      dword ptr [r9], r8d                         
  0001406b85a8: bt       r8d, 8                                      
  0001406b85ad: jae      0x1406b85b7                                 
  0001406b85af: btr      r8d, 0xd                                    
  0001406b85b4: mov      dword ptr [r9], r8d                         
  0001406b85b7: inc      r10d                                        
  0001406b85ba: add      r9, 4                                       
  0001406b85be: cmp      r10d, r14d                                  
  0001406b85c1: jl       0x1406b8580                                 
  0001406b85c3: mov      rcx, qword ptr [rbp - 0x78]                 
  0001406b85c7: inc      r13d                                        
  0001406b85ca: sub      rcx, -0x80                                  
  0001406b85ce: add      r11, 8                                      
  0001406b85d2: mov      qword ptr [rbp - 0x78], rcx                 
  0001406b85d6: cmp      r13d, dword ptr [rbp - 0x38]                
  0001406b85da: jl       0x1406b8570                                 
  0001406b85dc: mov      r12, qword ptr [rbp + 0x41a0]               
  0001406b85e3: mov      esi, 0x7fffffff                             
  0001406b85e8: mov      r14, qword ptr [rbp - 0x30]                 
  0001406b85ec: mov      r13d, 0x20                                  
  0001406b85f2: mov      rbx, qword ptr [rbp + 0x41b0]               
  0001406b85f9: mov      eax, r13d                                   
  0001406b85fc: mov      qword ptr [rbp - 0x40], r15                 
  0001406b8600: mov      byte ptr [rbp - 0x80], 0                    
  0001406b8604: movzx    ecx, byte ptr [r14]                         
  0001406b8608: shr      cl, 1                                       
  0001406b860a: test     cl, 1                                       
  0001406b860d: je       0x1406b8643                                 
  0001406b860f: lea      r8, [rbp - 0x80]                            
  0001406b8613: mov      rcx, rbx                                    
  0001406b8616: lea      rdx, [rbp - 0x40]                           
  0001406b861a: call     0x1406bc230                                   ; FUN_1406bc230 (29B)
  0001406b861f: cmp      byte ptr [rbp - 0x80], 0                    
  0001406b8623: mov      eax, r13d                                   
  0001406b8626: jbe      0x1406b8643                                 
  0001406b8628: lea      rdx, [rbp - 0x40]                           
  0001406b862c: lea      rcx, [rbp - 0x38]                           
  0001406b8630: call     0x1406be3b0                                   ; FUN_1406be3b0 (201B)
  0001406b8635: mov      eax, dword ptr [rax]                        
  0001406b8637: add      eax, eax                                    
  0001406b8639: sar      eax, 0xc                                    
  0001406b863c: cmp      eax, r13d                                   
  0001406b863f: cmovle   eax, r13d                                   
  0001406b8643: mov      ecx, dword ptr [rbp + 0x118]                
  0001406b8649: lea      r8, [rbp - 0x78]                            
  0001406b864d: shl      ecx, 0xc                                    
  0001406b8650: lea      rdx, [rbp - 0x58]                           
  0001406b8654: shl      eax, 0xc                                    
  0001406b8657: add      ecx, eax                                    
  0001406b8659: mov      dword ptr [rbp - 0x78], ecx                 
  0001406b865c: mov      ecx, dword ptr [rbp + 0x11c]                
  0001406b8662: shl      ecx, 0xc                                    
  0001406b8665: add      ecx, eax                                    
  0001406b8667: mov      dword ptr [rbp - 0x74], ecx                 
  0001406b866a: mov      ecx, dword ptr [rbp + 0x110]                
  0001406b8670: shl      ecx, 0xc                                    
  0001406b8673: sub      ecx, eax                                    
  0001406b8675: mov      dword ptr [rbp - 0x58], ecx                 
  0001406b8678: mov      ecx, dword ptr [rbp + 0x114]                
  0001406b867e: shl      ecx, 0xc                                    
  0001406b8681: sub      ecx, eax                                    
  0001406b8683: mov      dword ptr [rbp - 0x54], ecx                 
  0001406b8686: lea      rcx, [rbp + 0x90]                           
  0001406b868d: call     0x1405933c0                                   ; FUN_1405933c0 (209B)
  0001406b8692: mov      eax, dword ptr [rip + 0x34e8920]              ; 0x143ba0fb8 DAT_143ba0fb8 (.data, init=0x40016b000)
  0001406b8698: lea      rcx, [rbp + 0x90]                           
  0001406b869f: and      dword ptr [rbp + 0xbc], esi                 
  0001406b86a5: and      dword ptr [rbp + 0xc0], esi                 
  0001406b86ab: mov      dword ptr [rbp + 0xf0], eax                 
  0001406b86b1: mov      byte ptr [rbp + 0xf4], 0x10                 
  0001406b86b8: mov      qword ptr [rbp + 0xf8], r15                 
  0001406b86bf: mov      qword ptr [rbp + 0x100], r15                
  0001406b86c6: call     0x1405956f0                                 
  0001406b86cb: cmp      qword ptr [rbx + 0x3c], 0                   
  0001406b86d0: lea      rax, [rbx + 0x3c]                           
  0001406b86d4: mov      dword ptr [rbp + 0x10], r15d                
  0001406b86d8: mov      dword ptr [rbp + 0x18], r15d                
  0001406b86dc: mov      qword ptr [rbp + 0x20], r15                 
  0001406b86e0: mov      dword ptr [rbp + 0x1c], r13d                
  0001406b86e4: mov      dword ptr [rbp - 8], r15d                   
  0001406b86e8: mov      dword ptr [rbp], r15d                       
  0001406b86ec: mov      qword ptr [rbp + 8], r15                    
  0001406b86f0: mov      dword ptr [rbp + 4], r13d                   
  0001406b86f4: mov      qword ptr [rbp - 0x78], rax                 
  0001406b86f8: jne      0x1406b8705                                 
  0001406b86fa: cmp      qword ptr [rax + 8], 0                      
  0001406b86ff: mov      byte ptr [rbp - 0x70], 0                    
  0001406b8703: je       0x1406b8709                                 
  0001406b8705: mov      byte ptr [rbp - 0x70], 1                    
  0001406b8709: lea      rcx, [rbp + 0x90]                           
  0001406b8710: call     0x1405953d0                                   ; FUN_1405953d0 (422B)
  0001406b8715: test     al, al                                      
  0001406b8717: je       0x1406b8dcd                                 
  0001406b871d: movzx    r12d, byte ptr [rbp - 0x70]                 
  0001406b8722: lea      r13, [rip - 0x6b8729]                         ; 0x140000000 
  0001406b8729: mov      rsi, qword ptr [rbp - 0x78]                 
  0001406b872d: mov      rdi, qword ptr [rbp + 0x41b0]               
  0001406b8734: lea      rcx, [rbp + 0x90]                           
  0001406b873b: call     0x140594db0                                 
  0001406b8740: mov      ebx, dword ptr [rax]                        
  0001406b8742: test     ebx, ebx                                    
  0001406b8744: je       0x1406b876f                                 
  0001406b8746: cmp      ebx, -1                                     
  0001406b8749: je       0x1406b876f                                 
  0001406b874b: mov      edx, ebx                                    
  0001406b874d: shr      edx, 0x12                                   
  0001406b8750: cmp      edx, dword ptr [rip + 0x38da6ee]              ; 0x143f92e44 DAT_143f92e44 (.bss)
  0001406b8756: jae      0x1406b876f                                 
  0001406b8758: lea      rcx, [rip + 0x38da6e1]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  0001406b875f: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  0001406b8764: mov      r14, r15                                    
  0001406b8767: cmp      ebx, dword ptr [rax]                        
  0001406b8769: cmove    r14, rax                                    
  0001406b876d: jmp      0x1406b8772                                 
  0001406b876f: mov      r14, r15                                    
  0001406b8772: cmp      byte ptr [r14 + 0x45], 0                    
  0001406b8777: mov      qword ptr [rbp - 0x50], r14                 
  0001406b877b: jg       0x1406b8da2                                 
  0001406b8781: cmp      byte ptr [r14 + 0x34], 0                    
  0001406b8786: jl       0x1406b8da2                                 
  0001406b878c: test     byte ptr [r14 + 0x3a], 2                    
  0001406b8791: jne      0x1406b8da2                                 
  0001406b8797: cmp      byte ptr [rbp + 0x41b8], 0                  
  0001406b879e: mov      rbx, qword ptr [rbp - 0x28]                 
  0001406b87a2: je       0x1406b87bf                                 
  0001406b87a4: lea      r8, [rip + 0x34e8819]                         ; 0x143ba0fc4 DAT_143ba0fc4 (.data, init=0x3f8000000000000f)
  0001406b87ab: movzx    edx, bl                                     
  0001406b87ae: mov      rcx, r14                                    
  0001406b87b1: call     0x140587cd0                                   ; FUN_140587cd0 (54B)
  0001406b87b6: cmp      eax, 4                                      
  0001406b87b9: jne      0x1406b8da2                                 
  0001406b87bf: movzx    r8d, byte ptr [rbp - 0x80]                  
  0001406b87c4: test     r8b, r8b                                    
  0001406b87c7: je       0x1406b88e7                                 
  0001406b87cd: mov      rax, qword ptr [rbp + 0x41a8]               
  0001406b87d4: lea      rdx, [rbp - 0x40]                           
  0001406b87d8: movzx    r9d, byte ptr [rbp + 0x80]                  
  0001406b87e0: mov      rcx, r14                                    
  0001406b87e3: mov      qword ptr [rsp + 0x20], rax                 
  0001406b87e8: call     0x1406bcbd0                                   ; FUN_1406bcbd0 (52B)
  0001406b87ed: test     al, al                                      
  0001406b87ef: je       0x1406b88e7                                 
  0001406b87f5: mov      eax, dword ptr [rip + 0x38d6ca5]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001406b87fb: lea      rdx, [r14 + 0x110]                          
  0001406b8802: mov      qword ptr [rbp - 0x64], 0                   
  0001406b880a: cmp      eax, 0xf                                    
  0001406b880d: ja       0x1406b88da                                 
  0001406b8813: mov      ecx, dword ptr [r13 + rax*4 + 0x6b969c]     
  0001406b881b: add      rcx, r13                                    
  0001406b881e: jmp      rcx                                         
  0001406b8820: lea      rcx, [rbp - 0x64]                           
  0001406b8824: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001406b88da: lea      rdx, [rbp - 0x64]                           
  0001406b88de: lea      rcx, [rbp + 0x10]                           
  0001406b88e2: call     0x1406b5c00                                   ; FUN_1406b5c00 (45B)
  0001406b88e7: test     byte ptr [r14 + 0x32], 4                    
  0001406b88ec: lea      rax, [r14 + 0x10]                           
  0001406b88f0: jne      0x1406b88f6                                 
  0001406b88f2: lea      rax, [r14 + 8]                              
  0001406b88f6: mov      rax, qword ptr [rax]                        
  0001406b88f9: mov      rcx, rax                                    
  0001406b88fc: shl      rax, 5                                      
  0001406b8900: shr      rcx, 0x3b                                   
  0001406b8904: mov      rax, qword ptr [rax + 0x18]                 
  0001406b8908: mov      rcx, qword ptr [rax + rcx*8]                
  0001406b890c: mov      eax, dword ptr [rbp + 0x28]                 
  0001406b890f: test     dword ptr [rcx + 0x48], eax                 
  0001406b8912: je       0x1406b8da2                                 
  0001406b8918: mov      rcx, r14                                    
  0001406b891b: call     0x140579ae0                                 
  0001406b8920: test     al, al                                      
  0001406b8922: jne      0x1406b8da2                                 
  0001406b8928: cmp      r14, qword ptr [rbp - 0x18]                 
  0001406b892c: je       0x1406b8da2                                 
  0001406b8932: test     r12b, r12b                                  
  0001406b8935: je       0x1406b8974                                 
  0001406b8937: movabs   rax, 0x3fffffffffffffff                     
  0001406b8941: movzx    r9d, bl                                     
  0001406b8945: mov      qword ptr [rbp - 0x38], rax                 
  0001406b8949: xor      r8d, r8d                                    
  0001406b894c: lea      rax, [rip + 0x34e8671]                        ; 0x143ba0fc4 DAT_143ba0fc4 (.data, init=0x3f8000000000000f)
  0001406b8953: mov      rdx, r14                                    
  0001406b8956: mov      qword ptr [rsp + 0x28], rax                 
  0001406b895b: mov      rcx, rsi                                    
  0001406b895e: lea      rax, [rbp - 0x38]                           
  0001406b8962: mov      qword ptr [rsp + 0x20], rax                 
  0001406b8967: call     0x14054f2b0                                   ; FUN_14054f2b0 (428B)
  0001406b896c: test     al, al                                      
  0001406b896e: jne      0x1406b8da2                                 
  0001406b8974: test     byte ptr [r14 + 0x31], 2                    
  0001406b8979: je       0x1406b8c43                                 
  0001406b897f: mov      rcx, r14                                    
  0001406b8982: call     0x140577a80                                   ; FUN_140577a80 (71B)
  0001406b8987: mov      ecx, dword ptr [rax + 0x2074]               
  0001406b898d: cmp      dword ptr [rax + 0x206c], ecx               
  0001406b8993: jge      0x1406b8c43                                 
  0001406b8999: mov      ecx, dword ptr [rax + 0x2078]               
  0001406b899f: cmp      dword ptr [rax + 0x2070], ecx               
  0001406b89a5: jge      0x1406b8c43                                 
  0001406b89ab: cmp      byte ptr [rdi + 0x39], 0                    
  0001406b89af: jne      0x1406b8da2                                 
  0001406b89b5: mov      rcx, r14                                    
  0001406b89b8: call     0x140577a80                                   ; FUN_140577a80 (71B)
  0001406b89bd: mov      r13, rax                                    
  0001406b89c0: mov      qword ptr [rbp - 0x6c], 0                   
  0001406b89c8: mov      eax, dword ptr [rip + 0x38d6ad2]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001406b89ce: lea      rbx, [r14 + 0x110]                          
  0001406b89d5: cmp      eax, 0xf                                    
  0001406b89d8: ja       0x1406b8ae2                                 
  0001406b89de: lea      r8, [rip - 0x6b89e5]                          ; 0x140000000 
  0001406b89e5: mov      ecx, dword ptr [r8 + rax*4 + 0x6b96dc]      
  0001406b89ed: add      rcx, r8                                     
  0001406b89f0: jmp      rcx                                         
  0001406b89f2: mov      rdx, rbx                                    
  0001406b89f5: lea      rcx, [rbp - 0x6c]                           
  0001406b89f9: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001406b8a03: mov      rdx, rbx                                    
  0001406b8a06: lea      rcx, [rbp - 0x6c]                           
  0001406b8a0a: ... [16-way coord transform switch -> 0x1401adf20] ...
  0001406b8a14: mov      rdx, rbx                                    
  0001406b8a17: lea      rcx, [rbp - 0x6c]                           
  0001406b8a1b: ... [16-way coord transform switch -> 0x1401adfd0] ...
  0001406b8a25: mov      rdx, rbx                                    
  0001406b8a28: lea      rcx, [rbp - 0x6c]                           
  0001406b8a2c: ... [16-way coord transform switch -> 0x1401ae090] ...
  0001406b8a36: mov      rdx, rbx                                    
  0001406b8a39: lea      rcx, [rbp - 0x6c]                           
  0001406b8a3d: ... [16-way coord transform switch -> 0x1401ae140] ...
  0001406b8a47: mov      rdx, rbx                                    
  0001406b8a4a: lea      rcx, [rbp - 0x6c]                           
  0001406b8a4e: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  0001406b8a58: mov      rdx, rbx                                    
  0001406b8a5b: lea      rcx, [rbp - 0x6c]                           
  0001406b8a5f: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  0001406b8a66: mov      rdx, rbx                                    
  0001406b8a69: lea      rcx, [rbp - 0x6c]                           
  0001406b8a6d: ... [16-way coord transform switch -> 0x1401ae360] ...
  0001406b8a74: mov      rdx, rbx                                    
  0001406b8a77: lea      rcx, [rbp - 0x6c]                           
  0001406b8a7b: ... [16-way coord transform switch -> 0x1401ae420] ...
  0001406b8a82: mov      rdx, rbx                                    
  0001406b8a85: lea      rcx, [rbp - 0x6c]                           
  0001406b8a89: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  0001406b8a90: mov      rdx, rbx                                    
  0001406b8a93: lea      rcx, [rbp - 0x6c]                           
  0001406b8a97: ... [16-way coord transform switch -> 0x1401ae590] ...
  0001406b8a9e: mov      rdx, rbx                                    
  0001406b8aa1: lea      rcx, [rbp - 0x6c]                           
  0001406b8aa5: ... [16-way coord transform switch -> 0x1401ae630] ...
  0001406b8aac: mov      rdx, rbx                                    
  0001406b8aaf: lea      rcx, [rbp - 0x6c]                           
  0001406b8ab3: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  0001406b8aba: mov      rdx, rbx                                    
  0001406b8abd: lea      rcx, [rbp - 0x6c]                           
  0001406b8ac1: ... [16-way coord transform switch -> 0x1401ae780] ...
  0001406b8ac8: mov      rdx, rbx                                    
  0001406b8acb: lea      rcx, [rbp - 0x6c]                           
  0001406b8acf: ... [16-way coord transform switch -> 0x1401ae830] ...
  0001406b8ad6: mov      rdx, rbx                                    
  0001406b8ad9: lea      rcx, [rbp - 0x6c]                           
  0001406b8add: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  0001406b8ae2: lea      r9, [rbp - 0x38]                            
  0001406b8ae6: lea      r8, [r13 + 0x206c]                          
  0001406b8aed: lea      rdx, [rbp - 0x6c]                           
  0001406b8af1: lea      rcx, [rbp + 0x2130]                         
  0001406b8af8: call     0x1406b4100                                   ; FUN_1406b4100 (191B)
  0001406b8afd: mov      rcx, r14                                    
  0001406b8b00: call     0x140577a80                                   ; FUN_140577a80 (71B)
  0001406b8b05: mov      r14, rax                                    
  0001406b8b08: mov      qword ptr [rbp - 0x58], 0                   
  0001406b8b10: mov      eax, dword ptr [rip + 0x38d698a]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001406b8b16: lea      r13, [rip - 0x6b8b1d]                         ; 0x140000000 
  0001406b8b1d: cmp      eax, 0xf                                    
  0001406b8b20: ja       0x1406b8c23                                 
  0001406b8b26: mov      ecx, dword ptr [r13 + rax*4 + 0x6b971c]     
  0001406b8b2e: add      rcx, r13                                    
  0001406b8b31: jmp      rcx                                         
  0001406b8b33: mov      rdx, rbx                                    
  0001406b8b36: lea      rcx, [rbp - 0x58]                           
  0001406b8b3a: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001406b8b44: mov      rdx, rbx                                    
  0001406b8b47: lea      rcx, [rbp - 0x58]                           
  0001406b8b4b: ... [16-way coord transform switch -> 0x1401adf20] ...
  0001406b8b55: mov      rdx, rbx                                    
  0001406b8b58: lea      rcx, [rbp - 0x58]                           
  0001406b8b5c: ... [16-way coord transform switch -> 0x1401adfd0] ...
  0001406b8b66: mov      rdx, rbx                                    
  0001406b8b69: lea      rcx, [rbp - 0x58]                           
  0001406b8b6d: ... [16-way coord transform switch -> 0x1401ae090] ...
  0001406b8b77: mov      rdx, rbx                                    
  0001406b8b7a: lea      rcx, [rbp - 0x58]                           
  0001406b8b7e: ... [16-way coord transform switch -> 0x1401ae140] ...
  0001406b8b88: mov      rdx, rbx                                    
  0001406b8b8b: lea      rcx, [rbp - 0x58]                           
  0001406b8b8f: ... [16-way coord transform switch -> 0x1401ae1f0] ...
  0001406b8b99: mov      rdx, rbx                                    
  0001406b8b9c: lea      rcx, [rbp - 0x58]                           
  0001406b8ba0: ... [16-way coord transform switch -> 0x1401ae2b0] ...
  0001406b8ba7: mov      rdx, rbx                                    
  0001406b8baa: lea      rcx, [rbp - 0x58]                           
  0001406b8bae: ... [16-way coord transform switch -> 0x1401ae360] ...
  0001406b8bb5: mov      rdx, rbx                                    
  0001406b8bb8: lea      rcx, [rbp - 0x58]                           
  0001406b8bbc: ... [16-way coord transform switch -> 0x1401ae420] ...
  0001406b8bc3: mov      rdx, rbx                                    
  0001406b8bc6: lea      rcx, [rbp - 0x58]                           
  0001406b8bca: ... [16-way coord transform switch -> 0x1401ae4e0] ...
  0001406b8bd1: mov      rdx, rbx                                    
  0001406b8bd4: lea      rcx, [rbp - 0x58]                           
  0001406b8bd8: ... [16-way coord transform switch -> 0x1401ae590] ...
  0001406b8bdf: mov      rdx, rbx                                    
  0001406b8be2: lea      rcx, [rbp - 0x58]                           
  0001406b8be6: ... [16-way coord transform switch -> 0x1401ae630] ...
  0001406b8bed: mov      rdx, rbx                                    
  0001406b8bf0: lea      rcx, [rbp - 0x58]                           
  0001406b8bf4: ... [16-way coord transform switch -> 0x1401ae6e0] ...
  0001406b8bfb: mov      rdx, rbx                                    
  0001406b8bfe: lea      rcx, [rbp - 0x58]                           
  0001406b8c02: ... [16-way coord transform switch -> 0x1401ae780] ...
  0001406b8c09: mov      rdx, rbx                                    
  0001406b8c0c: lea      rcx, [rbp - 0x58]                           
  0001406b8c10: ... [16-way coord transform switch -> 0x1401ae830] ...
  0001406b8c17: mov      rdx, rbx                                    
  0001406b8c1a: lea      rcx, [rbp - 0x58]                           
  0001406b8c1e: ... [16-way coord transform switch -> 0x1401ae8e0] ...
  0001406b8c23: lea      r9, [rbp - 0x38]                            
  0001406b8c27: lea      r8, [r14 + 0x307c]                          
  0001406b8c2e: lea      rdx, [rbp - 0x58]                           
  0001406b8c32: lea      rcx, [rbp + 0x110]                          
  0001406b8c39: call     0x1406b38e0                                   ; FUN_1406b38e0 (191B)
  0001406b8c3e: jmp      0x1406b8da2                                 
  0001406b8c43: mov      rcx, r14                                    
  0001406b8c46: call     0x1406923b0                                 
  0001406b8c4b: cmp      dword ptr [rax], 0                          
  0001406b8c4e: jle      0x1406b8da2                                 
  0001406b8c54: mov      rax, qword ptr [rbp - 0x30]                 
  0001406b8c58: movzx    eax, byte ptr [rax]                         
  0001406b8c5b: shr      al, 3                                       
  0001406b8c5e: not      al                                          
  0001406b8c60: test     al, 1                                       
  0001406b8c62: je       0x1406b8da2                                 
  0001406b8c68: mov      rdx, r14                                    
  0001406b8c6b: lea      rcx, [rbp + 0x58]                           
  0001406b8c6f: call     0x1406b6d90                                   ; FUN_1406b6d90 (496B)
  0001406b8c74: test     al, al                                      
  0001406b8c76: je       0x1406b8da2                                 
  0001406b8c7c: cmp      dword ptr [rdi + 0x30], 0                   
  0001406b8c80: jne      0x1406b8c9a                                 
  0001406b8c82: cmp      byte ptr [rdi + 0x36], 0x10                 
  0001406b8c86: je       0x1406b8c9a                                 
  0001406b8c88: lea      rdx, [rbp - 0x50]                           
  0001406b8c8c: lea      rcx, [rbp - 8]                              
  0001406b8c90: call     0x1406b5a80                                   ; FUN_1406b5a80 (45B)
  0001406b8c95: jmp      0x1406b8da2                                 
  0001406b8c9a: mov      rcx, r14                                    
  0001406b8c9d: call     0x1406923b0                                 
  0001406b8ca2: lea      rdx, [r14 + 0x110]                          
  0001406b8ca9: mov      ebx, dword ptr [rax]                        
  0001406b8cab: mov      eax, dword ptr [rip + 0x38d67ef]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  0001406b8cb1: mov      qword ptr [rbp - 0x78], 0                   
  0001406b8cb9: cmp      eax, 0xf                                    
  0001406b8cbc: ja       0x1406b8d89                                 
  0001406b8cc2: mov      ecx, dword ptr [r13 + rax*4 + 0x6b975c]     
  0001406b8cca: add      rcx, r13                                    
  0001406b8ccd: jmp      rcx                                         
  0001406b8ccf: lea      rcx, [rbp - 0x78]                           
  0001406b8cd3: ... [16-way coord transform switch -> 0x1401ade70] ...
  0001406b8d89: mov      r9d, 3                                      
  0001406b8d8f: lea      rdx, [rbp - 0x78]                           
  0001406b8d93: mov      r8d, ebx                                    
  0001406b8d96: lea      rcx, [rbp + 0x2130]                         
  0001406b8d9d: call     0x1406b2f70                                   ; FUN_1406b2f70 (691B)
  0001406b8da2: lea      rcx, [rbp + 0x90]                           
  0001406b8da9: call     0x1405953d0                                   ; FUN_1405953d0 (422B)
  0001406b8dae: test     al, al                                      
  0001406b8db0: jne      0x1406b8734                                 
  0001406b8db6: mov      rdi, qword ptr [rbp + 0x40]                 
  0001406b8dba: mov      esi, 0x7fffffff                             
  0001406b8dbf: mov      r12, qword ptr [rbp + 0x41a0]               
  0001406b8dc6: mov      rbx, qword ptr [rbp + 0x41b0]               
  0001406b8dcd: cmp      byte ptr [rbp - 0x80], 0                    
  0001406b8dd1: jbe      0x1406b8de6                                 
  0001406b8dd3: cmp      dword ptr [rbp + 0x10], 0                   
  0001406b8dd7: jne      0x1406b8de6                                 
  0001406b8dd9: mov      dword ptr [r12], 0x31                       
  0001406b8de1: jmp      0x1406b9621                                 
  0001406b8de6: cmp      byte ptr [rbp - 0x7f], 0                    
  0001406b8dea: mov      r13d, 0x10                                  
  0001406b8df0: je       0x1406b8f36                                 
  0001406b8df6: mov      rax, qword ptr [rbp + 0x38]                 
  0001406b8dfa: lea      rcx, [rbp + 0x1120]                         
  0001406b8e01: mov      r8d, 0x1010                                 
  0001406b8e07: mov      rbx, qword ptr [rax + 0x18]                 
  0001406b8e0b: lea      rdx, [rbx + 0x4c]                           
  0001406b8e0f: call     0x141bc2490                                   ; FUN_141bc2490 (1653B)
  0001406b8e14: lea      rdx, [rbx + 0x105c]                         
  0001406b8e1b: mov      r8d, 0x1010                                 
  0001406b8e21: lea      rcx, [rbp + 0x3140]                         
  0001406b8e28: call     0x141bc2490                                   ; FUN_141bc2490 (1653B)
  0001406b8e2d: mov      rbx, qword ptr [rbp - 0x30]                 
  0001406b8e31: movzx    eax, byte ptr [rbx]                         
  0001406b8e34: not      al                                          
  0001406b8e36: test     al, 1                                       
  0001406b8e38: je       0x1406b8ef9                                 
  0001406b8e3e: mov      r8d, dword ptr [rbp + 0x1128]               
  0001406b8e45: lea      rcx, [rbp + 0x1130]                         
  0001406b8e4c: mov      edx, dword ptr [rbp + 0x1120]               
  0001406b8e52: mov      eax, r8d                                    
  0001406b8e55: mov      r9d, dword ptr [rbp + 0x1124]               
  0001406b8e5c: sub      eax, edx                                    
  0001406b8e5e: sub      r9d, dword ptr [rbp + 0x112c]               
  0001406b8e65: cdqe                                                 
  0001406b8e67: lea      rcx, [rcx + rax*4]                          
  0001406b8e6b: nop      dword ptr [rax + rax]                       
  0001406b8e70: sub      edx, r8d                                    
  0001406b8e73: movsxd   rax, edx                                    
  0001406b8e76: and      dword ptr [rcx + rax*4], 0xffffffef         
  0001406b8e7a: add      rax, 1                                      
  0001406b8e7e: js       0x1406b8e76                                 
  0001406b8e80: sub      rcx, -0x80                                  
  0001406b8e84: add      r9d, 1                                      
  0001406b8e88: jns      0x1406b8e99                                 
  0001406b8e8a: mov      r8d, dword ptr [rbp + 0x1128]               
  0001406b8e91: mov      edx, dword ptr [rbp + 0x1120]               
  0001406b8e97: jmp      0x1406b8e70                                 
  0001406b8e99: mov      r8d, dword ptr [rbp + 0x3148]               
  0001406b8ea0: lea      rcx, [rbp + 0x3150]                         
  0001406b8ea7: mov      edx, dword ptr [rbp + 0x3140]               
  0001406b8ead: mov      eax, r8d                                    
  0001406b8eb0: mov      r9d, dword ptr [rbp + 0x3144]               
  0001406b8eb7: sub      eax, edx                                    
  0001406b8eb9: sub      r9d, dword ptr [rbp + 0x314c]               
  0001406b8ec0: cdqe                                                 
  0001406b8ec2: lea      rcx, [rcx + rax*4]                          
  0001406b8ec6: nop      word ptr [rax + rax]                        
  0001406b8ed0: sub      edx, r8d                                    
  0001406b8ed3: movsxd   rax, edx                                    
  0001406b8ed6: and      dword ptr [rcx + rax*4], 0xffffffef         
  0001406b8eda: add      rax, 1                                      
  0001406b8ede: js       0x1406b8ed6                                 
  0001406b8ee0: sub      rcx, -0x80                                  
  0001406b8ee4: add      r9d, 1                                      
  0001406b8ee8: jns      0x1406b8ef9                                 
  0001406b8eea: mov      r8d, dword ptr [rbp + 0x3148]               
  0001406b8ef1: mov      edx, dword ptr [rbp + 0x3140]               
  0001406b8ef7: jmp      0x1406b8ed0                                 
  0001406b8ef9: movzx    eax, byte ptr [rbx]                         
  0001406b8efc: shr      al, 7                                       
  0001406b8eff: not      al                                          
  0001406b8f01: test     al, 1                                       
  0001406b8f03: je       0x1406b914f                                 
  0001406b8f09: mov      edx, dword ptr [rip + 0x2415189]              ; 0x142ace098 .rdata 0x142ace098 (u32=0x2000, f32=1.1479e-41, f64=4.0474e-320)
  0001406b8f0f: lea      rcx, [rbp + 0x1120]                         
  0001406b8f16: not      edx                                         
  0001406b8f18: call     0x1406b5310                                 
  0001406b8f1d: mov      edx, dword ptr [rip + 0x2415175]              ; 0x142ace098 .rdata 0x142ace098 (u32=0x2000, f32=1.1479e-41, f64=4.0474e-320)
  0001406b8f23: lea      rcx, [rbp + 0x3140]                         
  0001406b8f2a: not      edx                                         
  0001406b8f2c: call     0x1406b5310                                 
  0001406b8f31: jmp      0x1406b914f                                 
  0001406b8f36: mov      rax, qword ptr [rbx]                        
  0001406b8f39: mov      rcx, rax                                    
  0001406b8f3c: mov      dword ptr [rbp + 0x41b8], 0x10000           
  0001406b8f46: shl      rax, 5                                      
  0001406b8f4a: shr      rcx, 0x3b                                   
  0001406b8f4e: mov      rax, qword ptr [rax + 0x18]                 
  0001406b8f52: mov      rdx, qword ptr [rax + rcx*8]                
  0001406b8f56: lea      rax, [rbp + 0x41b8]                         
  0001406b8f5d: add      rdx, 0x258                                  
  0001406b8f64: cmp      dword ptr [rdx], 0x10000                    
  0001406b8f6a: cmovl    rax, rdx                                    
  0001406b8f6e: mov      ebx, dword ptr [rax]                        
  0001406b8f70: mov      r8d, ebx                                    
  0001406b8f73: neg      r8d                                         
  0001406b8f76: sar      r8d, 0xc                                    
  0001406b8f7a: mov      dword ptr [rbp - 0x50], r8d                 
  0001406b8f7e: lea      r9d, [rbx + 0xfff]                          
  0001406b8f85: mov      dword ptr [rbp - 0x4c], r8d                 
  0001406b8f89: sar      r9d, 0xc                                    
  0001406b8f8d: mov      dword ptr [rbp - 0x48], r9d                 
  0001406b8f91: mov      r10d, r9d                                   
  0001406b8f94: mov      dword ptr [rbp - 0x44], r9d                 
  0001406b8f98: sub      r10d, r8d                                   
  0001406b8f9b: movups   xmm0, xmmword ptr [rbp - 0x50]              
  0001406b8f9f: movaps   xmmword ptr [rbp + 0x1120], xmm0            
  0001406b8fa6: cmp      r10d, 0x20                                  
  0001406b8faa: jbe      0x1406b8fc7                                 
  0001406b8fac: lea      eax, [r9 + r8]                              
  0001406b8fb0: cdq                                                  
  0001406b8fb1: sub      eax, edx                                    
  0001406b8fb3: sar      eax, 1                                      
  0001406b8fb5: lea      ecx, [rax - 0x10]                           
  0001406b8fb8: add      eax, r13d                                   
  0001406b8fbb: mov      dword ptr [rbp + 0x1128], eax               
  0001406b8fc1: mov      dword ptr [rbp + 0x1120], ecx               
  0001406b8fc7: mov      ecx, dword ptr [rbp + 0x112c]               
  0001406b8fcd: mov      eax, ecx                                    
  0001406b8fcf: mov      edx, dword ptr [rbp + 0x1124]               
  0001406b8fd5: sub      eax, edx                                    
  0001406b8fd7: cmp      eax, 0x20                                   
  0001406b8fda: jbe      0x1406b8ff6                                 
  0001406b8fdc: lea      eax, [rcx + rdx]                            
  0001406b8fdf: cdq                                                  
  0001406b8fe0: sub      eax, edx                                    
  0001406b8fe2: sar      eax, 1                                      
  0001406b8fe4: lea      ecx, [rax - 0x10]                           
  0001406b8fe7: add      eax, r13d                                   
  0001406b8fea: mov      dword ptr [rbp + 0x112c], eax               
  0001406b8ff0: mov      dword ptr [rbp + 0x1124], ecx               
  0001406b8ff6: movaps   xmmword ptr [rbp + 0x3140], xmm0            
  0001406b8ffd: cmp      r10d, 0x20                                  
  0001406b9001: jbe      0x1406b901e                                 
  0001406b9003: lea      eax, [r9 + r8]                              
  0001406b9007: cdq                                                  
  0001406b9008: sub      eax, edx                                    
  0001406b900a: sar      eax, 1                                      
  0001406b900c: lea      ecx, [rax - 0x10]                           
  0001406b900f: add      eax, r13d                                   
  0001406b9012: mov      dword ptr [rbp + 0x3148], eax               
  0001406b9018: mov      dword ptr [rbp + 0x3140], ecx               
  0001406b901e: mov      ecx, dword ptr [rbp + 0x314c]               
  0001406b9024: mov      eax, ecx                                    
  0001406b9026: mov      edx, dword ptr [rbp + 0x3144]               
  0001406b902c: sub      eax, edx                                    
  0001406b902e: cmp      eax, 0x20                                   
  0001406b9031: jbe      0x1406b904d                                 
  0001406b9033: lea      eax, [rcx + rdx]                            
  0001406b9036: cdq                                                  
  0001406b9037: sub      eax, edx                                    
  0001406b9039: sar      eax, 1                                      
  0001406b903b: lea      ecx, [rax - 0x10]                           
  0001406b903e: add      eax, r13d                                   
  0001406b9041: mov      dword ptr [rbp + 0x314c], eax               
  0001406b9047: mov      dword ptr [rbp + 0x3144], ecx               
  0001406b904d: lea      rcx, [rbp + 0x1120]                         
  0001406b9054: call     0x1406bbf90                                 
  0001406b9059: lea      rcx, [rbp + 0x3140]                         
  0001406b9060: call     0x1406bbf90                                 
  0001406b9065: mov      rax, qword ptr [rbp - 0x30]                 
  0001406b9069: mov      r14d, r15d                                  
  0001406b906c: test     byte ptr [rax], 1                           
  0001406b906f: je       0x1406b908f                                 
  0001406b9071: mov      rcx, qword ptr [rbp + 0x41b0]               
  0001406b9078: call     0x1406bbf20                                   ; FUN_1406bbf20 (106B)
  0001406b907d: test     al, al                                      
  0001406b907f: mov      rax, qword ptr [rbp - 0x30]                 
  0001406b9083: je       0x1406b908f                                 
  0001406b9085: mov      dword ptr [rbp - 0x20], 0x11                
  0001406b908c: mov      r14d, r13d                                  
  0001406b908f: movzx    eax, byte ptr [rax]                         
  0001406b9092: shr      al, 7                                       
  0001406b9095: not      al                                          
  0001406b9097: test     al, 1                                       
  0001406b9099: je       0x1406b90da                                 
  0001406b909b: mov      rax, qword ptr [rbp + 0x41b0]               
  0001406b90a2: mov      rax, qword ptr [rax]                        
  0001406b90a5: shl      rax, 5                                      
  0001406b90a9: test     byte ptr [rax + 0xeb], 0x40                 
  0001406b90b0: je       0x1406b90da                                 
  0001406b90b2: mov      edx, dword ptr [rip + 0x2414fe0]              ; 0x142ace098 .rdata 0x142ace098 (u32=0x2000, f32=1.1479e-41, f64=4.0474e-320)
  0001406b90b8: lea      rcx, [rbp + 0x1120]                         
  0001406b90bf: not      edx                                         
  0001406b90c1: call     0x1406b5310                                 
  0001406b90c6: mov      edx, dword ptr [rip + 0x2414fcc]              ; 0x142ace098 .rdata 0x142ace098 (u32=0x2000, f32=1.1479e-41, f64=4.0474e-320)
  0001406b90cc: lea      rcx, [rbp + 0x3140]                         
  0001406b90d3: not      edx                                         
  0001406b90d5: call     0x1406b5310                                 
  0001406b90da: mov      rax, qword ptr [rbp + 0x30]                 
  0001406b90de: mov      ecx, dword ptr [rbp - 0x20]                 
  0001406b90e1: shl      rax, 5                                      
  0001406b90e5: test     rax, rax                                    
  0001406b90e8: je       0x1406b90f7                                 
  0001406b90ea: mov      eax, dword ptr [rax + 0x9c]                 
  0001406b90f0: or       ecx, eax                                    
  0001406b90f2: not      eax                                         
  0001406b90f4: and      r14d, eax                                   
  0001406b90f7: lea      rax, [rbp + 0x41b8]                         
  0001406b90fe: mov      qword ptr [rbp - 0x18], 0                   
  0001406b9106: mov      r9d, ecx                                    
  0001406b9109: mov      qword ptr [rsp + 0x20], rax                 
  0001406b910e: lea      rcx, [rbp + 0x1120]                         
  0001406b9115: mov      r8d, ebx                                    
  0001406b9118: lea      rdx, [rbp - 0x18]                           
  0001406b911c: call     0x1406b4e90                                   ; FUN_1406b4e90 (490B)
  0001406b9121: lea      rax, [rbp + 0x41b8]                         
  0001406b9128: mov      qword ptr [rbp - 0x18], 0                   
  0001406b9130: mov      r9d, r14d                                   
  0001406b9133: mov      qword ptr [rsp + 0x20], rax                 
  0001406b9138: mov      r8d, ebx                                    
  0001406b913b: lea      rdx, [rbp - 0x18]                           
  0001406b913f: lea      rcx, [rbp + 0x3140]                         
  0001406b9146: call     0x1406b4e90                                   ; FUN_1406b4e90 (490B)
  0001406b914b: mov      rbx, qword ptr [rbp - 0x30]                 
  0001406b914f: mov      r8d, dword ptr [rbp + 0x2138]               
  0001406b9156: lea      rcx, [rbp + 0x2140]                         
  0001406b915d: mov      edx, dword ptr [rbp + 0x2130]               
  0001406b9163: mov      eax, r8d                                    
  0001406b9166: mov      r9d, dword ptr [rbp + 0x2134]               
  0001406b916d: sub      eax, edx                                    
  0001406b916f: sub      r9d, dword ptr [rbp + 0x213c]               
  0001406b9176: cdqe                                                 
  0001406b9178: lea      rcx, [rcx + rax*4]                          
  0001406b917c: nop      dword ptr [rax]                             
  0001406b9180: sub      edx, r8d                                    
  0001406b9183: movsxd   rax, edx                                    
  0001406b9186: nop      word ptr [rax + rax]                        
  0001406b9190: and      dword ptr [rcx + rax*4], 0xffffde6f         
  0001406b9197: add      rax, 1                                      
  0001406b919b: js       0x1406b9190                                 
  0001406b919d: sub      rcx, -0x80                                  
  0001406b91a1: add      r9d, 1                                      
  0001406b91a5: jns      0x1406b91b6                                 
  0001406b91a7: mov      r8d, dword ptr [rbp + 0x2138]               
  0001406b91ae: mov      edx, dword ptr [rbp + 0x2130]               
  0001406b91b4: jmp      0x1406b9180                                 
  0001406b91b6: lea      r9, [rbp + 0x41b8]                          
  0001406b91bd: mov      qword ptr [rbp - 0x18], 0                   
  0001406b91c5: lea      r8, [rbp + 0x2130]                          
  0001406b91cc: lea      rdx, [rbp - 0x18]                           
  0001406b91d0: lea      rcx, [rbp + 0x110]                          
  0001406b91d7: call     0x1406b4100                                   ; FUN_1406b4100 (191B)
  0001406b91dc: cmp      byte ptr [rbp - 0x7e], 0                    
  0001406b91e0: mov      r14, qword ptr [rbp + 0x41b0]               
  0001406b91e7: je       0x1406b9342                                 
  0001406b91ed: cmp      dword ptr [r14 + 0x30], 0                   
  0001406b91f2: je       0x1406b9342                                 
  0001406b91f8: cmp      dword ptr [rbp - 8], 0                      
  0001406b91fc: jne      0x1406b9342                                 
  0001406b9202: mov      rcx, qword ptr [rbp + 0x50]                 
  0001406b9206: call     0x140792790                                 
  0001406b920b: movzx    ecx, word ptr [rbx]                         
  0001406b920e: mov      r14d, eax                                   
  0001406b9211: shr      cl, 6                                       
  0001406b9214: test     cl, 1                                       
  0001406b9217: je       0x1406b9235                                 
  0001406b9219: mov      r8d, dword ptr [rbp + 0x4c]                 
  0001406b921d: lea      rcx, [rbp + 0x41b8]                         
  0001406b9224: mov      edx, dword ptr [rbp + 0x48]                 
  0001406b9227: sar      r8d, 0xc                                    
  0001406b922b: sar      edx, 0xc                                    
  0001406b922e: call     0x1406db450                                 
  0001406b9233: mov      esi, dword ptr [rax]                        
  0001406b9235: movzx    ecx, word ptr [rbx]                         
  0001406b9238: mov      rax, rbx                                    
  0001406b923b: mov      rax, qword ptr [rbp + 0x30]                 
  0001406b923f: movzx    ebx, cl                                     
  0001406b9242: shr      bl, 5                                       
  0001406b9245: and      bl, 1                                       
  0001406b9248: shl      rax, 5                                      
  0001406b924c: test     rax, rax                                    
  0001406b924f: je       0x1406b926a                                 
  0001406b9251: cmp      dword ptr [rax + 0x94], 4                   
  0001406b9258: jne      0x1406b926a                                 
  0001406b925a: mov      rax, qword ptr [rbp + 0x41a8]               
  0001406b9261: mov      rax, qword ptr [rax]                        
  0001406b9264: mov      qword ptr [rbp - 0x50], rax                 
  0001406b9268: jmp      0x1406b926e                                 
  0001406b926a: mov      qword ptr [rbp - 0x50], rdi                 
  0001406b926e: cmp      dword ptr [rbp + 0x10], 0                   
  0001406b9272: lea      rdi, [rbp - 0x50]                           
  0001406b9276: jbe      0x1406b928f                                 
  0001406b9278: lea      rdx, [rbp - 0x40]                           
  0001406b927c: lea      rcx, [rbp + 0x28]                           
  0001406b9280: call     0x1406be3b0                                   ; FUN_1406be3b0 (201B)
  0001406b9285: mov      r15d, dword ptr [rax]                       
  0001406b9288: mov      rax, qword ptr [rbp - 0x30]                 
  0001406b928c: movzx    ecx, word ptr [rax]                         
  0001406b928f: movzx    eax, byte ptr [rbp - 0x28]                  
  0001406b9293: mov      rdx, qword ptr [rbp + 0x41a8]               
  0001406b929a: mov      dword ptr [rsp + 0x70], r14d                
  0001406b929f: mov      dword ptr [rsp + 0x68], esi                 
  0001406b92a3: mov      byte ptr [rsp + 0x60], bl                   
  0001406b92a7: shr      cl, 2                                       
  0001406b92aa: test     cl, 1                                       
  0001406b92ad: mov      rcx, r12                                    
  0001406b92b0: cmovne   r13d, eax                                   
  0001406b92b4: lea      rax, [rbp + 0x48]                           
  0001406b92b8: mov      qword ptr [rsp + 0x58], rax                 
  0001406b92bd: lea      rax, [rbp + 0x10]                           
  0001406b92c1: mov      qword ptr [rsp + 0x50], rdi                 
  0001406b92c6: mov      dword ptr [rsp + 0x48], r15d                
  0001406b92cb: mov      qword ptr [rsp + 0x40], rax                 
  0001406b92d0: lea      rax, [rbp + 0x1120]                         
  0001406b92d7: mov      byte ptr [rsp + 0x38], r13b                 
  0001406b92dc: mov      qword ptr [rsp + 0x30], rax                 
  0001406b92e1: lea      rax, [rbp + 0x3140]                         
  0001406b92e8: mov      qword ptr [rsp + 0x28], rax                 
  0001406b92ed: lea      rax, [rbp + 0x110]                          
  0001406b92f4: mov      qword ptr [rsp + 0x20], rax                 
  0001406b92f9: mov      rax, qword ptr [rbp + 0x41b0]               
  0001406b9300: mov      r9, rax                                     
  0001406b9303: mov      r8d, dword ptr [rax + 0x30]                 
  0001406b9307: call     0x1406b97a0                                   ; FUN_1406b97a0 (1632B)
  0001406b930c: lea      rcx, [rbp - 8]                              
  0001406b9310: call     0x1406b5250                                   ; FUN_1406b5250 (82B)
  0001406b9315: lea      rcx, [rbp + 0x10]                           
  0001406b9319: call     0x1406b52b0                                   ; FUN_1406b52b0 (82B)
  0001406b931e: lea      rcx, [rbp + 0x90]                           
  0001406b9325: call     0x1405937f0                                   ; FUN_1405937f0 (80B)
  0001406b932a: mov      rcx, qword ptr [rbp - 0x40]                 
  0001406b932e: test     rcx, rcx                                    
  0001406b9331: je       0x1406b966f                                 
  0001406b9337: mov      rax, qword ptr [rcx]                        
  0001406b933a: call     qword ptr [rax + 0x18]                      
  0001406b933d: jmp      0x1406b966f                                 
  0001406b9342: mov      rdi, qword ptr [rbp + 0x41a8]               
  0001406b9349: lea      r9, [rbp + 0x41b0]                          
  0001406b9350: mov      rdx, rdi                                    
  0001406b9353: lea      r8, [rbp + 0x3140]                          
  0001406b935a: lea      rcx, [rbp + 0x110]                          
  0001406b9361: call     0x1406b4570                                   ; FUN_1406b4570 (191B)
  0001406b9366: lea      r9, [rbp + 0x41b0]                          
  0001406b936d: mov      rdx, rdi                                    
  0001406b9370: lea      r8, [rbp + 0x1120]                          
  0001406b9377: lea      rcx, [rbp + 0x110]                          
  0001406b937e: call     0x1406b38e0                                   ; FUN_1406b38e0 (191B)
  0001406b9383: cmp      byte ptr [rbp - 0x7e], 0                    
  0001406b9387: je       0x1406b93d6                                 
  0001406b9389: mov      edx, dword ptr [rdi]                        
  0001406b938b: mov      ecx, dword ptr [rdi + 4]                    
  0001406b938e: mov      r9d, dword ptr [rbp + 0x1128]               
  0001406b9395: mov      r8d, dword ptr [rbp + 0x112c]               
  0001406b939c: sar      edx, 0xc                                    
  0001406b939f: sar      ecx, 0xc                                    
  0001406b93a2: add      r9d, edx                                    
  0001406b93a5: add      edx, dword ptr [rbp + 0x1120]               
  0001406b93ab: add      r8d, ecx                                    
  0001406b93ae: add      ecx, dword ptr [rbp + 0x1124]               
  0001406b93b4: mov      dword ptr [rbp - 0x50], edx                 
  0001406b93b7: lea      rdx, [rbp - 0x50]                           
  0001406b93bb: mov      dword ptr [rbp - 0x4c], ecx                 
  0001406b93be: lea      rcx, [rbp + 0x110]                          
  0001406b93c5: mov      dword ptr [rbp - 0x48], r9d                 
  0001406b93c9: mov      dword ptr [rbp - 0x44], r8d                 
  0001406b93cd: call     0x1406bbc50                                   ; FUN_1406bbc50 (81B)
  0001406b93d2: mov      ebx, eax                                    
  0001406b93d4: jmp      0x1406b9407                                 
  0001406b93d6: lea      r9, [rbp + 0x41b0]                          
  0001406b93dd: mov      dword ptr [rbp + 0x41b0], r15d              
  0001406b93e4: lea      r8, [rbp + 0x1120]                          
  0001406b93eb: mov      byte ptr [rbp + 0x41b4], 0                  
  0001406b93f2: mov      rdx, rdi                                    
  0001406b93f5: lea      rcx, [rbp + 0x110]                          
  0001406b93fc: call     0x1406b3b90                                   ; FUN_1406b3b90 (196B)
  0001406b9401: mov      ebx, dword ptr [rbp + 0x41b0]               
  0001406b9407: test     ebx, ebx                                    
  0001406b9409: je       0x1406b95aa                                 
  0001406b940f: bt       ebx, 8                                      
  0001406b9413: jae      0x1406b9422                                 
  0001406b9415: mov      dword ptr [r12], 0x2c                       
  0001406b941d: jmp      0x1406b9621                                 
  0001406b9422: cmp      byte ptr [rbp - 0x5c], 0                    
  0001406b9426: mov      rax, qword ptr [rdi]                        
  0001406b9429: mov      qword ptr [rbp + 0x41b0], rax               
  0001406b9430: je       0x1406b948f                                 
  0001406b9432: mov      edx, dword ptr [rbp - 0x1c]                 
  0001406b9435: mov      rcx, qword ptr [rbp + 0x50]                 
  0001406b9439: call     0x1407926b0                                   ; FUN_1407926b0 (115B)
  0001406b943e: mov      rcx, qword ptr [r14]                        
  0001406b9441: mov      r8d, eax                                    
  0001406b9444: mov      rdx, rcx                                    
  0001406b9447: shl      rcx, 5                                      
  0001406b944b: shr      rdx, 0x3b                                   
  0001406b944f: mov      rcx, qword ptr [rcx + 0x18]                 
  0001406b9453: mov      rdx, qword ptr [rcx + rdx*8]                
  0001406b9457: lea      rcx, [rbp + 0x41b0]                         
  0001406b945e: mov      edx, dword ptr [rdx + 0x258]                
  0001406b9464: call     0x1406b5d50                                   ; FUN_1406b5d50 (241B)
  0001406b9469: test     al, al                                      
  0001406b946b: je       0x1406b9482                                 
  0001406b946d: mov      ecx, dword ptr [rbp + 0x41b4]               
  0001406b9473: mov      eax, dword ptr [rbp + 0x41b0]               
  0001406b9479: xor      ecx, dword ptr [rdi + 4]                    
  0001406b947c: xor      eax, dword ptr [rdi]                        
  0001406b947e: or       ecx, eax                                    
  0001406b9480: je       0x1406b94c8                                 
  0001406b9482: mov      dword ptr [r12], 0x28                       
  0001406b948a: jmp      0x1406b9621                                 
  0001406b948f: mov      rax, qword ptr [r14]                        
  0001406b9492: mov      rcx, rax                                    
  0001406b9495: shl      rax, 5                                      
  0001406b9499: shr      rcx, 0x3b                                   
  0001406b949d: mov      rax, qword ptr [rax + 0x18]                 
  0001406b94a1: mov      rcx, qword ptr [rax + rcx*8]                
  0001406b94a5: mov      edx, dword ptr [rcx + 0x258]                
  0001406b94ab: lea      rcx, [rbp + 0x41b0]                         
  0001406b94b2: call     0x1406b5cc0                                   ; FUN_1406b5cc0 (134B)
  0001406b94b7: test     al, al                                      
  0001406b94b9: jne      0x1406b94c8                                 
  0001406b94bb: mov      dword ptr [r12], 0x28                       
  0001406b94c3: jmp      0x1406b9621                                 
  0001406b94c8: test     bl, 2                                       
  0001406b94cb: je       0x1406b94da                                 
  0001406b94cd: mov      dword ptr [r12], 0x2b                       
  0001406b94d5: jmp      0x1406b9621                                 
  0001406b94da: test     bl, 4                                       
  0001406b94dd: je       0x1406b94ec                                 
  0001406b94df: mov      dword ptr [r12], 0x2e                       
  0001406b94e7: jmp      0x1406b9621                                 
  0001406b94ec: test     bl, 8                                       
  0001406b94ef: je       0x1406b94fe                                 
  0001406b94f1: mov      dword ptr [r12], 0x2a                       
  0001406b94f9: jmp      0x1406b9621                                 
  0001406b94fe: bt       ebx, 0xd                                    
  0001406b9502: jae      0x1406b9511                                 
  0001406b9504: mov      dword ptr [r12], 0x32                       
  0001406b950c: jmp      0x1406b9621                                 
  0001406b9511: test     r13b, bl                                    
  0001406b9514: je       0x1406b94cd                                 
  0001406b9516: mov      r8d, 0x1010                                 
  0001406b951c: lea      rdx, [rbp + 0x110]                          
  0001406b9523: lea      rcx, [rbp + 0x1120]                         
  0001406b952a: call     0x141bc2490                                   ; FUN_141bc2490 (1653B)
  0001406b952f: lea      r9, [rbp + 0x41b0]                          
  0001406b9536: mov      rdx, rdi                                    
  0001406b9539: lea      r8, [rbp + 0x3140]                          
  0001406b9540: lea      rcx, [rbp + 0x1120]                         
  0001406b9547: call     0x1406b38e0                                   ; FUN_1406b38e0 (191B)
  0001406b954c: mov      edx, dword ptr [rdi]                        
  0001406b954e: mov      ecx, dword ptr [rdi + 4]                    
  0001406b9551: mov      r9d, dword ptr [rbp + 0x3148]               
  0001406b9558: mov      r8d, dword ptr [rbp + 0x314c]               
  0001406b955f: sar      edx, 0xc                                    
  0001406b9562: sar      ecx, 0xc                                    
  0001406b9565: add      r9d, edx                                    
  0001406b9568: add      edx, dword ptr [rbp + 0x3140]               
  0001406b956e: add      r8d, ecx                                    
  0001406b9571: add      ecx, dword ptr [rbp + 0x3144]               
  0001406b9577: mov      dword ptr [rbp - 0x50], edx                 
  0001406b957a: lea      rdx, [rbp - 0x50]                           
  0001406b957e: mov      dword ptr [rbp - 0x4c], ecx                 
  0001406b9581: lea      rcx, [rbp + 0x1120]                         
  0001406b9588: mov      dword ptr [rbp - 0x48], r9d                 
  0001406b958c: mov      dword ptr [rbp - 0x44], r8d                 
  0001406b9590: call     0x1406bbc50                                   ; FUN_1406bbc50 (81B)
  0001406b9595: test     eax, eax                                    
  0001406b9597: mov      ecx, 0x2d                                   
  0001406b959c: mov      edx, 0x30                                   
  0001406b95a1: cmovne   ecx, edx                                    
  0001406b95a4: mov      dword ptr [r12], ecx                        
  0001406b95a8: jmp      0x1406b9621                                 
  0001406b95aa: cmp      byte ptr [r14 + 0x37], 0                    
  0001406b95af: je       0x1406b961d                                 
  0001406b95b1: cmp      dword ptr [rbp - 8], 0                      
  0001406b95b5: je       0x1406b961d                                 
  0001406b95b7: mov      rax, qword ptr [rbp + 0x38]                 
  0001406b95bb: mov      r9, r15                                     
  0001406b95be: movzx    edx, byte ptr [r14 + 0x38]                  
  0001406b95c3: movzx    r8d, byte ptr [r14 + 0x36]                  
  0001406b95c8: test     rax, rax                                    
  0001406b95cb: je       0x1406b95d1                                 
  0001406b95cd: mov      r9, qword ptr [rax + 0x18]                  
  0001406b95d1: mov      rax, qword ptr [r14]                        
  0001406b95d4: mov      rcx, rax                                    
  0001406b95d7: mov      byte ptr [rsp + 0x28], dl                   
  0001406b95db: shr      rcx, 0x3b                                   
  0001406b95df: mov      rdx, rdi                                    
  0001406b95e2: shl      rax, 5                                      
  0001406b95e6: mov      byte ptr [rsp + 0x20], r8b                  
  0001406b95eb: mov      rax, qword ptr [rax + 0x18]                 
  0001406b95ef: mov      rcx, qword ptr [rax + rcx*8]                
  0001406b95f3: mov      r8d, dword ptr [rcx + 0x250]                
  0001406b95fa: lea      rcx, [rbp - 8]                              
  0001406b95fe: call     0x1406b6390                                   ; FUN_1406b6390 (2552B)
  0001406b9603: test     eax, eax                                    
  0001406b9605: jns      0x1406b9611                                 
  0001406b9607: mov      dword ptr [r12], 0x2b                       
  0001406b960f: jmp      0x1406b9621                                 
  0001406b9611: jle      0x1406b961d                                 
  0001406b9613: mov      dword ptr [r12], 4                          
  0001406b961b: jmp      0x1406b9621                                 
  0001406b961d: mov      dword ptr [r12], r15d                       
  0001406b9621: mov      rax, qword ptr [rip + 0x3835c60]              ; 0x143eef288 DAT_143eef288 (.bss)
  0001406b9628: mov      qword ptr [r12 + 8], r15                    
  0001406b962d: mov      qword ptr [r12 + 0x10], rax                 
  0001406b9632: mov      qword ptr [r12 + 0x18], r15                 
  0001406b9637: jmp      0x1406b930c                                 
  0001406b963c: mov      rdx, rbx                                    
  0001406b963f: mov      rcx, r14                                    
  0001406b9642: call     0x1406b6fe0                                   ; FUN_1406b6fe0 (98B)
  0001406b9647: test     al, al                                      
  0001406b9649: je       0x1406b9651                                 
  0001406b964b: mov      dword ptr [r12], r15d                       
  0001406b964f: jmp      0x1406b9659                                 
  0001406b9651: mov      dword ptr [r12], 0x28                       
  0001406b9659: mov      rax, qword ptr [rip + 0x3835c28]              ; 0x143eef288 DAT_143eef288 (.bss)
  0001406b9660: mov      qword ptr [r12 + 0x18], r15                 
  0001406b9665: mov      qword ptr [r12 + 0x10], rax                 
  0001406b966a: mov      qword ptr [r12 + 8], r15                    
  0001406b966f: mov      rdi, qword ptr [rsp + 0x4260]               
  0001406b9677: mov      rsi, qword ptr [rsp + 0x4268]               
  0001406b967f: mov      r13, qword ptr [rsp + 0x4258]               
