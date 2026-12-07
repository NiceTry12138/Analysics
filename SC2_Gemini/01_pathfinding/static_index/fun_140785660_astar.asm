
=== FUN_140785660 @ 0x140785660 [0x140785660..0x140789223, total=15299B, showing=15299B] ===
  000140785660: mov      qword ptr [rsp + 0x20], r9                  
  000140785665: mov      dword ptr [rsp + 0x18], r8d                 
  00014078566a: push     rbp                                         
  00014078566b: push     rbx                                         
  00014078566c: push     rsi                                         
  00014078566d: push     rdi                                         
  00014078566e: push     r12                                         
  000140785670: push     r14                                         
  000140785672: push     r15                                         
  000140785674: lea      rbp, [rsp - 0x8290]                         
  00014078567c: mov      eax, 0x8390                                 
  000140785681: call     0x141bba710                                   ; FUN_141bba710 (78B)
  000140785686: sub      rsp, rax                                    
  000140785689: mov      rsi, qword ptr [rbp + 0x82f0]               
  000140785690: xor      ebx, ebx                                    
  000140785692: mov      eax, r8d                                    
  000140785695: lea      rdi, [rsi + 8]                              
  000140785699: mov      qword ptr [rbp + 0x90], rax                 
  0001407856a0: mov      r14, r9                                     
  0001407856a3: mov      r12d, r8d                                   
  0001407856a6: mov      qword ptr [rbp - 0x18], rdi                 
  0001407856aa: and      byte ptr [rax + rdx + 4], 0xf0              
  0001407856af: mov      r15, qword ptr [r9 + 0x58]                  
  0001407856b3: mov      dword ptr [rbp + 0x100], ecx                
  0001407856b9: mov      ecx, 0x10000                                
  0001407856be: mov      dword ptr [rbp + 0x104], 0xffffffff         
  0001407856c8: mov      qword ptr [rbp + 0x108], rbx                
  0001407856cf: mov      dword ptr [rbp + 0x118], 0xffffffff         
  0001407856d9: mov      byte ptr [rbp + 0x12c], bl                  
  0001407856df: mov      dword ptr [rbp + 0x130], 0xffffffff         
  0001407856e9: mov      qword ptr [rbp + 0x138], rbx                
  0001407856f0: mov      eax, dword ptr [rsi + 0x18]                 
  0001407856f3: test     eax, eax                                    
  0001407856f5: mov      dword ptr [rbp + 0x114], ebx                
  0001407856fb: cmovne   ecx, eax                                    
  0001407856fe: mov      qword ptr [rbp - 0x70], r15                 
  000140785702: mov      dword ptr [rbp + 0x110], ecx                
  000140785708: mov      ecx, 2                                      
  00014078570d: mov      rax, qword ptr [rdi]                        
  000140785710: mov      qword ptr [rbp + 0x11c], rax                
  000140785717: mov      qword ptr [rbp + 0x124], rax                
  00014078571e: lea      rax, [rbp + 0x60]                           
  000140785722: mov      qword ptr [rax], rbx                        
  000140785725: lea      rax, [rax + 8]                              
  000140785729: sub      rcx, 1                                      
  00014078572d: jne      0x140785722                                 
  00014078572f: mov      rax, qword ptr [rdi]                        
  000140785732: mov      rdx, rdi                                    
  000140785735: mov      qword ptr [rsp + 0x8388], r13               
  00014078573d: mov      rcx, r15                                    
  000140785740: mov      qword ptr [rbp + 0x60], rax                 
  000140785744: mov      qword ptr [rbp + 0x68], rax                 
  000140785748: movaps   xmmword ptr [rsp + 0x8370], xmm6            
  000140785750: call     0x1407971d0                                   ; FUN_1407971d0 (226B)
  000140785755: mov      dword ptr [rbp - 0x20], eax                 
  000140785758: test     eax, eax                                    
  00014078575a: je       0x14078919c                                 
  000140785760: mov      rdx, rsi                                    
  000140785763: mov      rcx, r15                                    
  000140785766: call     0x1407971d0                                   ; FUN_1407971d0 (226B)
  00014078576b: mov      dword ptr [rbp + 0xd0], eax                 
  000140785771: mov      r10d, eax                                   
  000140785774: test     eax, eax                                    
  000140785776: je       0x14078919c                                 
  00014078577c: mov      dword ptr [rbp + 0x118], eax                
  000140785782: xorps    xmm0, xmm0                                  
  000140785785: mov      dword ptr [rsp + 0x38], ebx                 
  000140785789: movaps   xmm6, xmm0                                  
  00014078578c: mov      eax, dword ptr [rsi + 0x10]                 
  00014078578f: add      eax, 0xffffff00                             
  000140785794: cmovs    eax, ebx                                    
  000140785797: mov      dword ptr [rsp + 0x38], eax                 
  00014078579b: imul     eax, eax                                    
  00014078579e: add      eax, 0xffff                                 
  0001407857a3: shr      eax, 0x10                                   
  0001407857a6: mov      dword ptr [rsp + 0x3c], eax                 
  0001407857aa: lea      eax, [rax*4]                                
  0001407857b1: mov      dword ptr [rsp + 0x40], eax                 
  0001407857b5: mov      r8d, dword ptr [rdi]                        
  0001407857b8: mov      edi, dword ptr [rdi + 4]                    
  0001407857bb: mov      ebx, dword ptr [rsi + 4]                    
  0001407857be: mov      r9d, dword ptr [rsi]                        
  0001407857c1: mov      eax, r9d                                    
  0001407857c4: sar      eax, 8                                      
  0001407857c7: and      eax, 0xfff                                  
  0001407857cc: sar      edi, 8                                      
  0001407857cf: sar      ebx, 8                                      
  0001407857d2: and      edi, 0xfff                                  
  0001407857d8: and      ebx, 0xfff                                  
  0001407857de: shl      edi, 0xc                                    
  0001407857e1: shl      ebx, 0xc                                    
  0001407857e4: or       ebx, eax                                    
  0001407857e6: mov      eax, r8d                                    
  0001407857e9: sar      eax, 8                                      
  0001407857ec: mov      ecx, ebx                                    
  0001407857ee: and      eax, 0xfff                                  
  0001407857f3: shr      ecx, 0xc                                    
  0001407857f6: or       edi, eax                                    
  0001407857f8: mov      dword ptr [rbp + 0x50], ecx                 
  0001407857fb: mov      r13d, edi                                   
  0001407857fe: mov      dword ptr [rbp + 8], edi                    
  000140785801: and      r13d, 0xfff                                 
  000140785808: mov      dword ptr [rbp - 0x78], edi                 
  00014078580b: mov      edx, edi                                    
  00014078580d: mov      dword ptr [rbp + 0x10], r13d                
  000140785811: shr      edx, 0xc                                    
  000140785814: mov      eax, ebx                                    
  000140785816: and      eax, 0xfff                                  
  00014078581b: mov      dword ptr [rbp - 0x38], edx                 
  00014078581e: mov      dword ptr [rbp + 0x48], eax                 
  000140785821: sub      ecx, edx                                    
  000140785823: sub      eax, r13d                                   
  000140785826: imul     ecx, ecx                                    
  000140785829: imul     eax, eax                                    
  00014078582c: add      ecx, eax                                    
  00014078582e: cvtsi2ss xmm0, ecx                                   
  000140785832: sqrtss   xmm0, xmm0                                  
  000140785836: cvttss2si edi, xmm0                                   
  00014078583a: nop      word ptr [rax + rax]                        
  000140785840: inc      edi                                         
  000140785842: mov      eax, edi                                    
  000140785844: imul     eax, edi                                    
  000140785847: cmp      eax, ecx                                    
  000140785849: jbe      0x140785840                                 
  00014078584b: nop      dword ptr [rax + rax]                       
  000140785850: dec      edi                                         
  000140785852: mov      eax, edi                                    
  000140785854: imul     eax, edi                                    
  000140785857: cmp      eax, ecx                                    
  000140785859: ja       0x140785850                                 
  00014078585b: cmp      dword ptr [rbp - 0x20], r10d                
  00014078585f: jne      0x14078589a                                 
  000140785861: mov      dword ptr [rbp + 0x130], 0xfffffffe         
  00014078586b: sub      r8d, r9d                                    
  00014078586e: mov      eax, dword ptr [rsi + 0xc]                  
  000140785871: sub      eax, dword ptr [rsi + 4]                    
  000140785874: movsxd   rdx, eax                                    
  000140785877: movsxd   rcx, r8d                                    
  00014078587a: imul     rdx, rdx                                    
  00014078587e: imul     rcx, rcx                                    
  000140785882: add      rcx, rdx                                    
  000140785885: call     0x1401d7160                                   ; FUN_1401d7160 (345B)
  00014078588a: sar      eax, 0xc                                    
  00014078588d: mov      bl, 1                                       
  00014078588f: mov      dword ptr [rbp + 0x110], eax                
  000140785895: jmp      0x14078919c                                   ; FUN_140785660 (15299B)
  00014078589a: mov      ecx, dword ptr [r14 + 0x60]                 
  00014078589e: lea      rax, [rip + 0x1c22b]                          ; 0x1407a1ad0 .text+0x7a1ad0
  0001407858a5: mov      qword ptr [rbp + 0xd8], rax                 
  0001407858ac: lea      r8, [rip - 0x21bc63]                          ; 0x140569c50 .text+0x569c50
  0001407858b3: cmp      ecx, 1                                      
  0001407858b6: mov      dword ptr [rbp - 8], ecx                    
  0001407858b9: lea      rax, [rip + 0x17400]                          ; 0x14079ccc0 FUN_14079ccc0 (size=10274)
  0001407858c0: mov      qword ptr [rbp + 0xe0], r8                  
  0001407858c7: lea      rdx, [rip + 0x13b72]                          ; 0x140799440 FUN_140799440 (size=14426)
  0001407858ce: mov      qword ptr [rbp + 0x1b0], r8                 
  0001407858d5: cmove    rax, rdx                                    
  0001407858d9: mov      qword ptr [rbp + 0xe8], rax                 
  0001407858e0: lea      rax, [rip + 0x1c329]                          ; 0x1407a1c10 FUN_1407a1c10 (size=43)
  0001407858e7: jne      0x140785907                                 
  0001407858e9: lea      rax, [rip + 0x1c1f0]                          ; 0x1407a1ae0 .text+0x7a1ae0
  0001407858f0: mov      qword ptr [rbp + 0x1a8], rax                
  0001407858f7: lea      rax, [rip + 0xa5c2]                           ; 0x14078fec0 FUN_14078fec0 (size=2501)
  0001407858fe: mov      qword ptr [rbp + 0x1b8], rax                
  000140785905: jmp      0x14078590e                                   ; FUN_140785660 (15299B)
  000140785907: mov      qword ptr [rbp + 0x1a8], rax                
  00014078590e: mov      eax, dword ptr [rsi + 0x14]                 
  000140785911: shl      eax, 4                                      
  000140785914: sar      eax, 0xc                                    
  000140785917: inc      eax                                         
  000140785919: mov      qword ptr [rbp + 0x6260], r15               
  000140785920: imul     eax, eax                                    
  000140785923: lea      r15, [rip + 0x3be5286]                        ; 0x14436abb0 DAT_14436abb0 (.bss)
  00014078592a: xor      r12d, r12d                                  
  00014078592d: mov      dword ptr [rbp + 0x6268], r12d              
  000140785934: mov      dword ptr [rbp + 0x250], r12d               
  00014078593b: mov      dword ptr [rbp + 0x178], eax                
  000140785941: movzx    esi, byte ptr [rip + 0x341ceba]               ; 0x143ba2802 DAT_143ba2802 (.data, init=0x1020000000000ff)
  000140785948: xor      edx, edx                                    
  00014078594a: inc      sil                                         
  00014078594d: mov      r8d, 0x100                                  
  000140785953: movzx    ecx, sil                                    
  000140785957: shl      rcx, 8                                      
  00014078595b: add      rcx, r15                                    
  00014078595e: mov      byte ptr [rip + 0x341ce9d], sil               ; 0x143ba2802 DAT_143ba2802 (.data, init=0x1020000000000ff)
  000140785965: call     0x141bc2b40                                   ; FUN_141bc2b40 (400B)
  00014078596a: test     sil, sil                                    
  00014078596d: je       0x140785941                                 
  00014078596f: mov      r10d, dword ptr [rbp + 0xd0]                
  000140785976: lea      rcx, [rip + 0x3bf5233]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  00014078597d: mov      edx, dword ptr [rbp + 0x250]                
  000140785983: inc      edx                                         
  000140785985: mov      qword ptr [rbp + 0x98], r10                 
  00014078598c: mov      dword ptr [rbp + 0xc0], r10d                
  000140785993: mov      byte ptr [r10 + r15], sil                   
  000140785997: lea      rax, [r10 + r10*2]                          
  00014078599b: mov      r15, qword ptr [rbp - 0x70]                 
  00014078599f: mov      dword ptr [rcx + rax*4], r10d               
  0001407859a3: mov      dword ptr [rcx + rax*4 + 4], r12d           
  0001407859a8: mov      dword ptr [rcx + rax*4 + 8], edi            
  0001407859ac: mov      dword ptr [rbp + 0xc4], edi                 
  0001407859b2: mov      dword ptr [rbp + 0x250], edx                
  0001407859b8: cmp      edx, 1                                      
  0001407859bb: jbe      0x140785a0a                                 
  0001407859bd: nop      dword ptr [rax]                             
  0001407859c0: mov      r8d, edx                                    
  0001407859c3: shr      r8d, 1                                      
  0001407859c6: lea      eax, [r8 - 1]                               
  0001407859ca: lea      r9, [rax + rax*2]                           
  0001407859ce: cmp      dword ptr [rbp + r9*4 + 0x258], edi         
  0001407859d6: jl       0x140785a0a                                 
  0001407859d8: movsd    xmm0, qword ptr [rbp + r9*4 + 0x254]        
  0001407859e2: lea      eax, [rdx - 1]                              
  0001407859e5: lea      rdx, [rax + rax*2]                          
  0001407859e9: movsd    qword ptr [rbp + rdx*4 + 0x254], xmm0       
  0001407859f2: mov      eax, dword ptr [rbp + r9*4 + 0x25c]         
  0001407859fa: mov      dword ptr [rbp + rdx*4 + 0x25c], eax        
  000140785a01: mov      edx, r8d                                    
  000140785a04: cmp      r8d, 1                                      
  000140785a08: ja       0x1407859c0                                 
  000140785a0a: movsd    xmm0, qword ptr [rbp + 0xc0]                
  000140785a12: lea      eax, [rdx - 1]                              
  000140785a15: mov      edi, dword ptr [rbp + 0x48]                 
  000140785a18: lea      rax, [rax + rax*2]                          
  000140785a1c: mov      esi, dword ptr [rbp + 0x50]                 
  000140785a1f: mov      r12d, r10d                                  
  000140785a22: movsd    qword ptr [rbp + rax*4 + 0x254], xmm0       
  000140785a2b: mov      ecx, esi                                    
  000140785a2d: sub      ecx, dword ptr [rbp - 0x38]                 
  000140785a30: mov      dword ptr [rbp + rax*4 + 0x25c], ebx        
  000140785a37: mov      eax, edi                                    
  000140785a39: sub      eax, r13d                                   
  000140785a3c: imul     ecx, ecx                                    
  000140785a3f: imul     eax, eax                                    
  000140785a42: mov      dword ptr [rsp + 0x4c], r10d                
  000140785a47: add      ecx, eax                                    
  000140785a49: xor      eax, eax                                    
  000140785a4b: mov      dword ptr [rbp + 0x4c], ecx                 
  000140785a4e: mov      dword ptr [rbp - 0x74], eax                 
  000140785a51: mov      edx, dword ptr [rbp + 0x250]                
  000140785a57: mov      ecx, 1                                      
  000140785a5c: test     edx, edx                                    
  000140785a5e: je       0x140785b81                                 
  000140785a64: cmp      eax, 0x800                                  
  000140785a69: jg       0x140785b81                                 
  000140785a6f: movsd    xmm0, qword ptr [rbp + 0x254]               
  000140785a77: mov      r11d, edx                                   
  000140785a7a: mov      r13d, dword ptr [rbp + 0x25c]               
  000140785a81: dec      edx                                         
  000140785a83: mov      r10d, ecx                                   
  000140785a86: mov      dword ptr [rbp + 0x250], edx                
  000140785a8c: shr      r11d, 1                                     
  000140785a8f: movsd    qword ptr [rbp + 0x1d8], xmm0               
  000140785a97: lea      rcx, [rdx + rdx*2]                          
  000140785a9b: movsd    xmm1, qword ptr [rbp + rcx*4 + 0x254]       
  000140785aa4: mov      edi, dword ptr [rbp + rcx*4 + 0x25c]        
  000140785aab: movsd    qword ptr [rbp + 0x1f8], xmm1               
  000140785ab3: cmp      r11d, r10d                                  
  000140785ab6: jb       0x140785b34                                 
  000140785ab8: mov      ebx, dword ptr [rbp + 0x1fc]                
  000140785abe: nop                                                  
  000140785ac0: lea      r8d, [r10 + r10]                            
  000140785ac4: cmp      r8d, edx                                    
  000140785ac7: jae      0x140785ae8                                 
  000140785ac9: lea      eax, [r8 - 1]                               
  000140785acd: lea      rdx, [rax + rax*2]                          
  000140785ad1: mov      eax, dword ptr [rbp + rdx*4 + 0x258]        
  000140785ad8: lea      rcx, [r8 + r8*2]                            
  000140785adc: cmp      dword ptr [rbp + rcx*4 + 0x258], eax        
  000140785ae3: jge      0x140785ae8                                 
  000140785ae5: inc      r8d                                         
  000140785ae8: lea      eax, [r8 - 1]                               
  000140785aec: lea      r9, [rax + rax*2]                           
  000140785af0: cmp      ebx, dword ptr [rbp + r9*4 + 0x258]         
  000140785af8: jl       0x140785b34                                 
  000140785afa: movsd    xmm0, qword ptr [rbp + r9*4 + 0x254]        
  000140785b04: lea      eax, [r10 - 1]                              
  000140785b08: lea      rdx, [rax + rax*2]                          
  000140785b0c: mov      r10d, r8d                                   
  000140785b0f: movsd    qword ptr [rbp + rdx*4 + 0x254], xmm0       
  000140785b18: mov      eax, dword ptr [rbp + r9*4 + 0x25c]         
  000140785b20: mov      dword ptr [rbp + rdx*4 + 0x25c], eax        
  000140785b27: cmp      r8d, r11d                                   
  000140785b2a: ja       0x140785b34                                 
  000140785b2c: mov      edx, dword ptr [rbp + 0x250]                
  000140785b32: jmp      0x140785ac0                                   ; FUN_140785660 (15299B)
  000140785b34: mov      r8d, dword ptr [rbp + 0x1dc]                
  000140785b3b: lea      eax, [r10 - 1]                              
  000140785b3f: lea      rax, [rax + rax*2]                          
  000140785b43: mov      dword ptr [rbp + 0x28], r8d                 
  000140785b47: movsd    qword ptr [rbp + rax*4 + 0x254], xmm1       
  000140785b50: mov      dword ptr [rbp + rax*4 + 0x25c], edi        
  000140785b57: mov      eax, r8d                                    
  000140785b5a: sar      eax, 4                                      
  000140785b5d: cmp      eax, dword ptr [rbp + 0x110]                
  000140785b63: ja       0x14078742d                                 
  000140785b69: mov      r11d, dword ptr [rbp + 0x1d8]               
  000140785b70: lea      r8, [rip + 0x3bf5039]                         ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140785b77: mov      dword ptr [rsp + 0x30], r11d                
  000140785b7c: jmp      0x140785c80                                   ; FUN_140785660 (15299B)
  000140785b81: lea      r8, [rbp - 0x78]                            
  000140785b85: mov      edx, r12d                                   
  000140785b88: mov      rcx, r15                                    
  000140785b8b: call     0x1407919f0                                   ; FUN_1407919f0 (385B)
  000140785b90: mov      ecx, dword ptr [rsp + 0x38]                 
  000140785b94: lea      r9, [rbp + 0x82d0]                          
  000140785b9b: add      ecx, 0x100                                  
  000140785ba1: mov      dword ptr [rbp + 0x82d0], eax               
  000140785ba7: mov      dword ptr [rsp + 0x20], ecx                 
  000140785bab: mov      r8d, r12d                                   
  000140785bae: lea      rcx, [rbp + 0x168]                          
  000140785bb5: mov      rdx, r15                                    
  000140785bb8: mov      r13d, eax                                   
  000140785bbb: call     0x1407a0080                                   ; FUN_1407a0080 (342B)
  000140785bc0: mov      rdx, qword ptr [rbp + 0x168]                
  000140785bc7: mov      qword ptr [rbp + 0x11c], rdx                
  000140785bce: mov      eax, r12d                                   
  000140785bd1: add      rax, rax                                    
  000140785bd4: mov      ebx, r12d                                   
  000140785bd7: movzx    eax, byte ptr [r15 + rax*8 + 0x2001c]       
  000140785be0: movzx    ecx, byte ptr [rax + r14 + 0x2a]            
  000140785be6: cmp      byte ptr [rcx + r14], 0                     
  000140785beb: jne      0x140785c24                                 
  000140785bed: mov      r8d, dword ptr [rsp + 0x38]                 
  000140785bf2: lea      r9, [rbp + 0x158]                           
  000140785bf9: mov      qword ptr [rbp + 0x158], rdx                
  000140785c00: add      r8d, 0x100                                  
  000140785c07: lea      rdx, [rbp + 0x158]                          
  000140785c0e: mov      rcx, r14                                    
  000140785c11: call     0x140792170                                   ; FUN_140792170 (304B)
  000140785c16: mov      rdx, qword ptr [rbp + 0x158]                
  000140785c1d: mov      qword ptr [rbp + 0x11c], rdx                
  000140785c24: mov      eax, r13d                                   
  000140785c27: mov      qword ptr [rbp + 0x60], rdx                 
  000140785c2b: shr      eax, 0xc                                    
  000140785c2e: mov      ecx, r13d                                   
  000140785c31: and      eax, 0xfff                                  
  000140785c36: mov      qword ptr [rbp + 0x68], rdx                 
  000140785c3a: and      ecx, 0xfff                                  
  000140785c40: sub      eax, esi                                    
  000140785c42: sub      ecx, edi                                    
  000140785c44: imul     eax, eax                                    
  000140785c47: imul     ecx, ecx                                    
  000140785c4a: add      eax, ecx                                    
  000140785c4c: cmp      eax, dword ptr [rsp + 0x40]                 
  000140785c50: jb       0x140789151                                 
  000140785c56: lea      rcx, [rbx + rbx*2]                          
  000140785c5a: mov      dword ptr [rbp + 0x4c], 0                   
  000140785c61: lea      r8, [rip + 0x3bf4f48]                         ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140785c68: mov      dword ptr [rbp - 0x20], r12d                
  000140785c6c: not      dword ptr [r8 + rcx*4 + 4]                  
  000140785c71: mov      r11d, r12d                                  
  000140785c74: mov      dword ptr [rsp + 0x30], r12d                
  000140785c79: mov      dword ptr [rbp + 0x28], 0x100000            
  000140785c80: mov      esi, r11d                                   
  000140785c83: mov      ecx, r11d                                   
  000140785c86: mov      qword ptr [rsp + 0x60], rcx                 
  000140785c8b: add      rcx, 0x2001                                 
  000140785c92: shl      rcx, 4                                      
  000140785c96: add      rcx, r15                                    
  000140785c99: mov      dword ptr [rbp + 0x82d8], esi               
  000140785c9f: lea      rdx, [rsi + rsi*2]                          
  000140785ca3: mov      eax, dword ptr [r8 + rdx*4 + 4]             
  000140785ca8: mov      dword ptr [rbp - 0x64], eax                 
  000140785cab: not      eax                                         
  000140785cad: mov      dword ptr [r8 + rdx*4 + 4], eax             
  000140785cb2: mov      eax, dword ptr [rcx]                        
  000140785cb4: mov      dword ptr [rbp + 0x18], eax                 
  000140785cb7: mov      eax, dword ptr [rcx + 4]                    
  000140785cba: mov      dword ptr [rbp + 0x1c], eax                 
  000140785cbd: movsd    xmm0, qword ptr [rcx]                       
  000140785cc1: movsd    qword ptr [rbp + 0x18], xmm0                
  000140785cc6: mov      r9d, dword ptr [rbp + 0x18]                 
  000140785cca: mov      qword ptr [rbp - 0x80], rdx                 
  000140785cce: mov      edx, dword ptr [rcx + 8]                    
  000140785cd1: mov      dword ptr [rbp + 0x20], edx                 
  000140785cd4: mov      r10d, edx                                   
  000140785cd7: movzx    edi, byte ptr [rcx + 0xc]                   
  000140785cdb: mov      byte ptr [rbp + 0x24], dil                  
  000140785cdf: movzx    eax, byte ptr [rcx + 0xd]                   
  000140785ce3: mov      byte ptr [rbp + 0x25], al                   
  000140785ce6: movzx    eax, byte ptr [rcx + 0xe]                   
  000140785cea: mov      byte ptr [rbp + 0x26], al                   
  000140785ced: mov      eax, r9d                                    
  000140785cf0: and      eax, 0x7fff                                 
  000140785cf5: mov      byte ptr [rbp + 0x27], 0                    
  000140785cf9: mov      qword ptr [rbp - 0x30], rdx                 
  000140785cfd: mov      byte ptr [rbp + 0x82d0], dil                
  000140785d04: mov      qword ptr [rsp + 0x70], r9                  
  000140785d09: mov      r12d, dword ptr [r15 + rax*4 + 0x10]        
  000140785d0e: mov      rax, qword ptr [rbp + 0x18]                 
  000140785d12: shr      rax, 0x20                                   
  000140785d16: mov      rbx, rax                                    
  000140785d19: mov      dword ptr [rbp - 0x60], r12d                
  000140785d1d: and      eax, 0x7fff                                 
  000140785d22: mov      r14d, dword ptr [r15 + rax*4 + 0x10]        
  000140785d27: mov      eax, edx                                    
  000140785d29: and      eax, 0x7fff                                 
  000140785d2e: mov      dword ptr [rsp + 0x78], r14d                
  000140785d33: xor      edx, edx                                    
  000140785d35: mov      r15d, dword ptr [r15 + rax*4 + 0x10]        
  000140785d3a: mov      dword ptr [rsp + 0x48], r15d                
  000140785d3f: mov      eax, r11d                                   
  000140785d42: cmp      r11d, dword ptr [rbp - 0x20]                
  000140785d46: je       0x140785f7c                                 
  000140785d4c: mov      r11d, dword ptr [rbp + 0x10]                
  000140785d50: mov      eax, r14d                                   
  000140785d53: and      eax, 0xfff                                  
  000140785d58: mov      esi, r12d                                   
  000140785d5b: mov      r9d, eax                                    
  000140785d5e: mov      dword ptr [rbp + 0x38], eax                 
  000140785d61: sub      r9d, r11d                                   
  000140785d64: shr      esi, 0xc                                    
  000140785d67: and      esi, 0xfff                                  
  000140785d6d: mov      eax, r14d                                   
  000140785d70: shr      eax, 0xc                                    
  000140785d73: mov      edx, esi                                    
  000140785d75: sub      edx, dword ptr [rbp - 0x38]                 
  000140785d78: and      eax, 0xfff                                  
  000140785d7d: mov      r10d, eax                                   
  000140785d80: mov      dword ptr [rbp + 0x80], eax                 
  000140785d86: sub      r10d, dword ptr [rbp - 0x38]                
  000140785d8a: mov      eax, r12d                                   
  000140785d8d: and      eax, 0xfff                                  
  000140785d92: mov      dword ptr [rbp - 4], r10d                   
  000140785d96: mov      ecx, eax                                    
  000140785d98: mov      dword ptr [rbp - 0x68], eax                 
  000140785d9b: sub      ecx, r11d                                   
  000140785d9e: mov      r8d, r15d                                   
  000140785da1: and      r8d, 0xfff                                  
  000140785da8: mov      edi, ecx                                    
  000140785daa: sub      r8d, r11d                                   
  000140785dad: imul     edi, r10d                                   
  000140785db1: mov      eax, r9d                                    
  000140785db4: mov      r11d, r15d                                  
  000140785db7: imul     eax, edx                                    
  000140785dba: shr      r11d, 0xc                                   
  000140785dbe: and      r11d, 0xfff                                 
  000140785dc5: sub      r11d, dword ptr [rbp - 0x38]                
  000140785dc9: mov      dword ptr [rbp + 0x78], r11d                
  000140785dcd: sub      edi, eax                                    
  000140785dcf: mov      eax, r8d                                    
  000140785dd2: imul     eax, r10d                                   
  000140785dd6: mov      r10d, r11d                                  
  000140785dd9: imul     r10d, r9d                                   
  000140785ddd: sub      r10d, eax                                   
  000140785de0: mov      eax, r11d                                   
  000140785de3: imul     eax, ecx                                    
  000140785de6: mov      r11d, edx                                   
  000140785de9: imul     r11d, r8d                                   
  000140785ded: sub      r11d, eax                                   
  000140785df0: test     edi, edi                                    
  000140785df2: jle      0x140785e06                                 
  000140785df4: test     r11d, r11d                                  
  000140785df7: jle      0x140785e06                                 
  000140785df9: imul     edx, edx                                    
  000140785dfc: imul     ecx, ecx                                    
  000140785dff: add      edx, ecx                                    
  000140785e01: jmp      0x140785f5c                                   ; FUN_140785660 (15299B)
  000140785e06: test     r10d, r10d                                  
  000140785e09: jle      0x140785e21                                 
  000140785e0b: test     edi, edi                                    
  000140785e0d: jle      0x140785e21                                 
  000140785e0f: mov      edx, dword ptr [rbp - 4]                    
  000140785e12: imul     edx, edx                                    
  000140785e15: imul     r9d, r9d                                    
  000140785e19: add      edx, r9d                                    
  000140785e1c: jmp      0x140785f5c                                   ; FUN_140785660 (15299B)
  000140785e21: test     r11d, r11d                                  
  000140785e24: jle      0x140785e3d                                 
  000140785e26: test     r10d, r10d                                  
  000140785e29: jle      0x140785e3d                                 
  000140785e2b: mov      edx, dword ptr [rbp + 0x78]                 
  000140785e2e: imul     edx, edx                                    
  000140785e31: imul     r8d, r8d                                    
  000140785e35: add      edx, r8d                                    
  000140785e38: jmp      0x140785f5c                                   ; FUN_140785660 (15299B)
  000140785e3d: test     edi, edi                                    
  000140785e3f: jle      0x140785f11                                 
  000140785e45: mov      edi, dword ptr [rbp + 0x38]                 
  000140785e48: mov      r11d, dword ptr [rbp + 0x80]                
  000140785e4f: mov      r8d, edi                                    
  000140785e52: mov      r10d, dword ptr [rbp - 0x68]                
  000140785e56: mov      r9d, r11d                                   
  000140785e59: sub      r8d, r10d                                   
  000140785e5c: sub      r9d, esi                                    
  000140785e5f: mov      edx, r9d                                    
  000140785e62: mov      eax, r8d                                    
  000140785e65: imul     edx, r9d                                    
  000140785e69: imul     eax, r8d                                    
  000140785e6d: add      edx, eax                                    
  000140785e6f: jne      0x140785e76                                 
  000140785e71: mov      edx, r12d                                   
  000140785e74: jmp      0x140785ef1                                   ; FUN_140785660 (15299B)
  000140785e76: mov      ecx, dword ptr [rbp - 0x38]                 
  000140785e79: mov      eax, dword ptr [rbp + 0x10]                 
  000140785e7c: sub      ecx, esi                                    
  000140785e7e: sub      eax, r10d                                   
  000140785e81: imul     ecx, r9d                                    
  000140785e85: imul     eax, r8d                                    
  000140785e89: add      ecx, eax                                    
  000140785e8b: test     ecx, ecx                                    
  000140785e8d: jg       0x140785e94                                 
  000140785e8f: mov      edx, r12d                                   
  000140785e92: jmp      0x140785ef1                                   ; FUN_140785660 (15299B)
  000140785e94: cmp      ecx, edx                                    
  000140785e96: jl       0x140785e9d                                 
  000140785e98: mov      edx, r14d                                   
  000140785e9b: jmp      0x140785ef1                                   ; FUN_140785660 (15299B)
  000140785e9d: movsxd   r9, edx                                     
  000140785ea0: mov      rax, rdi                                    
  000140785ea3: sub      rax, r10                                    
  000140785ea6: movsxd   r8, ecx                                     
  000140785ea9: imul     rax, r8                                     
  000140785ead: mov      ecx, esi                                    
  000140785eaf: cqo                                                  
  000140785eb1: idiv     r9                                          
  000140785eb4: lea      r10d, [r12 + rax]                           
  000140785eb8: mov      rax, r11                                    
  000140785ebb: sub      rax, rcx                                    
  000140785ebe: xor      r10d, r12d                                  
  000140785ec1: imul     rax, r8                                     
  000140785ec5: and      r10d, 0xfff                                 
  000140785ecc: cqo                                                  
  000140785ece: xor      r10d, r12d                                  
  000140785ed1: idiv     r9                                          
  000140785ed4: mov      edx, r10d                                   
  000140785ed7: shr      edx, 0xc                                    
  000140785eda: and      edx, 0xfff                                  
  000140785ee0: add      edx, eax                                    
  000140785ee2: shl      edx, 0xc                                    
  000140785ee5: xor      edx, r10d                                   
  000140785ee8: and      edx, 0xfff000                               
  000140785eee: xor      edx, r10d                                   
  000140785ef1: mov      eax, edx                                    
  000140785ef3: shr      edx, 0xc                                    
  000140785ef6: and      edx, 0xfff                                  
  000140785efc: and      eax, 0xfff                                  
  000140785f01: sub      edx, dword ptr [rbp - 0x38]                 
  000140785f04: sub      eax, dword ptr [rbp + 0x10]                 
  000140785f07: imul     edx, edx                                    
  000140785f0a: imul     eax, eax                                    
  000140785f0d: add      edx, eax                                    
  000140785f0f: jmp      0x140785f5c                                   ; FUN_140785660 (15299B)
  000140785f11: test     r10d, r10d                                  
  000140785f14: jle      0x140785f4a                                 
  000140785f16: lea      rdx, [rsp + 0x48]                           
  000140785f1b: lea      rcx, [rsp + 0x78]                           
  000140785f20: lea      r8, [rbp - 0x78]                            
  000140785f24: call     0x1407918d0                                   ; FUN_1407918d0 (273B)
  000140785f29: mov      ecx, eax                                    
  000140785f2b: shr      eax, 0xc                                    
  000140785f2e: and      eax, 0xfff                                  
  000140785f33: and      ecx, 0xfff                                  
  000140785f39: sub      eax, dword ptr [rbp - 0x38]                 
  000140785f3c: sub      ecx, dword ptr [rbp + 0x10]                 
  000140785f3f: imul     eax, eax                                    
  000140785f42: imul     ecx, ecx                                    
  000140785f45: lea      edx, [rcx + rax]                            
  000140785f48: jmp      0x140785f5c                                   ; FUN_140785660 (15299B)
  000140785f4a: test     r11d, r11d                                  
  000140785f4d: jle      0x140785f5a                                 
  000140785f4f: lea      rdx, [rbp - 0x60]                           
  000140785f53: lea      rcx, [rsp + 0x48]                           
  000140785f58: jmp      0x140785f20                                   ; FUN_140785660 (15299B)
  000140785f5a: xor      edx, edx                                    
  000140785f5c: mov      r9, qword ptr [rsp + 0x70]                  
  000140785f61: mov      r10, qword ptr [rbp - 0x30]                 
  000140785f65: mov      esi, dword ptr [rbp + 0x82d8]               
  000140785f6b: movzx    edi, byte ptr [rbp + 0x82d0]                
  000140785f72: mov      rax, qword ptr [rsp + 0x60]                 
  000140785f77: mov      r11d, dword ptr [rsp + 0x30]                
  000140785f7c: inc      dword ptr [rbp - 0x74]                      
  000140785f7f: mov      ecx, eax                                    
  000140785f81: mov      eax, dword ptr [rbp + 0x4c]                 
  000140785f84: cmp      edx, eax                                    
  000140785f86: jae      0x140785fbb                                 
  000140785f88: test     edx, edx                                    
  000140785f8a: je       0x140785fa7                                 
  000140785f8c: cmp      dword ptr [rbp - 8], 1                      
  000140785f90: jne      0x140785fa7                                 
  000140785f92: mov      r8, qword ptr [rbp + 0x82e8]                
  000140785f99: movzx    eax, dil                                    
  000140785f9d: mov      ecx, esi                                    
  000140785f9f: cmp      byte ptr [rax + r8 + 0x2a], 3               
  000140785fa5: je       0x140785fbf                                 
  000140785fa7: mov      dword ptr [rbp + 0x4c], edx                 
  000140785faa: mov      ecx, esi                                    
  000140785fac: mov      edx, esi                                    
  000140785fae: mov      dword ptr [rsp + 0x4c], edx                 
  000140785fb2: mov      dword ptr [rbp - 0x74], 0                   
  000140785fb9: jmp      0x140785fc1                                   ; FUN_140785660 (15299B)
  000140785fbb: mov      edx, esi                                    
  000140785fbd: jmp      0x140785fc4                                   ; FUN_140785660 (15299B)
  000140785fbf: mov      edx, esi                                    
  000140785fc1: mov      eax, dword ptr [rbp + 0x4c]                 
  000140785fc4: mov      dword ptr [rbp - 0x30], r13d                
  000140785fc8: cmp      eax, dword ptr [rbp + 0x178]                
  000140785fce: jbe      0x14078749d                                 
  000140785fd4: mov      rax, qword ptr [rbp - 0x80]                 
  000140785fd8: lea      rsi, [rip + 0x3bf4bd1]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140785fdf: mov      ecx, dword ptr [rbp + 0x18]                 
  000140785fe2: mov      r11, qword ptr [rbp - 0x70]                 
  000140785fe6: mov      byte ptr [rsp + 0x68], 0                    
  000140785feb: mov      r8d, dword ptr [rsi + rax*4]                
  000140785fef: mov      eax, ecx                                    
  000140785ff1: shr      eax, 0x10                                   
  000140785ff4: cmp      eax, r8d                                    
  000140785ff7: je       0x140786083                                 
  000140785ffd: bt       ecx, 0xf                                    
  000140786001: jae      0x14078603f                                 
  000140786003: shr      r9, 0x10                                    
  000140786007: add      r9, r9                                      
  00014078600a: movzx    eax, byte ptr [r11 + r9*8 + 0x2001c]        
  000140786013: mov      r9, qword ptr [rbp + 0x82e8]                
  00014078601a: movzx    edx, byte ptr [rax + r9 + 0x2a]             
  000140786020: movzx    eax, dil                                    
  000140786024: movzx    ecx, byte ptr [rax + r9 + 0x2a]             
  00014078602a: lea      rax, [r9 + rdx]                             
  00014078602e: inc      rcx                                         
  000140786031: lea      rcx, [rcx + rcx*2]                          
  000140786035: cmp      byte ptr [rax + rcx*2], 0                   
  000140786039: je       0x1407861ac                                 
  00014078603f: mov      r9d, dword ptr [rsp + 0x40]                 
  000140786044: mov      eax, r15d                                   
  000140786047: and      eax, 0xfff                                  
  00014078604c: mov      edx, r14d                                   
  00014078604f: and      edx, 0xfff                                  
  000140786055: mov      ecx, r14d                                   
  000140786058: sub      edx, eax                                    
  00014078605a: shr      ecx, 0xc                                    
  00014078605d: and      ecx, 0xfff                                  
  000140786063: imul     edx, edx                                    
  000140786066: mov      eax, r15d                                   
  000140786069: shr      eax, 0xc                                    
  00014078606c: and      eax, 0xfff                                  
  000140786071: sub      ecx, eax                                    
  000140786073: imul     ecx, ecx                                    
  000140786076: add      ecx, edx                                    
  000140786078: cmp      r9d, ecx                                    
  00014078607b: ja       0x1407861b1                                 
  000140786081: jmp      0x140786088                                   ; FUN_140785660 (15299B)
  000140786083: mov      r9d, dword ptr [rsp + 0x40]                 
  000140786088: mov      eax, ebx                                    
  00014078608a: shr      eax, 0x10                                   
  00014078608d: cmp      eax, r8d                                    
  000140786090: je       0x14078611a                                 
  000140786096: bt       ebx, 0xf                                    
  00014078609a: jae      0x1407860dd                                 
  00014078609c: mov      r9, qword ptr [rbp + 0x82e8]                
  0001407860a3: shr      rbx, 0x10                                   
  0001407860a7: add      rbx, rbx                                    
  0001407860aa: movzx    eax, byte ptr [r11 + rbx*8 + 0x2001c]       
  0001407860b3: movzx    edx, byte ptr [rax + r9 + 0x2a]             
  0001407860b9: movzx    eax, dil                                    
  0001407860bd: movzx    ecx, byte ptr [rax + r9 + 0x2a]             
  0001407860c3: lea      rax, [r9 + rdx]                             
  0001407860c7: mov      r9d, dword ptr [rsp + 0x40]                 
  0001407860cc: inc      rcx                                         
  0001407860cf: lea      rcx, [rcx + rcx*2]                          
  0001407860d3: cmp      byte ptr [rax + rcx*2], 0                   
  0001407860d7: je       0x1407861b1                                 
  0001407860dd: mov      edx, r15d                                   
  0001407860e0: mov      eax, r12d                                   
  0001407860e3: and      eax, 0xfff                                  
  0001407860e8: and      edx, 0xfff                                  
  0001407860ee: sub      edx, eax                                    
  0001407860f0: mov      ecx, r15d                                   
  0001407860f3: shr      ecx, 0xc                                    
  0001407860f6: mov      eax, r12d                                   
  0001407860f9: and      ecx, 0xfff                                  
  0001407860ff: shr      eax, 0xc                                    
  000140786102: and      eax, 0xfff                                  
  000140786107: imul     edx, edx                                    
  00014078610a: sub      ecx, eax                                    
  00014078610c: imul     ecx, ecx                                    
  00014078610f: add      ecx, edx                                    
  000140786111: cmp      r9d, ecx                                    
  000140786114: ja       0x1407861b1                                 
  00014078611a: mov      edx, dword ptr [rbp + 0x20]                 
  00014078611d: mov      eax, edx                                    
  00014078611f: shr      eax, 0x10                                   
  000140786122: cmp      eax, r8d                                    
  000140786125: je       0x14078619e                                 
  000140786127: bt       edx, 0xf                                    
  00014078612b: jae      0x140786165                                 
  00014078612d: mov      r8, qword ptr [rbp + 0x82e8]                
  000140786134: shr      r10, 0x10                                   
  000140786138: add      r10, r10                                    
  00014078613b: movzx    eax, byte ptr [r11 + r10*8 + 0x2001c]       
  000140786144: movzx    edx, byte ptr [rax + r8 + 0x2a]             
  00014078614a: movzx    eax, dil                                    
  00014078614e: movzx    ecx, byte ptr [rax + r8 + 0x2a]             
  000140786154: lea      rax, [r8 + rdx]                             
  000140786158: inc      rcx                                         
  00014078615b: lea      rcx, [rcx + rcx*2]                          
  00014078615f: cmp      byte ptr [rax + rcx*2], 0                   
  000140786163: je       0x1407861b1                                 
  000140786165: mov      eax, r14d                                   
  000140786168: mov      edx, r12d                                   
  00014078616b: and      eax, 0xfff                                  
  000140786170: and      edx, 0xfff                                  
  000140786176: sub      edx, eax                                    
  000140786178: mov      ecx, r12d                                   
  00014078617b: shr      ecx, 0xc                                    
  00014078617e: mov      eax, r14d                                   
  000140786181: and      ecx, 0xfff                                  
  000140786187: shr      eax, 0xc                                    
  00014078618a: and      eax, 0xfff                                  
  00014078618f: imul     edx, edx                                    
  000140786192: sub      ecx, eax                                    
  000140786194: imul     ecx, ecx                                    
  000140786197: add      ecx, edx                                    
  000140786199: cmp      r9d, ecx                                    
  00014078619c: ja       0x1407861b1                                 
  00014078619e: mov      byte ptr [rsp + 0x68], 1                    
  0001407861a3: mov      dword ptr [rbp + 0x28], 0                   
  0001407861aa: jmp      0x1407861c5                                   ; FUN_140785660 (15299B)
  0001407861ac: mov      r9d, dword ptr [rsp + 0x40]                 
  0001407861b1: mov      dword ptr [rbp + 0x28], 0                   
  0001407861b8: jmp      0x1407861c5                                   ; FUN_140785660 (15299B)
  0001407861ba: nop      word ptr [rax + rax]                        
  0001407861c0: mov      r9d, dword ptr [rsp + 0x40]                 
  0001407861c5: mov      r10d, dword ptr [rbp + 0x18]                
  0001407861c9: shr      r10d, 0x10                                  
  0001407861cd: mov      dword ptr [rbp + 0x38], r10d                
  0001407861d1: test     r10d, r10d                                  
  0001407861d4: je       0x1407873d7                                 
  0001407861da: mov      rbx, qword ptr [rsp + 0x60]                 
  0001407861df: lea      rax, [rbx + rbx*2]                          
  0001407861e3: mov      ecx, dword ptr [rsi + rax*4]                
  0001407861e6: mov      dword ptr [rbp + 0x82d8], ecx               
  0001407861ec: cmp      r10d, ecx                                   
  0001407861ef: je       0x1407873d7                                 
  0001407861f5: cmp      dword ptr [rbp - 8], 1                      
  0001407861f9: mov      r11, qword ptr [rbp + 0x82e8]               
  000140786200: jne      0x140786e17                                 
  000140786206: movzx    eax, dil                                    
  00014078620a: cmp      byte ptr [rax + r11 + 0x2a], 3              
  000140786210: jne      0x140786e17                                 
  000140786216: mov      rsi, qword ptr [rbp - 0x70]                 
  00014078621a: mov      eax, r10d                                   
  00014078621d: add      rax, rax                                    
  000140786220: movzx    edx, byte ptr [rsi + rax*8 + 0x2001c]       
  000140786228: cmp      dl, 3                                       
  00014078622b: je       0x140786d12                                 
  000140786231: cmp      dl, 1                                       
  000140786234: jne      0x1407873d0                                 
  00014078623a: mov      r8d, dword ptr [rsp + 0x30]                 
  00014078623f: test     ecx, ecx                                    
  000140786241: je       0x1407873d0                                 
  000140786247: cmp      ecx, r8d                                    
  00014078624a: je       0x1407873d0                                 
  000140786250: mov      eax, ecx                                    
  000140786252: add      rax, rax                                    
  000140786255: mov      edx, ecx                                    
  000140786257: cmp      byte ptr [rsi + rax*8 + 0x2001c], 1         
  00014078625f: je       0x140786281                                 
  000140786261: mov      r8d, ecx                                    
  000140786264: lea      rax, [rdx + rdx*2]                          
  000140786268: lea      rcx, [rip + 0x3bf4941]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  00014078626f: mov      ecx, dword ptr [rcx + rax*4]                
  000140786272: mov      dword ptr [rbp + 0x82d8], ecx               
  000140786278: test     ecx, ecx                                    
  00014078627a: jne      0x140786247                                 
  00014078627c: jmp      0x1407873d0                                   ; FUN_140785660 (15299B)
  000140786281: test     ecx, ecx                                    
  000140786283: je       0x1407862df                                 
  000140786285: add      rdx, 0x2001                                 
  00014078628c: shl      rdx, 4                                      
  000140786290: add      rdx, rsi                                    
  000140786293: movzx    eax, word ptr [rdx + 2]                     
  000140786297: cmp      eax, r8d                                    
  00014078629a: jne      0x1407862b0                                 
  00014078629c: mov      eax, dword ptr [rdx + 4]                    
  00014078629f: mov      ecx, dword ptr [rdx + 8]                    
  0001407862a2: mov      dword ptr [rbp + 0xa0], eax                 
  0001407862a8: mov      dword ptr [rbp + 0xa4], ecx                 
  0001407862ae: jmp      0x1407862eb                                   ; FUN_140785660 (15299B)
  0001407862b0: movzx    eax, word ptr [rdx + 6]                     
  0001407862b4: cmp      eax, r8d                                    
  0001407862b7: jne      0x1407862cc                                 
  0001407862b9: mov      eax, dword ptr [rdx + 8]                    
  0001407862bc: mov      ecx, dword ptr [rdx]                        
  0001407862be: mov      dword ptr [rbp + 0xa0], eax                 
  0001407862c4: mov      dword ptr [rbp + 0xa4], ecx                 
  0001407862ca: jmp      0x1407862eb                                   ; FUN_140785660 (15299B)
  0001407862cc: mov      eax, dword ptr [rdx]                        
  0001407862ce: mov      ecx, dword ptr [rdx + 4]                    
  0001407862d1: mov      dword ptr [rbp + 0xa0], eax                 
  0001407862d7: mov      dword ptr [rbp + 0xa4], ecx                 
  0001407862dd: jmp      0x1407862eb                                   ; FUN_140785660 (15299B)
  0001407862df: mov      eax, dword ptr [rbp + 0xa0]                 
  0001407862e5: mov      ecx, dword ptr [rbp + 0xa4]                 
  0001407862eb: and      eax, 0x7fff                                 
  0001407862f0: mov      r8d, r14d                                   
  0001407862f3: shr      r8d, 0xc                                    
  0001407862f7: mov      edx, r14d                                   
  0001407862fa: and      r8d, 0xfff                                  
  000140786301: and      edx, 0xfff                                  
  000140786307: mov      ebx, dword ptr [rsi + rax*4 + 0x10]         
  00014078630b: mov      eax, ecx                                    
  00014078630d: and      eax, 0x7fff                                 
  000140786312: mov      dword ptr [rbp + 0x80], ebx                 
  000140786318: mov      ecx, ebx                                    
  00014078631a: shr      ecx, 0xc                                    
  00014078631d: and      ecx, 0xfff                                  
  000140786323: mov      edi, dword ptr [rsi + rax*4 + 0x10]         
  000140786327: mov      eax, r15d                                   
  00014078632a: shr      eax, 0xc                                    
  00014078632d: and      eax, 0xfff                                  
  000140786332: mov      dword ptr [rbp - 0x60], edi                 
  000140786335: sub      r8d, eax                                    
  000140786338: mov      eax, edi                                    
  00014078633a: shr      eax, 0xc                                    
  00014078633d: and      eax, 0xfff                                  
  000140786342: sub      ecx, eax                                    
  000140786344: mov      eax, r15d                                   
  000140786347: imul     r8d, ecx                                    
  00014078634b: and      eax, 0xfff                                  
  000140786350: sub      edx, eax                                    
  000140786352: mov      ecx, ebx                                    
  000140786354: and      ecx, 0xfff                                  
  00014078635a: mov      eax, edi                                    
  00014078635c: and      eax, 0xfff                                  
  000140786361: sub      ecx, eax                                    
  000140786363: imul     edx, ecx                                    
  000140786366: add      r8d, edx                                    
  000140786369: test     r8d, r8d                                    
  00014078636c: jle      0x1407873c9                                 
  000140786372: mov      edx, r15d                                   
  000140786375: lea      esi, [r9 + r9]                              
  000140786379: mov      ecx, r14d                                   
  00014078637c: call     0x140797e20                                 
  000140786381: lea      r9, [rbp + 0x82d0]                          
  000140786388: mov      dword ptr [rbp + 0x82d0], eax               
  00014078638e: lea      r8, [rbp - 0x60]                            
  000140786392: mov      ecx, esi                                    
  000140786394: lea      rdx, [rbp + 0x80]                           
  00014078639b: call     0x140791b80                                   ; FUN_140791b80 (313B)
  0001407863a0: mov      r8d, dword ptr [rbp + 0x82d8]               
  0001407863a7: lea      r9, [rbp + 0x82d0]                          
  0001407863ae: mov      rdx, qword ptr [rbp - 0x70]                 
  0001407863b2: lea      rcx, [rbp - 0x28]                           
  0001407863b6: mov      dword ptr [rbp + 0x82d0], eax               
  0001407863bc: mov      eax, dword ptr [rsp + 0x38]                 
  0001407863c0: mov      dword ptr [rsp + 0x20], eax                 
  0001407863c4: call     0x1407a0080                                   ; FUN_1407a0080 (342B)
  0001407863c9: mov      edx, edi                                    
  0001407863cb: mov      ecx, ebx                                    
  0001407863cd: call     0x140797e20                                 
  0001407863d2: lea      r9, [rbp + 0x82d0]                          
  0001407863d9: mov      dword ptr [rbp + 0x82d0], eax               
  0001407863df: lea      r8, [rsp + 0x48]                            
  0001407863e4: mov      ecx, esi                                    
  0001407863e6: lea      rdx, [rsp + 0x78]                           
  0001407863eb: call     0x140791b80                                   ; FUN_140791b80 (313B)
  0001407863f0: mov      r8d, dword ptr [rbp + 0x38]                 
  0001407863f4: lea      r9, [rbp + 0x82d0]                          
  0001407863fb: mov      rdx, qword ptr [rbp - 0x70]                 
  0001407863ff: lea      rcx, [rbp - 0x10]                           
  000140786403: mov      dword ptr [rbp + 0x82d0], eax               
  000140786409: mov      eax, dword ptr [rsp + 0x38]                 
  00014078640d: mov      dword ptr [rsp + 0x20], eax                 
  000140786411: call     0x1407a0080                                   ; FUN_1407a0080 (342B)
  000140786416: mov      rdi, qword ptr [rbp + 0x82e8]               
  00014078641d: lea      r9, [rbp - 0x10]                            
  000140786421: lea      rdx, [rbp + 0x82d8]                         
  000140786428: mov      rcx, rdi                                    
  00014078642b: movzx    eax, byte ptr [rdi + 0x51]                  
  00014078642f: mov      byte ptr [rdi + 0x51], 2                    
  000140786433: mov      rbx, qword ptr [rbp - 0x10]                 
  000140786437: mov      r8d, dword ptr [rsp + 0x38]                 
  00014078643c: mov      qword ptr [rbp + 0x82d8], rbx               
  000140786443: mov      byte ptr [rbp + 0x82d0], al                 
  000140786449: call     0x140792170                                   ; FUN_140792170 (304B)
  00014078644e: test     al, al                                      
  000140786450: je       0x14078647e                                 
  000140786452: mov      ecx, dword ptr [rbp - 0x10]                 
  000140786455: mov      eax, dword ptr [rbp - 0xc]                  
  000140786458: xor      ecx, ebx                                    
  00014078645a: xor      eax, dword ptr [rbp + 0x82dc]               
  000140786460: or       ecx, eax                                    
  000140786462: jne      0x14078647e                                 
  000140786464: movzx    ecx, byte ptr [rbp + 0x82d0]                
  00014078646b: mov      byte ptr [rdi + 0x51], cl                   
  00014078646e: movzx    edi, byte ptr [rbp + 0x24]                  
  000140786472: mov      byte ptr [rbp + 0x82d0], dil                
  000140786479: jmp      0x1407873d0                                   ; FUN_140785660 (15299B)
  00014078647e: mov      rax, qword ptr [rip + 0x3b21f0b]              ; 0x1442a8390 DAT_1442a8390 (.bss)
  000140786485: mov      rcx, qword ptr [rbp + 0x90]                 
  00014078648c: mov      r10d, dword ptr [rbp - 0x24]                
  000140786490: mov      qword ptr [rbp + 0xc0], rax                 
  000140786497: and      byte ptr [rax + rcx + 4], 0xfe              
  00014078649c: mov      ecx, r10d                                   
  00014078649f: mov      r8, qword ptr [rdi + 0x58]                  
  0001407864a3: mov      rdi, qword ptr [rbp - 0x28]                 
  0001407864a7: mov      rax, qword ptr [rbp - 0x10]                 
  0001407864ab: mov      edx, edi                                    
  0001407864ad: mov      r9d, dword ptr [rbp - 0xc]                  
  0001407864b1: xor      edx, eax                                    
  0001407864b3: xor      ecx, r9d                                    
  0001407864b6: mov      qword ptr [rsp + 0x70], r8                  
  0001407864bb: or       edx, ecx                                    
  0001407864bd: je       0x140786cf7                                 
  0001407864c3: sar      r9d, 8                                      
  0001407864c7: lea      rdx, [rbp - 0x28]                           
  0001407864cb: and      r9d, 0xfff                                  
  0001407864d2: sar      eax, 8                                      
  0001407864d5: mov      ebx, r10d                                   
  0001407864d8: shl      r9d, 0xc                                    
  0001407864dc: sar      ebx, 8                                      
  0001407864df: mov      ecx, edi                                    
  0001407864e1: sar      ecx, 8                                      
  0001407864e4: and      ebx, 0xfff                                  
  0001407864ea: and      ecx, 0xfff                                  
  0001407864f0: shl      ebx, 0xc                                    
  0001407864f3: or       ebx, ecx                                    
  0001407864f5: and      eax, 0xfff                                  
  0001407864fa: or       r9d, eax                                    
  0001407864fd: mov      dword ptr [rbp - 4], ebx                    
  000140786500: mov      rcx, r8                                     
  000140786503: mov      dword ptr [rbp + 0x78], r9d                 
  000140786507: xor      esi, esi                                    
  000140786509: call     0x1407971d0                                   ; FUN_1407971d0 (226B)
  00014078650e: mov      edx, eax                                    
  000140786510: lea      rcx, [rsp + 0x50]                           
  000140786515: add      rdx, 0x2001                                 
  00014078651c: mov      dword ptr [rbp + 4], eax                    
  00014078651f: shl      rdx, 4                                      
  000140786523: add      rdx, qword ptr [rsp + 0x70]                 
  000140786528: call     0x14078d710                                 
  00014078652d: mov      rcx, qword ptr [rsp + 0x50]                 
  000140786532: mov      r11, qword ptr [rsp + 0x70]                 
  000140786537: and      ecx, 0x7fff                                 
  00014078653d: mov      ecx, dword ptr [r11 + rcx*4 + 0x10]         
  000140786542: mov      eax, ecx                                    
  000140786544: shr      ecx, 0xc                                    
  000140786547: and      eax, 0xfff                                  
  00014078654c: and      ecx, 0xfff                                  
  000140786552: mov      dword ptr [rbp + 0x82d8], eax               
  000140786558: mov      dword ptr [rsp + 0x78], ecx                 
  00014078655c: shl      eax, 8                                      
  00014078655f: mov      r9d, eax                                    
  000140786562: mov      dword ptr [rbp + 0x80], eax                 
  000140786568: mov      eax, ecx                                    
  00014078656a: sub      r9d, edi                                    
  00014078656d: shl      eax, 8                                      
  000140786570: mov      edx, eax                                    
  000140786572: mov      dword ptr [rbp - 0x68], eax                 
  000140786575: sub      edx, dword ptr [rbp - 0x24]                 
  000140786578: mov      rax, qword ptr [rbp - 0x10]                 
  00014078657c: mov      ecx, eax                                    
  00014078657e: movsxd   r8, r9d                                     
  000140786581: sub      ecx, edi                                    
  000140786583: movsxd   r10, ecx                                    
  000140786586: mov      ecx, dword ptr [rbp - 0xc]                  
  000140786589: sub      ecx, dword ptr [rbp - 0x24]                 
  00014078658c: movsxd   rcx, ecx                                    
  00014078658f: imul     r8, rcx                                     
  000140786593: mov      qword ptr [rbp + 0xa8], rcx                 
  00014078659a: movsxd   rcx, edx                                    
  00014078659d: imul     rcx, r10                                    
  0001407865a1: mov      qword ptr [rbp + 0x40], r10                 
  0001407865a5: sub      r8, rcx                                     
  0001407865a8: mov      rcx, r8                                     
  0001407865ab: shr      rcx, 0x20                                   
  0001407865af: test     ecx, ecx                                    
  0001407865b1: js       0x140786775                                 
  0001407865b7: test     r8, r8                                      
  0001407865ba: jne      0x1407865cf                                 
  0001407865bc: test     edx, edx                                    
  0001407865be: jg       0x140786775                                 
  0001407865c4: jne      0x1407865cf                                 
  0001407865c6: test     r9d, r9d                                    
  0001407865c9: js       0x140786775                                 
  0001407865cf: mov      rcx, qword ptr [rsp + 0x58]                 
  0001407865d4: and      ecx, 0x7fff                                 
  0001407865da: mov      r9d, dword ptr [r11 + rcx*4 + 0x10]         
  0001407865df: mov      r10d, r9d                                   
  0001407865e2: shr      r9d, 0xc                                    
  0001407865e6: and      r10d, 0xfff                                 
  0001407865ed: and      r9d, 0xfff                                  
  0001407865f4: mov      ecx, r10d                                   
  0001407865f7: shl      ecx, 8                                      
  0001407865fa: mov      edx, r9d                                    
  0001407865fd: shl      edx, 8                                      
  000140786600: mov      dword ptr [rbp + 0x80], ecx                 
  000140786606: mov      r8d, edx                                    
  000140786609: sub      r8d, dword ptr [rbp - 0x24]                 
  00014078660d: sub      ecx, edi                                    
  00014078660f: mov      dword ptr [rbp - 0x60], ecx                 
  000140786612: mov      dword ptr [rbp - 0x68], edx                 
  000140786615: movsxd   rdx, ecx                                    
  000140786618: imul     rdx, qword ptr [rbp + 0xa8]                 
  000140786620: movsxd   rcx, r8d                                    
  000140786623: imul     rcx, qword ptr [rbp + 0x40]                 
  000140786628: sub      rdx, rcx                                    
  00014078662b: mov      rcx, rdx                                    
  00014078662e: shr      rcx, 0x20                                   
  000140786632: test     ecx, ecx                                    
  000140786634: js       0x1407866f7                                 
  00014078663a: test     rdx, rdx                                    
  00014078663d: jne      0x140786653                                 
  00014078663f: test     r8d, r8d                                    
  000140786642: jg       0x1407866f7                                 
  000140786648: jne      0x140786653                                 
  00014078664a: cmp      dword ptr [rbp - 0x60], esi                 
  00014078664d: jl       0x1407866f7                                 
  000140786653: mov      ecx, dword ptr [rsp + 0x54]                 
  000140786657: and      ecx, 0x7fff                                 
  00014078665d: mov      edx, dword ptr [r11 + rcx*4 + 0x10]         
  000140786662: mov      ecx, edx                                    
  000140786664: and      ecx, 0xfff                                  
  00014078666a: shr      edx, 0xc                                    
  00014078666d: mov      qword ptr [rbp + 0xb0], rcx                 
  000140786674: and      edx, 0xfff                                  
  00014078667a: mov      r8d, edx                                    
  00014078667d: mov      ecx, r9d                                    
  000140786680: sub      ecx, edx                                    
  000140786682: mov      edx, dword ptr [rbp + 0xb0]                 
  000140786688: mov      dword ptr [rbp + 0x82d8], ecx               
  00014078668e: mov      ecx, eax                                    
  000140786690: shl      edx, 8                                      
  000140786693: sub      ecx, edx                                    
  000140786695: movsxd   rdx, ecx                                    
  000140786698: mov      ecx, r9d                                    
  00014078669b: mov      r9, qword ptr [rbp + 0xb0]                  
  0001407866a2: sub      rcx, r8                                     
  0001407866a5: imul     rdx, rcx                                    
  0001407866a9: mov      ecx, dword ptr [rbp - 0xc]                  
  0001407866ac: shl      r8d, 8                                      
  0001407866b0: sub      ecx, r8d                                    
  0001407866b3: movsxd   r8, ecx                                     
  0001407866b6: mov      ecx, r10d                                   
  0001407866b9: sub      rcx, r9                                     
  0001407866bc: imul     r8, rcx                                     
  0001407866c0: sub      r8, rdx                                     
  0001407866c3: mov      rcx, r8                                     
  0001407866c6: shr      rcx, 0x20                                   
  0001407866ca: test     ecx, ecx                                    
  0001407866cc: js       0x140786cf7                                 
  0001407866d2: test     r8, r8                                      
  0001407866d5: jne      0x140786900                                 
  0001407866db: mov      ecx, dword ptr [rbp + 0x82d8]               
  0001407866e1: test     ecx, ecx                                    
  0001407866e3: jg       0x140786cf7                                 
  0001407866e9: jne      0x140786900                                 
  0001407866ef: cmp      r10d, r9d                                   
  0001407866f2: jmp      0x1407868fa                                   ; FUN_140785660 (15299B)
  0001407866f7: mov      edx, dword ptr [rsp + 0x78]                 
  0001407866fb: mov      ecx, edx                                    
  0001407866fd: mov      r8d, edx                                    
  000140786700: sub      ecx, r9d                                    
  000140786703: mov      dword ptr [rbp - 0x60], ecx                 
  000140786706: mov      ecx, r9d                                    
  000140786709: mov      r9d, dword ptr [rbp + 0x82d8]               
  000140786710: sub      r8, rcx                                     
  000140786713: mov      ecx, eax                                    
  000140786715: sub      ecx, dword ptr [rbp + 0x80]                 
  00014078671b: movsxd   rdx, ecx                                    
  00014078671e: mov      ecx, r10d                                   
  000140786721: sub      r9, rcx                                     
  000140786724: mov      ecx, dword ptr [rbp - 0xc]                  
  000140786727: sub      ecx, dword ptr [rbp - 0x68]                 
  00014078672a: imul     r8, rdx                                     
  00014078672e: movsxd   rdx, ecx                                    
  000140786731: imul     r9, rdx                                     
  000140786735: sub      r9, r8                                      
  000140786738: mov      rcx, r9                                     
  00014078673b: shr      rcx, 0x20                                   
  00014078673f: test     ecx, ecx                                    
  000140786741: js       0x140786cf7                                 
  000140786747: test     r9, r9                                      
  00014078674a: jne      0x140786766                                 
  00014078674c: mov      ecx, dword ptr [rbp - 0x60]                 
  00014078674f: test     ecx, ecx                                    
  000140786751: jg       0x140786cf7                                 
  000140786757: jne      0x140786766                                 
  000140786759: sub      dword ptr [rbp + 0x82d8], r10d              
  000140786760: js       0x140786cf7                                 
  000140786766: mov      r10d, dword ptr [rsp + 0x54]                
  00014078676b: mov      dword ptr [rsp + 0x50], r10d                
  000140786770: jmp      0x140786905                                   ; FUN_140785660 (15299B)
  000140786775: mov      ecx, dword ptr [rsp + 0x54]                 
  000140786779: and      ecx, 0x7fff                                 
  00014078677f: mov      r9d, dword ptr [r11 + rcx*4 + 0x10]         
  000140786784: mov      r10d, r9d                                   
  000140786787: shr      r9d, 0xc                                    
  00014078678b: and      r10d, 0xfff                                 
  000140786792: and      r9d, 0xfff                                  
  000140786799: mov      ecx, r10d                                   
  00014078679c: shl      ecx, 8                                      
  00014078679f: mov      edx, r9d                                    
  0001407867a2: shl      edx, 8                                      
  0001407867a5: mov      dword ptr [rsp + 0x48], ecx                 
  0001407867a9: mov      r8d, edx                                    
  0001407867ac: sub      r8d, dword ptr [rbp - 0x24]                 
  0001407867b0: sub      ecx, edi                                    
  0001407867b2: mov      dword ptr [rbp - 0x60], ecx                 
  0001407867b5: mov      dword ptr [rbp + 0xb0], edx                 
  0001407867bb: movsxd   rdx, ecx                                    
  0001407867be: imul     rdx, qword ptr [rbp + 0xa8]                 
  0001407867c6: movsxd   rcx, r8d                                    
  0001407867c9: imul     rcx, qword ptr [rbp + 0x40]                 
  0001407867ce: sub      rdx, rcx                                    
  0001407867d1: mov      rcx, rdx                                    
  0001407867d4: shr      rcx, 0x20                                   
  0001407867d8: test     ecx, ecx                                    
  0001407867da: js       0x14078686f                                 
  0001407867e0: test     rdx, rdx                                    
  0001407867e3: jne      0x1407867f5                                 
  0001407867e5: test     r8d, r8d                                    
  0001407867e8: jg       0x14078686f                                 
  0001407867ee: jne      0x1407867f5                                 
  0001407867f0: cmp      dword ptr [rbp - 0x60], esi                 
  0001407867f3: jl       0x14078686f                                 
  0001407867f5: mov      edx, dword ptr [rsp + 0x78]                 
  0001407867f9: mov      ecx, r9d                                    
  0001407867fc: sub      ecx, edx                                    
  0001407867fe: mov      r8d, r9d                                    
  000140786801: mov      dword ptr [rbp - 0x60], ecx                 
  000140786804: sub      r8, rdx                                     
  000140786807: mov      ecx, eax                                    
  000140786809: mov      r9d, r10d                                   
  00014078680c: sub      ecx, dword ptr [rbp + 0x80]                 
  000140786812: movsxd   rdx, ecx                                    
  000140786815: mov      ecx, dword ptr [rbp + 0x82d8]               
  00014078681b: sub      r9, rcx                                     
  00014078681e: mov      ecx, dword ptr [rbp - 0xc]                  
  000140786821: sub      ecx, dword ptr [rbp - 0x68]                 
  000140786824: imul     r8, rdx                                     
  000140786828: movsxd   rdx, ecx                                    
  00014078682b: imul     r9, rdx                                     
  00014078682f: sub      r9, r8                                      
  000140786832: mov      rcx, r9                                     
  000140786835: shr      rcx, 0x20                                   
  000140786839: test     ecx, ecx                                    
  00014078683b: js       0x140786cf7                                 
  000140786841: test     r9, r9                                      
  000140786844: jne      0x140786860                                 
  000140786846: mov      ecx, dword ptr [rbp - 0x60]                 
  000140786849: test     ecx, ecx                                    
  00014078684b: jg       0x140786cf7                                 
  000140786851: jne      0x140786860                                 
  000140786853: cmp      r10d, dword ptr [rbp + 0x82d8]              
  00014078685a: js       0x140786cf7                                 
  000140786860: mov      r10d, dword ptr [rsp + 0x58]                
  000140786865: mov      dword ptr [rsp + 0x50], r10d                
  00014078686a: jmp      0x140786905                                   ; FUN_140785660 (15299B)
  00014078686f: mov      rcx, qword ptr [rsp + 0x58]                 
  000140786874: and      ecx, 0x7fff                                 
  00014078687a: mov      edx, dword ptr [r11 + rcx*4 + 0x10]         
  00014078687f: mov      ecx, edx                                    
  000140786881: and      ecx, 0xfff                                  
  000140786887: shr      edx, 0xc                                    
  00014078688a: mov      qword ptr [rbp - 0x60], rcx                 
  00014078688e: and      edx, 0xfff                                  
  000140786894: mov      ecx, edx                                    
  000140786896: mov      r8d, edx                                    
  000140786899: sub      ecx, r9d                                    
  00014078689c: mov      dword ptr [rbp + 0x82d8], ecx               
  0001407868a2: mov      ecx, r9d                                    
  0001407868a5: mov      r9, qword ptr [rbp - 0x60]                  
  0001407868a9: sub      r8, rcx                                     
  0001407868ac: mov      ecx, eax                                    
  0001407868ae: sub      ecx, dword ptr [rsp + 0x48]                 
  0001407868b2: movsxd   rdx, ecx                                    
  0001407868b5: mov      ecx, r10d                                   
  0001407868b8: sub      r9, rcx                                     
  0001407868bb: mov      ecx, dword ptr [rbp - 0xc]                  
  0001407868be: sub      ecx, dword ptr [rbp + 0xb0]                 
  0001407868c4: imul     r8, rdx                                     
  0001407868c8: movsxd   rdx, ecx                                    
  0001407868cb: imul     r9, rdx                                     
  0001407868cf: sub      r9, r8                                      
  0001407868d2: mov      rcx, r9                                     
  0001407868d5: shr      rcx, 0x20                                   
  0001407868d9: test     ecx, ecx                                    
  0001407868db: js       0x140786cf7                                 
  0001407868e1: test     r9, r9                                      
  0001407868e4: jne      0x140786900                                 
  0001407868e6: mov      ecx, dword ptr [rbp + 0x82d8]               
  0001407868ec: test     ecx, ecx                                    
  0001407868ee: jg       0x140786cf7                                 
  0001407868f4: jne      0x140786900                                 
  0001407868f6: sub      dword ptr [rbp - 0x60], r10d                
  0001407868fa: js       0x140786cf7                                 
  000140786900: mov      r10d, dword ptr [rsp + 0x50]                
  000140786905: mov      r8d, dword ptr [rbp + 4]                    
  000140786909: nop      dword ptr [rax]                             
  000140786910: movzx    r9d, byte ptr [rsp + 0x5c]                  
  000140786916: shr      r10d, 0x10                                  
  00014078691a: mov      dword ptr [rbp + 4], r10d                   
  00014078691e: mov      dword ptr [rbp + 0xb0], r10d                
  000140786925: test     r10d, r10d                                  
  000140786928: je       0x140786cd5                                 
  00014078692e: mov      edx, r10d                                   
  000140786931: add      rdx, 0x2001                                 
  000140786938: shl      rdx, 4                                      
  00014078693c: add      rdx, r11                                    
  00014078693f: movzx    ecx, byte ptr [rdx + 0xc]                   
  000140786943: mov      byte ptr [rsp + 0x5c], cl                   
  000140786947: movzx    ecx, word ptr [rdx + 2]                     
  00014078694b: cmp      ecx, r8d                                    
  00014078694e: jne      0x14078696a                                 
  000140786950: mov      r11d, dword ptr [rdx]                       
  000140786953: mov      r10d, dword ptr [rdx + 4]                   
  000140786957: mov      ecx, dword ptr [rdx + 8]                    
  00014078695a: mov      dword ptr [rbp - 0x68], r11d                
  00014078695e: mov      dword ptr [rsp + 0x50], r11d                
  000140786963: mov      r11, qword ptr [rsp + 0x70]                 
  000140786968: jmp      0x14078699d                                   ; FUN_140785660 (15299B)
  00014078696a: movzx    ecx, word ptr [rdx + 6]                     
  00014078696e: cmp      ecx, r8d                                    
  000140786971: jne      0x14078698d                                 
  000140786973: mov      r11d, dword ptr [rdx + 4]                   
  000140786977: mov      r10d, dword ptr [rdx + 8]                   
  00014078697b: mov      ecx, dword ptr [rdx]                        
  00014078697d: mov      dword ptr [rbp - 0x68], r11d                
  000140786981: mov      dword ptr [rsp + 0x50], r11d                
  000140786986: mov      r11, qword ptr [rsp + 0x70]                 
  00014078698b: jmp      0x14078699d                                   ; FUN_140785660 (15299B)
  00014078698d: mov      ecx, dword ptr [rdx + 8]                    
  000140786990: mov      r10d, dword ptr [rdx]                       
  000140786993: mov      dword ptr [rbp - 0x68], ecx                 
  000140786996: mov      dword ptr [rsp + 0x50], ecx                 
  00014078699a: mov      ecx, dword ptr [rdx + 4]                    
  00014078699d: mov      r8, qword ptr [rbp + 0x82e8]                
  0001407869a4: mov      dword ptr [rsp + 0x78], ecx                 
  0001407869a8: mov      dword ptr [rsp + 0x58], ecx                 
  0001407869ac: mov      dword ptr [rsp + 0x48], r10d                
  0001407869b1: movzx    ecx, byte ptr [r9 + r8 + 0x2a]              
  0001407869b7: mov      byte ptr [rbp + 0x82d8], cl                 
  0001407869bd: mov      ecx, r10d                                   
  0001407869c0: and      ecx, 0x7fff                                 
  0001407869c6: mov      dword ptr [rsp + 0x54], r10d                
  0001407869cb: mov      qword ptr [rbp + 0xa8], rcx                 
  0001407869d2: mov      edx, dword ptr [r11 + rcx*4 + 0x10]         
  0001407869d7: mov      r8d, edx                                    
  0001407869da: mov      rcx, qword ptr [rsp + 0x58]                 
  0001407869df: and      r8d, 0xfff                                  
  0001407869e6: mov      qword ptr [rbp + 0x170], rcx                
  0001407869ed: and      ecx, 0x7fff                                 
  0001407869f3: mov      qword ptr [rbp - 0x60], rcx                 
  0001407869f7: shr      edx, 0xc                                    
  0001407869fa: and      edx, 0xfff                                  
  000140786a00: mov      qword ptr [rbp + 0x80], r8                  
  000140786a07: mov      r9d, edx                                    
  000140786a0a: mov      edx, dword ptr [r11 + rcx*4 + 0x10]         
  000140786a0f: mov      ecx, edx                                    
  000140786a11: and      ecx, 0xfff                                  
  000140786a17: shr      edx, 0xc                                    
  000140786a1a: mov      qword ptr [rbp + 0x40], rcx                 
  000140786a1e: and      edx, 0xfff                                  
  000140786a24: mov      r8d, edx                                    
  000140786a27: mov      r11d, r9d                                   
  000140786a2a: sub      r9, r8                                      
  000140786a2d: sub      r11d, edx                                   
  000140786a30: mov      edx, ecx                                    
  000140786a32: shl      r8d, 8                                      
  000140786a36: shl      edx, 8                                      
  000140786a39: mov      ecx, eax                                    
  000140786a3b: sub      ecx, edx                                    
  000140786a3d: movsxd   rdx, ecx                                    
  000140786a40: mov      ecx, dword ptr [rbp - 0xc]                  
  000140786a43: sub      ecx, r8d                                    
  000140786a46: movsxd   r8, ecx                                     
  000140786a49: imul     rdx, r9                                     
  000140786a4d: mov      r9, qword ptr [rbp + 0x80]                  
  000140786a54: mov      rcx, r9                                     
  000140786a57: sub      rcx, qword ptr [rbp + 0x40]                 
  000140786a5b: imul     r8, rcx                                     
  000140786a5f: sub      r8, rdx                                     
  000140786a62: mov      rcx, r8                                     
  000140786a65: shr      rcx, 0x20                                   
  000140786a69: test     ecx, ecx                                    
  000140786a6b: js       0x140786ccc                                 
  000140786a71: test     r8, r8                                      
  000140786a74: jne      0x140786a8b                                 
  000140786a76: test     r11d, r11d                                  
  000140786a79: jg       0x140786ccc                                 
  000140786a7f: jne      0x140786a8b                                 
  000140786a81: cmp      r9d, dword ptr [rbp + 0x40]                 
  000140786a85: js       0x140786ccc                                 
  000140786a8b: movzx    r8d, byte ptr [rsp + 0x5c]                  
  000140786a91: mov      r11, qword ptr [rbp + 0x82e8]               
  000140786a98: movzx    ecx, byte ptr [rbp + 0x82d8]                
  000140786a9f: movzx    edx, byte ptr [r8 + r11 + 0x2a]             
  000140786aa5: cmp      cl, 1                                       
  000140786aa8: jne      0x140786b1f                                 
  000140786aaa: cmp      dl, 3                                       
  000140786aad: jne      0x140786bdf                                 
  000140786ab3: mov      rsi, qword ptr [rsp + 0x70]                 
  000140786ab8: lea      rdx, [rbp + 0x78]                           
  000140786abc: mov      rcx, qword ptr [rbp + 0xa8]                 
  000140786ac3: add      rcx, 4                                      
  000140786ac7: lea      r9, [rsi + rcx*4]                           
  000140786acb: mov      rcx, qword ptr [rbp - 0x60]                 
  000140786acf: add      rcx, 4                                      
  000140786ad3: lea      r8, [rsi + rcx*4]                           
  000140786ad7: lea      rcx, [rbp - 4]                              
  000140786adb: call     0x140796f70                                   ; FUN_140796f70 (302B)
  000140786ae0: mov      r8d, dword ptr [rbp - 0x68]                 
  000140786ae4: lea      rcx, [rbp + 0x228]                          
  000140786aeb: shr      r8d, 0x10                                   
  000140786aef: mov      rdx, rsi                                    
  000140786af2: mov      ebx, eax                                    
  000140786af4: call     0x140796bd0                                   ; FUN_140796bd0 (166B)
  000140786af9: mov      r8, rax                                     
  000140786afc: lea      rdx, [rbp + 0x1d0]                          
  000140786b03: lea      rcx, [rip + 0x3a20986]                        ; 0x1441a7490 DAT_1441a7490 (.bss)
  000140786b0a: call     0x14078e950                                   ; FUN_14078e950 (112B)
  000140786b0f: mov      r10d, dword ptr [rsp + 0x48]                
  000140786b14: mov      esi, dword ptr [rax]                        
  000140786b16: mov      rax, qword ptr [rbp - 0x10]                 
  000140786b1a: jmp      0x140786bf4                                   ; FUN_140785660 (15299B)
  000140786b1f: cmp      cl, 3                                       
  000140786b22: jne      0x140786bdf                                 
  000140786b28: cmp      dl, 1                                       
  000140786b2b: jne      0x140786bdf                                 
  000140786b31: cmp      r8b, 0x27                                   
  000140786b35: je       0x140786cdc                                 
  000140786b3b: mov      r8d, dword ptr [rbp + 4]                    
  000140786b3f: lea      rcx, [rbp + 0x240]                          
  000140786b46: mov      rdx, qword ptr [rsp + 0x70]                 
  000140786b4b: call     0x140796bd0                                   ; FUN_140796bd0 (166B)
  000140786b50: mov      r8, rax                                     
  000140786b53: lea      rdx, [rbp]                                  
  000140786b57: lea      rcx, [rip + 0x3a20932]                        ; 0x1441a7490 DAT_1441a7490 (.bss)
  000140786b5e: call     0x14078e950                                   ; FUN_14078e950 (112B)
  000140786b63: cmp      dword ptr [rbp], esi                        
  000140786b66: je       0x140786cd5                                 
  000140786b6c: mov      rax, qword ptr [rsp + 0x70]                 
  000140786b71: lea      rdx, [rbp + 0x78]                           
  000140786b75: mov      rcx, qword ptr [rbp + 0xa8]                 
  000140786b7c: add      rcx, 4                                      
  000140786b80: lea      r9, [rax + rcx*4]                           
  000140786b84: mov      rcx, qword ptr [rbp - 0x60]                 
  000140786b88: add      rcx, 4                                      
  000140786b8c: lea      r8, [rax + rcx*4]                           
  000140786b90: lea      rcx, [rbp - 4]                              
  000140786b94: call     0x140796f70                                   ; FUN_140796f70 (302B)
  000140786b99: mov      ecx, eax                                    
  000140786b9b: mov      edx, ebx                                    
  000140786b9d: and      ecx, 0xfff                                  
  000140786ba3: shr      eax, 0xc                                    
  000140786ba6: and      edx, 0xfff                                  
  000140786bac: and      eax, 0xfff                                  
  000140786bb1: sub      edx, ecx                                    
  000140786bb3: mov      ecx, ebx                                    
  000140786bb5: shr      ecx, 0xc                                    
  000140786bb8: and      ecx, 0xfff                                  
  000140786bbe: imul     edx, edx                                    
  000140786bc1: sub      ecx, eax                                    
  000140786bc3: imul     ecx, ecx                                    
  000140786bc6: add      ecx, edx                                    
  000140786bc8: cmp      ecx, 0x1900                                 
  000140786bce: ja       0x140786cd5                                 
  000140786bd4: mov      rax, qword ptr [rbp - 0x10]                 
  000140786bd8: mov      r10d, dword ptr [rsp + 0x48]                
  000140786bdd: jmp      0x140786bf4                                   ; FUN_140785660 (15299B)
  000140786bdf: inc      rcx                                         
  000140786be2: add      rdx, r11                                    
  000140786be5: lea      r8, [rcx + rcx*2]                           
  000140786be9: cmp      byte ptr [rdx + r8*2], 0                    
  000140786bee: je       0x140786c85                                 
  000140786bf4: mov      rcx, qword ptr [rsp + 0x50]                 
  000140786bf9: mov      r9, qword ptr [rsp + 0x70]                  
  000140786bfe: and      ecx, 0x7fff                                 
  000140786c04: mov      r8d, dword ptr [r9 + rcx*4 + 0x10]          
  000140786c09: mov      r9d, r8d                                    
  000140786c0c: shr      r8d, 0xc                                    
  000140786c10: and      r9d, 0xfff                                  
  000140786c17: and      r8d, 0xfff                                  
  000140786c1e: shl      r9d, 8                                      
  000140786c22: mov      ecx, eax                                    
  000140786c24: shl      r8d, 8                                      
  000140786c28: sub      r8d, dword ptr [rbp - 0x24]                 
  000140786c2c: sub      ecx, edi                                    
  000140786c2e: movsxd   rdx, ecx                                    
  000140786c31: sub      r9d, edi                                    
  000140786c34: movsxd   rcx, r8d                                    
  000140786c37: imul     rdx, rcx                                    
  000140786c3b: mov      ecx, dword ptr [rbp - 0xc]                  
  000140786c3e: sub      ecx, dword ptr [rbp - 0x24]                 
  000140786c41: movsxd   r11, ecx                                    
  000140786c44: movsxd   rcx, r9d                                    
  000140786c47: imul     r11, rcx                                    
  000140786c4b: sub      r11, rdx                                    
  000140786c4e: mov      rcx, r11                                    
  000140786c51: shr      rcx, 0x20                                   
  000140786c55: test     ecx, ecx                                    
  000140786c57: js       0x140786c6a                                 
  000140786c59: test     r11, r11                                    
  000140786c5c: jne      0x140786c6f                                 
  000140786c5e: test     r8d, r8d                                    
  000140786c61: jg       0x140786c6a                                 
  000140786c63: jne      0x140786c6f                                 
  000140786c65: test     r9d, r9d                                    
  000140786c68: jns      0x140786c6f                                 
  000140786c6a: mov      r10d, dword ptr [rsp + 0x78]                
  000140786c6f: mov      r8d, dword ptr [rbp + 0xb0]                 
  000140786c76: mov      r11, qword ptr [rsp + 0x70]                 
  000140786c7b: mov      dword ptr [rsp + 0x50], r10d                
  000140786c80: jmp      0x140786910                                   ; FUN_140785660 (15299B)
  000140786c85: mov      rax, qword ptr [rbp + 0x170]                
  000140786c8c: mov      r9, qword ptr [rsp + 0x70]                  
  000140786c91: and      eax, 0x7fff                                 
  000140786c96: mov      rcx, qword ptr [rbp + 0xc0]                 
  000140786c9d: mov      rdx, qword ptr [rbp + 0x90]                 
  000140786ca4: mov      eax, dword ptr [r9 + rax*4 + 0x10]          
  000140786ca9: mov      dword ptr [rbp + 0x30], eax                 
  000140786cac: mov      eax, r10d                                   
  000140786caf: and      eax, 0x7fff                                 
  000140786cb4: mov      eax, dword ptr [r9 + rax*4 + 0x10]          
  000140786cb9: mov      dword ptr [rbp + 0x34], eax                 
  000140786cbc: mov      rax, qword ptr [rbp + 0x30]                 
  000140786cc0: mov      qword ptr [rcx + rdx*8 + 0x24], rax         
  000140786cc5: or       byte ptr [rcx + rdx + 4], 1                 
  000140786cca: jmp      0x140786cdc                                   ; FUN_140785660 (15299B)
  000140786ccc: cmp      byte ptr [rbp + 0x82d8], 3                  
  000140786cd3: jne      0x140786cf7                                 
  000140786cd5: mov      r11, qword ptr [rbp + 0x82e8]               
  000140786cdc: movzx    ecx, byte ptr [rbp + 0x82d0]                
  000140786ce3: mov      byte ptr [r11 + 0x51], cl                   
  000140786ce7: movzx    edi, byte ptr [rbp + 0x24]                  
  000140786ceb: mov      byte ptr [rbp + 0x82d0], dil                
  000140786cf2: jmp      0x1407873d0                                   ; FUN_140785660 (15299B)
  000140786cf7: mov      rax, qword ptr [rbp + 0x82e8]               
  000140786cfe: movzx    ecx, byte ptr [rbp + 0x82d0]                
  000140786d05: mov      byte ptr [rax + 0x51], cl                   
  000140786d08: movzx    eax, byte ptr [rbp + 0x24]                  
  000140786d0c: mov      byte ptr [rbp + 0x82d0], al                 
  000140786d12: mov      r8d, dword ptr [rsp + 0x3c]                 
  000140786d17: lea      rdx, [rbp + 0x82d8]                         
  000140786d1e: lea      rcx, [rbp - 4]                              
  000140786d22: mov      dword ptr [rbp - 4], r14d                   
  000140786d26: mov      dword ptr [rbp + 0x82d8], r15d              
  000140786d2d: call     0x140797810                                   ; FUN_140797810 (193B)
  000140786d32: lea      r8, [rbp - 0x30]                            
  000140786d36: lea      rdx, [rbp + 0x82d8]                         
  000140786d3d: lea      rcx, [rbp - 4]                              
  000140786d41: call     0x1407918d0                                   ; FUN_1407918d0 (273B)
  000140786d46: mov      ebx, eax                                    
  000140786d48: mov      r9d, eax                                    
  000140786d4b: and      r9d, 0xfff                                  
  000140786d52: movaps   xmm0, xmm6                                  
  000140786d55: mov      edx, ebx                                    
  000140786d57: mov      r8d, r13d                                   
  000140786d5a: shr      r8d, 0xc                                    
  000140786d5e: mov      eax, r13d                                   
  000140786d61: and      eax, 0xfff                                  
  000140786d66: shr      edx, 0xc                                    
  000140786d69: and      r8d, 0xfff                                  
  000140786d70: and      edx, 0xfff                                  
  000140786d76: sub      r8d, edx                                    
  000140786d79: sub      eax, r9d                                    
  000140786d7c: imul     r8d, r8d                                    
  000140786d80: imul     eax, eax                                    
  000140786d83: add      r8d, eax                                    
  000140786d86: cvtsi2ss xmm0, r8d                                   
  000140786d8b: sqrtss   xmm0, xmm0                                  
  000140786d8f: cvttss2si ecx, xmm0                                   
  000140786d93: inc      ecx                                         
  000140786d95: mov      eax, ecx                                    
  000140786d97: imul     eax, ecx                                    
  000140786d9a: cmp      eax, r8d                                    
  000140786d9d: jbe      0x140786d93                                 
  000140786d9f: nop                                                  
  000140786da0: mov      esi, ecx                                    
  000140786da2: dec      ecx                                         
  000140786da4: mov      eax, ecx                                    
  000140786da6: imul     eax, ecx                                    
  000140786da9: cmp      eax, r8d                                    
  000140786dac: ja       0x140786da0                                 
  000140786dae: sub      r9d, dword ptr [rbp + 0x10]                 
  000140786db2: movaps   xmm0, xmm6                                  
  000140786db5: sub      edx, dword ptr [rbp - 0x38]                 
  000140786db8: imul     edx, edx                                    
  000140786dbb: imul     r9d, r9d                                    
  000140786dbf: add      edx, r9d                                    
  000140786dc2: cvtsi2ss xmm0, edx                                   
  000140786dc6: sqrtss   xmm0, xmm0                                  
  000140786dca: cvttss2si edi, xmm0                                   
  000140786dce: nop                                                  
  000140786dd0: inc      edi                                         
  000140786dd2: mov      eax, edi                                    
  000140786dd4: imul     eax, edi                                    
  000140786dd7: cmp      eax, edx                                    
  000140786dd9: jbe      0x140786dd0                                 
  000140786ddb: nop      dword ptr [rax + rax]                       
  000140786de0: dec      edi                                         
  000140786de2: mov      eax, edi                                    
  000140786de4: imul     eax, edi                                    
  000140786de7: cmp      eax, edx                                    
  000140786de9: ja       0x140786de0                                 
  000140786deb: cmp      dword ptr [rbp - 8], 1                      
  000140786def: mov      r11, qword ptr [rbp + 0x82e8]               
  000140786df6: jne      0x14078711d                                 
  000140786dfc: movzx    edx, byte ptr [rbp + 0x82d0]                
  000140786e03: cmp      byte ptr [rdx + r11 + 0x2a], 3              
  000140786e09: jne      0x140787124                                 
  000140786e0f: add      esi, 4                                      
  000140786e12: jmp      0x140787142                                   ; FUN_140785660 (15299B)
  000140786e17: movzx    eax, dil                                    
  000140786e1b: movzx    r8d, byte ptr [rax + r11 + 0x2a]            
  000140786e21: cmp      byte ptr [r8 + r11], 0                      
  000140786e26: jne      0x140786d12                                 
  000140786e2c: mov      eax, dword ptr [rbp + 0x18]                 
  000140786e2f: mov      rsi, qword ptr [rbp - 0x70]                 
  000140786e33: bt       eax, 0xf                                    
  000140786e37: jae      0x140786e80                                 
  000140786e39: shr      rax, 0x10                                   
  000140786e3d: lea      rcx, [r8 + r8*2]                            
  000140786e41: add      rax, rax                                    
  000140786e44: movzx    eax, byte ptr [rsi + rax*8 + 0x2001c]       
  000140786e4c: movzx    eax, byte ptr [rax + r11 + 0x2a]            
  000140786e52: add      rax, r11                                    
  000140786e55: cmp      byte ptr [rax + rcx*2 + 6], 0               
  000140786e5a: jne      0x140786e7a                                 
  000140786e5c: cmp      dword ptr [rbp - 8], 1                      
  000140786e60: jne      0x1407873d0                                 
  000140786e66: mov      eax, r10d                                   
  000140786e69: add      rax, rax                                    
  000140786e6c: cmp      byte ptr [rsi + rax*8 + 0x2001c], 3         
  000140786e74: jne      0x1407873d0                                 
  000140786e7a: mov      ecx, dword ptr [rbp + 0x82d8]               
  000140786e80: mov      rdx, qword ptr [rbp + 0x82f0]               
  000140786e87: mov      rax, qword ptr [rdx + 0x20]                 
  000140786e8b: test     rax, rax                                    
  000140786e8e: je       0x140786ecd                                 
  000140786e90: cmp      dword ptr [r11 + 0x64], 0                   
  000140786e95: mov      rdx, rbx                                    
  000140786e98: jge      0x140786ea4                                 
  000140786e9a: test     byte ptr [rax + rbx], 1                     
  000140786e9e: jne      0x1407873d0                                 
  000140786ea4: cmp      dword ptr [r11 + 0x68], 0                   
  000140786ea9: jge      0x140786eb5                                 
  000140786eab: test     byte ptr [rax + rdx], 2                     
  000140786eaf: jne      0x1407873d0                                 
  000140786eb5: cmp      dword ptr [r11 + 0x6c], 0                   
  000140786eba: jge      0x140786ec6                                 
  000140786ebc: test     byte ptr [rax + rdx], 4                     
  000140786ec0: jne      0x1407873d0                                 
  000140786ec6: mov      rdx, qword ptr [rbp + 0x82f0]               
  000140786ecd: mov      eax, dword ptr [rbp + 0xd0]                 
  000140786ed3: cmp      dword ptr [rsp + 0x30], eax                 
  000140786ed7: jne      0x140786fb0                                 
  000140786edd: mov      edi, r14d                                   
  000140786ee0: mov      eax, r14d                                   
  000140786ee3: and      eax, 0xfff                                  
  000140786ee8: shr      edi, 0xc                                    
  000140786eeb: mov      ecx, eax                                    
  000140786eed: mov      dword ptr [rbp + 0x82d8], eax               
  000140786ef3: and      edi, 0xfff                                  
  000140786ef9: mov      ebx, r15d                                   
  000140786efc: shr      ebx, 0xc                                    
  000140786eff: mov      esi, r15d                                   
  000140786f02: and      esi, 0xfff                                  
  000140786f08: and      ebx, 0xfff                                  
  000140786f0e: sub      ecx, esi                                    
  000140786f10: mov      eax, edi                                    
  000140786f12: sub      eax, ebx                                    
  000140786f14: imul     ecx, ecx                                    
  000140786f17: imul     eax, eax                                    
  000140786f1a: add      eax, ecx                                    
  000140786f1c: cmp      eax, r9d                                    
  000140786f1f: jae      0x140786d12                                 
  000140786f25: mov      r8d, dword ptr [rsp + 0x40]                 
  000140786f2a: lea      r9, [rbp + 0x18]                            
  000140786f2e: mov      rcx, r11                                    
  000140786f31: call     0x1407946b0                                   ; FUN_1407946b0 (282B)
  000140786f36: test     al, al                                      
  000140786f38: jne      0x140786d12                                 
  000140786f3e: mov      rax, qword ptr [rbp + 0x82f0]               
  000140786f45: mov      ecx, dword ptr [rbp + 0x82d8]               
  000140786f4b: movsxd   r8, dword ptr [rsp + 0x38]                  
  000140786f50: shl      ecx, 8                                      
  000140786f53: mov      r10d, dword ptr [rax]                       
  000140786f56: mov      r9d, dword ptr [rax + 4]                    
  000140786f5a: mov      eax, r9d                                    
  000140786f5d: shl      edi, 8                                      
  000140786f60: sub      eax, edi                                    
  000140786f62: movsxd   rdx, eax                                    
  000140786f65: mov      eax, r10d                                   
  000140786f68: sub      eax, ecx                                    
  000140786f6a: imul     rdx, rdx                                    
  000140786f6e: imul     r8, r8                                      
  000140786f72: movsxd   rcx, eax                                    
  000140786f75: imul     rcx, rcx                                    
  000140786f79: add      rcx, rdx                                    
  000140786f7c: cmp      rcx, r8                                     
  000140786f7f: jb       0x140786d12                                 
  000140786f85: shl      ebx, 8                                      
  000140786f88: shl      esi, 8                                      
  000140786f8b: sub      r9d, ebx                                    
  000140786f8e: sub      r10d, esi                                   
  000140786f91: movsxd   rcx, r9d                                    
  000140786f94: imul     rcx, rcx                                    
  000140786f98: movsxd   rax, r10d                                   
  000140786f9b: imul     rax, rax                                    
  000140786f9f: add      rax, rcx                                    
  000140786fa2: cmp      rax, r8                                     
  000140786fa5: jae      0x1407873c9                                 
  000140786fab: jmp      0x140786d12                                   ; FUN_140785660 (15299B)
  000140786fb0: cmp      byte ptr [rsp + 0x68], 0                    
  000140786fb5: jne      0x140786d12                                 
  000140786fbb: mov      eax, dword ptr [rbp + 0x1c]                 
  000140786fbe: mov      r9d, r14d                                   
  000140786fc1: mov      ebx, dword ptr [rsp + 0x40]                 
  000140786fc5: mov      r8d, r12d                                   
  000140786fc8: shr      eax, 0x10                                   
  000140786fcb: mov      edx, r15d                                   
  000140786fce: cmp      ecx, eax                                    
  000140786fd0: mov      ecx, ebx                                    
  000140786fd2: sete     al                                          
  000140786fd5: mov      byte ptr [rsp + 0x20], al                   
  000140786fd9: call     0x1407908d0                                   ; FUN_1407908d0 (216B)
  000140786fde: test     al, al                                      
  000140786fe0: jne      0x140786d12                                 
  000140786fe6: mov      rdi, qword ptr [rbp + 0x82e8]               
  000140786fed: lea      r9, [rbp + 0x18]                            
  000140786ff1: mov      rdx, qword ptr [rbp + 0x82f0]               
  000140786ff8: mov      rcx, rdi                                    
  000140786ffb: mov      r8d, ebx                                    
  000140786ffe: call     0x1407946b0                                   ; FUN_1407946b0 (282B)
  000140787003: test     al, al                                      
  000140787005: jne      0x140786d12                                 
  00014078700b: mov      edx, r15d                                   
  00014078700e: mov      ecx, r14d                                   
  000140787011: call     0x140797e20                                 
  000140787016: mov      ecx, eax                                    
  000140787018: lea      r9, [rbp + 0x17c]                           
  00014078701f: shr      eax, 0xc                                    
  000140787022: lea      r8, [rbp + 0x6260]                          
  000140787029: and      eax, 0xfff                                  
  00014078702e: and      ecx, 0xfff                                  
  000140787034: shl      eax, 8                                      
  000140787037: mov      rdx, rsi                                    
  00014078703a: shl      ecx, 8                                      
  00014078703d: mov      dword ptr [rbp + 0x180], eax                
  000140787043: mov      eax, dword ptr [rsp + 0x30]                 
  000140787047: mov      dword ptr [rbp + 0x17c], ecx                
  00014078704d: mov      rcx, rdi                                    
  000140787050: mov      dword ptr [rsp + 0x28], eax                 
  000140787054: mov      dword ptr [rsp + 0x20], ebx                 
  000140787058: call     0x140790ff0                                   ; FUN_140790ff0 (1117B)
  00014078705d: test     al, al                                      
  00014078705f: je       0x140786d08                                 
  000140787065: mov      ebx, dword ptr [rsp + 0x30]                 
  000140787069: lea      r9, [rbp + 0x184]                           
  000140787070: mov      eax, r14d                                   
  000140787073: mov      dword ptr [rsp + 0x28], ebx                 
  000140787077: and      eax, 0xfff                                  
  00014078707c: lea      r8, [rbp + 0x6260]                          
  000140787083: shl      eax, 8                                      
  000140787086: mov      rdx, rsi                                    
  000140787089: mov      dword ptr [rbp + 0x184], eax                
  00014078708f: mov      rcx, rdi                                    
  000140787092: mov      eax, r14d                                   
  000140787095: shr      eax, 0xc                                    
  000140787098: and      eax, 0xfff                                  
  00014078709d: shl      eax, 8                                      
  0001407870a0: mov      dword ptr [rbp + 0x188], eax                
  0001407870a6: mov      eax, dword ptr [rsp + 0x40]                 
  0001407870aa: mov      dword ptr [rsp + 0x20], eax                 
  0001407870ae: call     0x140790ff0                                   ; FUN_140790ff0 (1117B)
  0001407870b3: test     al, al                                      
  0001407870b5: je       0x140786d08                                 
  0001407870bb: mov      eax, r15d                                   
  0001407870be: mov      dword ptr [rsp + 0x28], ebx                 
  0001407870c2: and      eax, 0xfff                                  
  0001407870c7: lea      r9, [rbp + 0x18c]                           
  0001407870ce: shl      eax, 8                                      
  0001407870d1: lea      r8, [rbp + 0x6260]                          
  0001407870d8: mov      dword ptr [rbp + 0x18c], eax                
  0001407870de: mov      rdx, rsi                                    
  0001407870e1: mov      eax, r15d                                   
  0001407870e4: mov      rcx, rdi                                    
  0001407870e7: shr      eax, 0xc                                    
  0001407870ea: and      eax, 0xfff                                  
  0001407870ef: shl      eax, 8                                      
  0001407870f2: mov      dword ptr [rbp + 0x190], eax                
  0001407870f8: mov      eax, dword ptr [rsp + 0x40]                 
  0001407870fc: mov      dword ptr [rsp + 0x20], eax                 
  000140787100: call     0x140790ff0                                   ; FUN_140790ff0 (1117B)
  000140787105: test     al, al                                      
  000140787107: je       0x140786d08                                 
  00014078710d: movzx    edi, byte ptr [rbp + 0x24]                  
  000140787111: mov      byte ptr [rbp + 0x82d0], dil                
  000140787118: jmp      0x1407873d0                                   ; FUN_140785660 (15299B)
  00014078711d: movzx    edx, byte ptr [rbp + 0x82d0]                
  000140787124: movzx    eax, dl                                     
  000140787127: movzx    ecx, byte ptr [rax + r11 + 0x2a]            
  00014078712d: cmp      byte ptr [rcx + r11], 0                     
  000140787132: jne      0x140787140                                 
  000140787134: cmp      dl, 6                                       
  000140787137: jb       0x140787142                                 
  000140787139: cmp      byte ptr [r11 + 0x2c], 0                    
  00014078713e: je       0x140787142                                 
  000140787140: add      esi, esi                                    
  000140787142: mov      r10d, dword ptr [r11 + 0x74]                
  000140787146: test     r10d, r10d                                  
  000140787149: je       0x1407871ef                                 
  00014078714f: mov      rax, qword ptr [rbp - 0x80]                 
  000140787153: lea      rcx, [rip + 0x3bf3a56]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  00014078715a: mov      ecx, dword ptr [rcx + rax*4]                
  00014078715d: add      rcx, 0x2001                                 
  000140787164: shl      rcx, 4                                      
  000140787168: add      rcx, qword ptr [rbp - 0x70]                 
  00014078716c: mov      eax, dword ptr [rcx]                        
  00014078716e: mov      dword ptr [rbp + 0x198], eax                
  000140787174: mov      eax, dword ptr [rcx + 4]                    
  000140787177: mov      dword ptr [rbp + 0x19c], eax                
  00014078717d: movsd    xmm0, qword ptr [rcx]                       
  000140787181: movsd    qword ptr [rbp + 0x198], xmm0               
  000140787189: mov      eax, dword ptr [rcx + 8]                    
  00014078718c: mov      dword ptr [rbp + 0x1a0], eax                
  000140787192: movzx    eax, byte ptr [rcx + 0xe]                   
  000140787196: movzx    r9d, byte ptr [rcx + 0xc]                   
  00014078719b: mov      byte ptr [rbp + 0x1a6], al                  
  0001407871a1: lea      eax, [rdx - 0x16]                           
  0001407871a4: cmp      al, 0xf                                     
  0001407871a6: ja       0x1407871ef                                 
  0001407871a8: mov      r8d, dword ptr [r11 + 0x70]                 
  0001407871ac: movzx    ecx, dl                                     
  0001407871af: mov      edx, r8d                                    
  0001407871b2: sub      ecx, 0x16                                   
  0001407871b5: shr      edx, cl                                     
  0001407871b7: test     dl, 1                                       
  0001407871ba: je       0x1407871ef                                 
  0001407871bc: cmp      r9b, 0x16                                   
  0001407871c0: jb       0x1407871d5                                 
  0001407871c2: cmp      r9b, 0x25                                   
  0001407871c6: ja       0x1407871d5                                 
  0001407871c8: lea      ecx, [r9 - 0x16]                            
  0001407871cc: shr      r8d, cl                                     
  0001407871cf: test     r8b, 1                                      
  0001407871d3: jne      0x1407871ef                                 
  0001407871d5: cmp      r10d, 1                                     
  0001407871d9: jne      0x1407871e3                                 
  0001407871db: add      esi, 0x1a0                                  
  0001407871e1: jmp      0x1407871ef                                   ; FUN_140785660 (15299B)
  0001407871e3: cmp      r10d, 2                                     
  0001407871e7: jne      0x1407871ef                                 
  0001407871e9: add      esi, 0x800                                  
  0001407871ef: mov      rax, qword ptr [rbp + 0x82f0]               
  0001407871f6: mov      rcx, qword ptr [rax + 0x20]                 
  0001407871fa: test     rcx, rcx                                    
  0001407871fd: je       0x140787255                                 
  0001407871ff: mov      edx, dword ptr [r11 + 0x64]                 
  000140787203: xor      eax, eax                                    
  000140787205: mov      r8, qword ptr [rsp + 0x60]                  
  00014078720a: test     edx, edx                                    
  00014078720c: jle      0x140787216                                 
  00014078720e: test     byte ptr [rcx + r8], 1                      
  000140787213: cmovne   eax, edx                                    
  000140787216: mov      edx, dword ptr [r11 + 0x68]                 
  00014078721a: test     edx, edx                                    
  00014078721c: jle      0x140787227                                 
  00014078721e: test     byte ptr [rcx + r8], 2                      
  000140787223: je       0x140787227                                 
  000140787225: add      eax, edx                                    
  000140787227: mov      edx, dword ptr [r11 + 0x6c]                 
  00014078722b: test     edx, edx                                    
  00014078722d: jle      0x140787238                                 
  00014078722f: test     byte ptr [rcx + r8], 4                      
  000140787234: je       0x140787238                                 
  000140787236: add      eax, edx                                    
  000140787238: test     eax, eax                                    
  00014078723a: jle      0x140787255                                 
  00014078723c: shl      esi, 0xc                                    
  00014078723f: add      eax, 0x1000                                 
  000140787244: movsxd   rsi, esi                                    
  000140787247: movsxd   rcx, eax                                    
  00014078724a: imul     rsi, rcx                                    
  00014078724e: sar      rsi, 0xc                                    
  000140787252: sar      esi, 0xc                                    
  000140787255: mov      r10d, dword ptr [rbp + 0x38]                
  000140787259: lea      rcx, [rip + 0x3be3950]                        ; 0x14436abb0 DAT_14436abb0 (.bss)
  000140787260: add      esi, dword ptr [rbp - 0x64]                 
  000140787263: lea      r8, [rip + 0x3bf3946]                         ; 0x14437abb0 DAT_14437abb0 (.bss)
  00014078726a: movzx    eax, byte ptr [rip + 0x341b591]               ; 0x143ba2802 DAT_143ba2802 (.data, init=0x1020000000000ff)
  000140787271: mov      r9d, r10d                                   
  000140787274: mov      qword ptr [rbp + 0x82d8], r10               
  00014078727b: cmp      byte ptr [r10 + rcx], al                    
  00014078727f: jne      0x1407872a8                                 
  000140787281: lea      rax, [r10 + r10*2]                          
  000140787285: lea      edx, [rsi + rdi]                            
  000140787288: cmp      dword ptr [r8 + rax*4 + 8], edx             
  00014078728d: jl       0x1407873c9                                 
  000140787293: mov      eax, dword ptr [r8 + rax*4 + 4]             
  000140787298: jne      0x1407872b8                                 
  00014078729a: test     eax, eax                                    
  00014078729c: jns      0x1407872b0                                 
  00014078729e: not      eax                                         
  0001407872a0: cmp      eax, esi                                    
  0001407872a2: jle      0x1407873c9                                 
  0001407872a8: mov      edx, dword ptr [rbp + 0x250]                
  0001407872ae: jmp      0x14078730f                                   ; FUN_140785660 (15299B)
  0001407872b0: cmp      eax, esi                                    
  0001407872b2: jle      0x1407873c9                                 
  0001407872b8: test     eax, eax                                    
  0001407872ba: js       0x1407872a8                                 
  0001407872bc: mov      edx, dword ptr [rbp + 0x250]                
  0001407872c2: mov      r8d, 1                                      
  0001407872c8: cmp      edx, r8d                                    
  0001407872cb: jb       0x140787308                                 
  0001407872cd: nop      dword ptr [rax]                             
  0001407872d0: lea      eax, [r8 - 1]                               
  0001407872d4: lea      rax, [rax + rax*2]                          
  0001407872d8: cmp      dword ptr [rbp + rax*4 + 0x254], r10d       
  0001407872e0: je       0x1407872ec                                 
  0001407872e2: inc      r8d                                         
  0001407872e5: cmp      r8d, edx                                    
  0001407872e8: jbe      0x1407872d0                                 
  0001407872ea: jmp      0x140787308                                   ; FUN_140785660 (15299B)
  0001407872ec: mov      edx, r8d                                    
  0001407872ef: lea      rcx, [rbp + 0x250]                          
  0001407872f6: call     0x14079f6a0                                   ; FUN_14079f6a0 (186B)
  0001407872fb: mov      edx, dword ptr [rbp + 0x250]                
  000140787301: mov      r9, qword ptr [rbp + 0x82d8]                
  000140787308: lea      r8, [rip + 0x3bf38a1]                         ; 0x14437abb0 DAT_14437abb0 (.bss)
  00014078730f: movzx    eax, byte ptr [rip + 0x341b4ec]               ; 0x143ba2802 DAT_143ba2802 (.data, init=0x1020000000000ff)
  000140787316: lea      rcx, [rip + 0x3be3893]                        ; 0x14436abb0 DAT_14436abb0 (.bss)
  00014078731d: mov      byte ptr [r9 + rcx], al                     
  000140787321: lea      r10d, [rsi + rdi]                           
  000140787325: mov      ecx, dword ptr [rsp + 0x30]                 
  000140787329: lea      rax, [r9 + r9*2]                            
  00014078732d: mov      dword ptr [r8 + rax*4], ecx                 
  000140787331: inc      edx                                         
  000140787333: mov      dword ptr [r8 + rax*4 + 4], esi             
  000140787338: mov      dword ptr [r8 + rax*4 + 8], r10d            
  00014078733d: mov      eax, dword ptr [rbp + 0x38]                 
  000140787340: mov      dword ptr [rbp + 0x1e8], eax                
  000140787346: mov      dword ptr [rbp + 0x1ec], r10d               
  00014078734d: mov      dword ptr [rbp + 0x250], edx                
  000140787353: cmp      edx, 1                                      
  000140787356: jbe      0x1407873aa                                 
  000140787358: nop      dword ptr [rax + rax]                       
  000140787360: mov      r8d, edx                                    
  000140787363: shr      r8d, 1                                      
  000140787366: lea      eax, [r8 - 1]                               
  00014078736a: lea      r9, [rax + rax*2]                           
  00014078736e: cmp      dword ptr [rbp + r9*4 + 0x258], r10d        
  000140787376: jl       0x1407873aa                                 
  000140787378: movsd    xmm0, qword ptr [rbp + r9*4 + 0x254]        
  000140787382: lea      eax, [rdx - 1]                              
  000140787385: lea      rdx, [rax + rax*2]                          
  000140787389: movsd    qword ptr [rbp + rdx*4 + 0x254], xmm0       
  000140787392: mov      eax, dword ptr [rbp + r9*4 + 0x25c]         
  00014078739a: mov      dword ptr [rbp + rdx*4 + 0x25c], eax        
  0001407873a1: mov      edx, r8d                                    
  0001407873a4: cmp      r8d, 1                                      
  0001407873a8: ja       0x140787360                                 
  0001407873aa: movsd    xmm0, qword ptr [rbp + 0x1e8]               
  0001407873b2: lea      eax, [rdx - 1]                              
  0001407873b5: lea      rax, [rax + rax*2]                          
  0001407873b9: movsd    qword ptr [rbp + rax*4 + 0x254], xmm0       
  0001407873c2: mov      dword ptr [rbp + rax*4 + 0x25c], ebx        
  0001407873c9: movzx    edi, byte ptr [rbp + 0x82d0]                
  0001407873d0: lea      rsi, [rip + 0x3bf37d9]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  0001407873d7: mov      ecx, dword ptr [rbp + 0x18]                 
  0001407873da: mov      eax, r12d                                   
  0001407873dd: mov      dword ptr [rsp + 0x48], eax                 
  0001407873e1: mov      r12d, r14d                                  
  0001407873e4: mov      r14d, r15d                                  
  0001407873e7: mov      dword ptr [rsp + 0x78], r15d                
  0001407873ec: mov      r15d, eax                                   
  0001407873ef: mov      eax, dword ptr [rbp + 0x1c]                 
  0001407873f2: mov      dword ptr [rbp + 0x18], eax                 
  0001407873f5: mov      eax, dword ptr [rbp + 0x20]                 
  0001407873f8: mov      dword ptr [rbp + 0x1c], eax                 
  0001407873fb: mov      eax, dword ptr [rbp + 0x28]                 
  0001407873fe: inc      eax                                         
  000140787400: mov      dword ptr [rbp + 0x20], ecx                 
  000140787403: mov      dword ptr [rbp + 0x28], eax                 
  000140787406: cmp      eax, 3                                      
  000140787409: jl       0x1407861c0                                 
  00014078740f: mov      r14, qword ptr [rbp + 0x82e8]               
  000140787416: mov      r15, qword ptr [rbp - 0x70]                 
  00014078741a: mov      eax, dword ptr [rbp - 0x74]                 
  00014078741d: mov      edi, dword ptr [rbp + 0x48]                 
  000140787420: mov      esi, dword ptr [rbp + 0x50]                 
  000140787423: mov      r12d, dword ptr [rsp + 0x4c]                
  000140787428: jmp      0x140785a51                                   ; FUN_140785660 (15299B)
  00014078742d: cmp      r12d, dword ptr [rbp - 0x20]                
  000140787431: jne      0x14078744f                                 
  000140787433: mov      rax, qword ptr [rbp - 0x18]                 
  000140787437: xor      bl, bl                                      
  000140787439: mov      rax, qword ptr [rax]                        
  00014078743c: mov      qword ptr [rbp + 0x11c], rax                
  000140787443: mov      qword ptr [rbp + 0x124], rax                
  00014078744a: jmp      0x14078915a                                   ; FUN_140785660 (15299B)
  00014078744f: lea      r8, [rbp - 0x78]                            
  000140787453: mov      edx, r12d                                   
  000140787456: mov      rcx, r15                                    
  000140787459: call     0x1407919f0                                   ; FUN_1407919f0 (385B)
  00014078745e: mov      dword ptr [rbp + 0x82e0], eax               
  000140787464: lea      r9, [rbp + 0x82e0]                          
  00014078746b: mov      eax, dword ptr [rsp + 0x38]                 
  00014078746f: lea      rcx, [rbp + 0x230]                          
  000140787476: mov      r8d, r12d                                   
  000140787479: mov      dword ptr [rsp + 0x20], eax                 
  00014078747d: mov      rdx, r15                                    
  000140787480: call     0x1407a0080                                   ; FUN_1407a0080 (342B)
  000140787485: xor      bl, bl                                      
  000140787487: mov      rax, qword ptr [rax]                        
  00014078748a: mov      qword ptr [rbp + 0x11c], rax                
  000140787491: mov      qword ptr [rbp + 0x124], rax                
  000140787498: jmp      0x14078915a                                   ; FUN_140785660 (15299B)
  00014078749d: cmp      dword ptr [rbp - 8], 1                      
  0001407874a1: mov      r15d, ecx                                   
  0001407874a4: mov      r13, qword ptr [rbp - 0x70]                 
  0001407874a8: mov      r14, qword ptr [rbp + 0x82e8]               
  0001407874af: jne      0x1407875b7                                 
  0001407874b5: mov      rax, qword ptr [rbp + 0x98]                 
  0001407874bc: add      rax, rax                                    
  0001407874bf: movzx    eax, byte ptr [r13 + rax*8 + 0x2001c]       
  0001407874c8: cmp      byte ptr [rax + r14 + 0x2a], 3              
  0001407874ce: je       0x1407875b7                                 
  0001407874d4: add      rdx, rdx                                    
  0001407874d7: lea      r10, [rip + 0x3bf36d2]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  0001407874de: movzx    eax, byte ptr [r13 + rdx*8 + 0x2001c]       
  0001407874e7: cmp      byte ptr [rax + r14 + 0x2a], 3              
  0001407874ed: jne      0x1407875be                                 
  0001407874f3: mov      ebx, ecx                                    
  0001407874f5: nop      word ptr [rax + rax]                        
  000140787500: lea      rax, [rbx + rbx*2]                          
  000140787504: mov      esi, dword ptr [r10 + rax*4]                
  000140787508: mov      eax, esi                                    
  00014078750a: mov      dword ptr [rbp + 0x82d8], esi               
  000140787510: add      rax, rax                                    
  000140787513: mov      ebx, esi                                    
  000140787515: movzx    eax, byte ptr [r13 + rax*8 + 0x2001c]       
  00014078751e: cmp      byte ptr [rax + r14 + 0x2a], 3              
  000140787524: je       0x140787500                                 
  000140787526: cmp      r11d, esi                                   
  000140787529: je       0x1407875be                                 
  00014078752f: lea      r8, [rbp - 0x78]                            
  000140787533: mov      edx, esi                                    
  000140787535: mov      rcx, r13                                    
  000140787538: mov      r15d, esi                                   
  00014078753b: call     0x1407919f0                                   ; FUN_1407919f0 (385B)
  000140787540: mov      ecx, eax                                    
  000140787542: add      rbx, rbx                                    
  000140787545: shr      ecx, 0xc                                    
  000140787548: and      eax, 0xfff                                  
  00014078754d: and      ecx, 0xfff                                  
  000140787553: shl      eax, 8                                      
  000140787556: shl      ecx, 8                                      
  000140787559: mov      dword ptr [rbp - 0x7c], ecx                 
  00014078755c: mov      dword ptr [rbp - 0x80], eax                 
  00014078755f: mov      rax, qword ptr [rbp - 0x80]                 
  000140787563: mov      qword ptr [rbp + 0x11c], rax                
  00014078756a: movzx    ecx, byte ptr [r13 + rbx*8 + 0x2001c]       
  000140787573: movzx    edx, byte ptr [rcx + r14 + 0x2a]            
  000140787579: cmp      byte ptr [rdx + r14], 0                     
  00014078757e: jne      0x1407875b7                                 
  000140787580: mov      r8d, dword ptr [rsp + 0x38]                 
  000140787585: lea      r9, [rbp + 0x160]                           
  00014078758c: add      r8d, 0x100                                  
  000140787593: mov      qword ptr [rbp + 0x160], rax                
  00014078759a: lea      rdx, [rbp + 0x160]                          
  0001407875a1: mov      rcx, r14                                    
  0001407875a4: call     0x140792170                                   ; FUN_140792170 (304B)
  0001407875a9: mov      rax, qword ptr [rbp + 0x160]                
  0001407875b0: mov      qword ptr [rbp + 0x11c], rax                
  0001407875b7: lea      r10, [rip + 0x3bf35f2]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  0001407875be: mov      r8, qword ptr [rbp + 0x82f0]                
  0001407875c5: mov      dword ptr [rbp + 0x130], r15d               
  0001407875cc: mov      rax, qword ptr [r8 + 0x20]                  
  0001407875d0: mov      qword ptr [rbp + 0x138], rax                
  0001407875d7: test     rax, rax                                    
  0001407875da: jne      0x140788bb8                                 
  0001407875e0: mov      eax, r15d                                   
  0001407875e3: lea      rcx, [rax + rax*2]                          
  0001407875e7: cmp      dword ptr [r10 + rcx*4], r15d               
  0001407875eb: je       0x140788bb8                                 
  0001407875f1: xor      r12d, r12d                                  
  0001407875f4: nop      dword ptr [rax]                             
  0001407875f8: nop      dword ptr [rax + rax]                       
  000140787600: mov      ecx, r15d                                   
  000140787603: mov      edx, r12d                                   
  000140787606: mov      r12d, r15d                                  
  000140787609: lea      rax, [rcx + rcx*2]                          
  00014078760d: mov      r15d, dword ptr [r10 + rax*4]               
  000140787611: lea      rax, [rcx + rcx*2]                          
  000140787615: mov      dword ptr [r10 + rax*4], edx                
  000140787619: cmp      r15d, r12d                                  
  00014078761c: jne      0x140787600                                 
  00014078761e: movsxd   rbx, dword ptr [rsp + 0x38]                 
  000140787623: xor      r11d, r11d                                  
  000140787626: mov      byte ptr [rbp + 0x12c], 1                   
  00014078762d: mov      r9d, 1                                      
  000140787633: mov      dword ptr [rbp + 0x130], r15d               
  00014078763a: xor      r13d, r13d                                  
  00014078763d: movsxd   rcx, dword ptr [r8 + 0x1c]                  
  000140787641: mov      rdi, qword ptr [r8]                         
  000140787644: imul     rcx, rbx                                    
  000140787648: mov      dword ptr [rbp - 0x58], r9d                 
  00014078764c: sar      rcx, 0xc                                    
  000140787650: mov      qword ptr [rbp - 0x50], rdi                 
  000140787654: mov      rax, qword ptr [r8 + 8]                     
  000140787658: mov      dword ptr [rsp + 0x30], r11d                
  00014078765d: mov      qword ptr [rbp + 8], rdi                    
  000140787661: mov      qword ptr [rbp + 0x98], rcx                 
  000140787668: mov      qword ptr [rbp + 0x88], rax                 
  00014078766f: cmp      esi, dword ptr [rbp - 0x20]                 
  000140787672: je       0x14078772f                                 
  000140787678: mov      rcx, qword ptr [rbp - 0x70]                 
  00014078767c: lea      r8, [rbp - 0x78]                            
  000140787680: mov      edx, esi                                    
  000140787682: call     0x1407919f0                                   ; FUN_1407919f0 (385B)
  000140787687: mov      rdx, qword ptr [rbp - 0x70]                 
  00014078768b: lea      r9, [rbp + 0x82d0]                          
  000140787692: mov      r8d, esi                                    
  000140787695: mov      dword ptr [rbp + 0x82d0], eax               
  00014078769b: lea      rcx, [rbp + 0x238]                          
  0001407876a2: mov      dword ptr [rsp + 0x20], ebx                 
  0001407876a6: call     0x1407a0080                                   ; FUN_1407a0080 (342B)
  0001407876ab: mov      rbx, qword ptr [rbp - 0x18]                 
  0001407876af: lea      r8, [rbp + 0x88]                            
  0001407876b6: mov      edx, dword ptr [rbp + 0x82e0]               
  0001407876bc: mov      r9, rbx                                     
  0001407876bf: mov      rcx, qword ptr [rax]                        
  0001407876c2: mov      rax, qword ptr [rbp + 0xd8]                 
  0001407876c9: mov      qword ptr [rbp + 0x88], rcx                 
  0001407876d0: lea      rcx, [rip + 0x1a3f9]                          ; 0x1407a1ad0 .text+0x7a1ad0
  0001407876d7: cmp      rax, rcx                                    
  0001407876da: jne      0x1407876f1                                 
  0001407876dc: lea      rax, [rsp + 0x38]                           
  0001407876e1: mov      rcx, r14                                    
  0001407876e4: mov      qword ptr [rsp + 0x20], rax                 
  0001407876e9: call     qword ptr [rbp + 0xe8]                      
  0001407876ef: jmp      0x14078770c                                   ; FUN_140785660 (15299B)
  0001407876f1: lea      rcx, [rbp + 0xe8]                           
  0001407876f8: mov      qword ptr [rsp + 0x28], rcx                 
  0001407876fd: lea      rcx, [rsp + 0x38]                           
  000140787702: mov      qword ptr [rsp + 0x20], rcx                 
  000140787707: mov      rcx, r14                                    
  00014078770a: call     rax                                         
  00014078770c: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787710: mov      r11d, r13d                                  
  000140787713: mov      r8, qword ptr [rbp + 0x82f0]                
  00014078771a: lea      r10, [rip + 0x3bf348f]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140787721: test     al, al                                      
  000140787723: je       0x14078772f                                 
  000140787725: mov      rax, qword ptr [rbx]                        
  000140787728: mov      qword ptr [rbp + 0x88], rax                 
  00014078772f: mov      rbx, rdi                                    
  000140787732: mov      rsi, rdi                                    
  000140787735: mov      qword ptr [rbp - 0x28], rbx                 
  000140787739: mov      r14d, dword ptr [rbp + 0xc]                 
  00014078773d: nop      dword ptr [rax]                             
  000140787740: lea      eax, [r9 + 1]                               
  000140787744: cmp      eax, 3                                      
  000140787747: jbe      0x140787783                                 
  000140787749: cmp      dword ptr [rbp - 8], 1                      
  00014078774d: jne      0x140788a83                                 
  000140787753: mov      ecx, r9d                                    
  000140787756: mov      eax, dword ptr [rbp + rcx*8 - 0x58]         
  00014078775a: sub      eax, dword ptr [r8]                         
  00014078775d: movsxd   rdx, eax                                    
  000140787760: mov      eax, dword ptr [rbp + rcx*8 - 0x54]         
  000140787764: sub      eax, dword ptr [r8 + 4]                     
  000140787768: imul     rdx, rdx                                    
  00014078776c: movsxd   rcx, eax                                    
  00014078776f: imul     rcx, rcx                                    
  000140787773: add      rcx, rdx                                    
  000140787776: cmp      rcx, 0x10000000                             
  00014078777d: ja       0x140788a83                                 
  000140787783: mov      ecx, r15d                                   
  000140787786: mov      edx, r12d                                   
  000140787789: mov      r12d, r15d                                  
  00014078778c: mov      dword ptr [rbp - 0x30], edx                 
  00014078778f: lea      rax, [rcx + rcx*2]                          
  000140787793: mov      r15d, dword ptr [r10 + rax*4]               
  000140787797: test     r15d, r15d                                  
  00014078779a: jne      0x140787aea                                 
  0001407877a0: mov      eax, dword ptr [rbp + 0x88]                 
  0001407877a6: sub      eax, edi                                    
  0001407877a8: movsxd   r8, eax                                     
  0001407877ab: mov      eax, dword ptr [rbp + 0x8c]                 
  0001407877b1: sub      eax, r14d                                   
  0001407877b4: movsxd   r10, eax                                    
  0001407877b7: mov      rax, rsi                                    
  0001407877ba: shr      rax, 0x20                                   
  0001407877be: sub      eax, r14d                                   
  0001407877c1: movsxd   rcx, eax                                    
  0001407877c4: mov      eax, esi                                    
  0001407877c6: sub      eax, edi                                    
  0001407877c8: movsxd   rdx, eax                                    
  0001407877cb: imul     rdx, r10                                    
  0001407877cf: imul     rcx, r8                                     
  0001407877d3: sub      rdx, rcx                                    
  0001407877d6: mov      rax, rdx                                    
  0001407877d9: shr      rax, 0x20                                   
  0001407877dd: test     eax, eax                                    
  0001407877df: jne      0x1407877e8                                 
  0001407877e1: test     edx, edx                                    
  0001407877e3: setne    al                                          
  0001407877e6: test     eax, eax                                    
  0001407877e8: jns      0x14078794d                                 
  0001407877ee: lea      eax, [r9 - 1]                               
  0001407877f2: mov      qword ptr [rbp + 8], rsi                    
  0001407877f6: mov      edx, eax                                    
  0001407877f8: xor      r8d, r8d                                    
  0001407877fb: mov      eax, dword ptr [rbp + rax*8 - 0x4c]         
  0001407877ff: mov      rcx, rsi                                    
  000140787802: shr      rcx, 0x20                                   
  000140787806: mov      rdi, rsi                                    
  000140787809: sub      eax, ecx                                    
  00014078780b: mov      r15d, r11d                                  
  00014078780e: movsxd   rcx, eax                                    
  000140787811: mov      r13d, r8d                                   
  000140787814: mov      eax, dword ptr [rbp + rdx*8 - 0x50]         
  000140787818: sub      eax, esi                                    
  00014078781a: movsxd   rdx, eax                                    
  00014078781d: mov      eax, dword ptr [rsp + 0x3c]                 
  000140787821: imul     rdx, rdx                                    
  000140787825: imul     rcx, rcx                                    
  000140787829: shl      eax, 0x10                                   
  00014078782c: add      rdx, rcx                                    
  00014078782f: cmp      rdx, rax                                    
  000140787832: jb       0x140787902                                 
  000140787838: mov      rbx, qword ptr [rbp + 0x82e8]               
  00014078783f: lea      r9, [rbp + 0x150]                           
  000140787846: mov      qword ptr [rbp + 0x150], r8                 
  00014078784d: lea      rdx, [rbp + 8]                              
  000140787851: mov      r8d, dword ptr [rsp + 0x38]                 
  000140787856: mov      rcx, rbx                                    
  000140787859: add      r8d, 0x200                                  
  000140787860: call     0x140792170                                   ; FUN_140792170 (304B)
  000140787865: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787869: cmp      r9d, 1                                      
  00014078786d: jbe      0x1407878df                                 
  00014078786f: mov      edx, dword ptr [rbp + 0x82e0]               
  000140787875: lea      rax, [rsp + 0x38]                           
  00014078787a: lea      r9, [rbp + 0x150]                           
  000140787881: mov      qword ptr [rsp + 0x20], rax                 
  000140787886: lea      r8, [rbp - 0x50]                            
  00014078788a: mov      rcx, rbx                                    
  00014078788d: call     0x14079ccc0                                   ; FUN_14079ccc0 (10274B)
  000140787892: test     al, al                                      
  000140787894: je       0x1407878db                                 
  000140787896: mov      r9d, dword ptr [rbp - 0x58]                 
  00014078789a: cmp      r9d, 1                                      
  00014078789e: jae      0x140787918                                 
  0001407878a0: mov      eax, 1                                      
  0001407878a5: sub      eax, r9d                                    
  0001407878a8: je       0x1407878df                                 
  0001407878aa: mov      ecx, r9d                                    
  0001407878ad: add      r9d, eax                                    
  0001407878b0: mov      dword ptr [rbp - 0x58], r9d                 
  0001407878b4: mov      edx, ecx                                    
  0001407878b6: cmp      ecx, r9d                                    
  0001407878b9: jae      0x1407878df                                 
  0001407878bb: sub      r9d, ecx                                    
  0001407878be: lea      rcx, [rbp - 0x50]                           
  0001407878c2: cmp      eax, r9d                                    
  0001407878c5: lea      rcx, [rcx + rdx*8]                          
  0001407878c9: cmovb    r9d, eax                                    
  0001407878cd: xor      edx, edx                                    
  0001407878cf: mov      r8d, r9d                                    
  0001407878d2: shl      r8, 3                                       
  0001407878d6: call     0x141bc2b40                                   ; FUN_141bc2b40 (400B)
  0001407878db: mov      r9d, dword ptr [rbp - 0x58]                 
  0001407878df: mov      r11d, dword ptr [rsp + 0x30]                
  0001407878e4: lea      eax, [r9 + 1]                               
  0001407878e8: cmp      eax, 3                                      
  0001407878eb: ja       0x140787902                                 
  0001407878ed: mov      dword ptr [rbp - 0x58], eax                 
  0001407878f0: mov      ecx, eax                                    
  0001407878f2: mov      rax, qword ptr [rbp + 0x150]                
  0001407878f9: mov      qword ptr [rbp + rcx*8 - 0x58], rax         
  0001407878fe: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787902: mov      r8, qword ptr [rbp + 0x82f0]                
  000140787909: lea      r10, [rip + 0x3bf32a0]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140787910: mov      rbx, rsi                                    
  000140787913: jmp      0x140787735                                   ; FUN_140785660 (15299B)
  000140787918: jbe      0x1407878df                                 
  00014078791a: lea      ebx, [r9 - 1]                               
  00014078791e: mov      eax, r9d                                    
  000140787921: sub      eax, ebx                                    
  000140787923: sub      eax, 1                                      
  000140787926: je       0x140787944                                 
  000140787928: mov      r8d, eax                                    
  00014078792b: lea      rdx, [rbp - 0x48]                           
  00014078792f: shl      r8, 3                                       
  000140787933: lea      rdx, [rdx + rbx*8]                          
  000140787937: lea      rcx, [rbp - 0x48]                           
  00014078793b: call     0x14012fb50                                 
  000140787940: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787944: sub      r9d, ebx                                    
  000140787947: mov      dword ptr [rbp - 0x58], r9d                 
  00014078794b: jmp      0x1407878df                                   ; FUN_140785660 (15299B)
  00014078794d: mov      rax, rbx                                    
  000140787950: shr      rax, 0x20                                   
  000140787954: sub      eax, r14d                                   
  000140787957: movsxd   rcx, eax                                    
  00014078795a: mov      eax, ebx                                    
  00014078795c: sub      eax, edi                                    
  00014078795e: movsxd   rdx, eax                                    
  000140787961: imul     rdx, r10                                    
  000140787965: imul     rcx, r8                                     
  000140787969: xor      r10d, r10d                                  
  00014078796c: sub      rdx, rcx                                    
  00014078796f: mov      rax, rdx                                    
  000140787972: shr      rax, 0x20                                   
  000140787976: test     eax, eax                                    
  000140787978: jne      0x140787984                                 
  00014078797a: test     edx, edx                                    
  00014078797c: mov      eax, r10d                                   
  00014078797f: setne    al                                          
  000140787982: test     eax, eax                                    
  000140787984: jle      0x140787e20                                 
  00014078798a: lea      eax, [r9 - 1]                               
  00014078798e: mov      qword ptr [rbp + 8], rbx                    
  000140787992: mov      edx, eax                                    
  000140787994: mov      rcx, rbx                                    
  000140787997: mov      eax, dword ptr [rbp + rax*8 - 0x4c]         
  00014078799b: mov      r15d, r13d                                  
  00014078799e: shr      rcx, 0x20                                   
  0001407879a2: mov      rdi, rbx                                    
  0001407879a5: sub      eax, ecx                                    
  0001407879a7: mov      r13d, r10d                                  
  0001407879aa: movsxd   rcx, eax                                    
  0001407879ad: mov      eax, dword ptr [rbp + rdx*8 - 0x50]         
  0001407879b1: sub      eax, ebx                                    
  0001407879b3: movsxd   rdx, eax                                    
  0001407879b6: mov      eax, dword ptr [rsp + 0x3c]                 
  0001407879ba: imul     rdx, rdx                                    
  0001407879be: imul     rcx, rcx                                    
  0001407879c2: shl      eax, 0x10                                   
  0001407879c5: add      rdx, rcx                                    
  0001407879c8: cmp      rdx, rax                                    
  0001407879cb: jb       0x140787a9a                                 
  0001407879d1: mov      r8d, dword ptr [rsp + 0x38]                 
  0001407879d6: lea      r9, [rbp + 0x140]                           
  0001407879dd: mov      rsi, qword ptr [rbp + 0x82e8]               
  0001407879e4: lea      rdx, [rbp + 8]                              
  0001407879e8: add      r8d, 0x200                                  
  0001407879ef: mov      qword ptr [rbp + 0x140], 0                  
  0001407879fa: mov      rcx, rsi                                    
  0001407879fd: call     0x140792170                                   ; FUN_140792170 (304B)
  000140787a02: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787a06: cmp      r9d, 1                                      
  000140787a0a: jbe      0x140787a7c                                 
  000140787a0c: mov      edx, dword ptr [rbp + 0x82e0]               
  000140787a12: lea      rax, [rsp + 0x38]                           
  000140787a17: lea      r9, [rbp + 0x140]                           
  000140787a1e: mov      qword ptr [rsp + 0x20], rax                 
  000140787a23: lea      r8, [rbp - 0x50]                            
  000140787a27: mov      rcx, rsi                                    
  000140787a2a: call     0x14079ccc0                                   ; FUN_14079ccc0 (10274B)
  000140787a2f: test     al, al                                      
  000140787a31: je       0x140787a78                                 
  000140787a33: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787a37: cmp      r9d, 1                                      
  000140787a3b: jae      0x140787ab5                                 
  000140787a3d: mov      eax, 1                                      
  000140787a42: sub      eax, r9d                                    
  000140787a45: je       0x140787a7c                                 
  000140787a47: mov      ecx, r9d                                    
  000140787a4a: add      r9d, eax                                    
  000140787a4d: mov      dword ptr [rbp - 0x58], r9d                 
  000140787a51: mov      edx, ecx                                    
  000140787a53: cmp      ecx, r9d                                    
  000140787a56: jae      0x140787a7c                                 
  000140787a58: sub      r9d, ecx                                    
  000140787a5b: lea      rcx, [rbp - 0x50]                           
  000140787a5f: cmp      eax, r9d                                    
  000140787a62: lea      rcx, [rcx + rdx*8]                          
  000140787a66: cmovb    r9d, eax                                    
  000140787a6a: xor      edx, edx                                    
  000140787a6c: mov      r8d, r9d                                    
  000140787a6f: shl      r8, 3                                       
  000140787a73: call     0x141bc2b40                                   ; FUN_141bc2b40 (400B)
  000140787a78: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787a7c: lea      eax, [r9 + 1]                               
  000140787a80: cmp      eax, 3                                      
  000140787a83: ja       0x140787a9a                                 
  000140787a85: mov      dword ptr [rbp - 0x58], eax                 
  000140787a88: mov      ecx, eax                                    
  000140787a8a: mov      rax, qword ptr [rbp + 0x140]                
  000140787a91: mov      qword ptr [rbp + rcx*8 - 0x58], rax         
  000140787a96: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787a9a: mov      r11d, dword ptr [rsp + 0x30]                
  000140787a9f: lea      r10, [rip + 0x3bf310a]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140787aa6: mov      r8, qword ptr [rbp + 0x82f0]                
  000140787aad: mov      rsi, rbx                                    
  000140787ab0: jmp      0x140787739                                   ; FUN_140785660 (15299B)
  000140787ab5: jbe      0x140787a7c                                 
  000140787ab7: lea      esi, [r9 - 1]                               
  000140787abb: mov      eax, r9d                                    
  000140787abe: sub      eax, esi                                    
  000140787ac0: sub      eax, 1                                      
  000140787ac3: je       0x140787ae1                                 
  000140787ac5: mov      r8d, eax                                    
  000140787ac8: lea      rdx, [rbp - 0x48]                           
  000140787acc: shl      r8, 3                                       
  000140787ad0: lea      rdx, [rdx + rsi*8]                          
  000140787ad4: lea      rcx, [rbp - 0x48]                           
  000140787ad8: call     0x14012fb50                                 
  000140787add: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787ae1: sub      r9d, esi                                    
  000140787ae4: mov      dword ptr [rbp - 0x58], r9d                 
  000140787ae8: jmp      0x140787a7c                                   ; FUN_140785660 (15299B)
  000140787aea: mov      r11, qword ptr [rbp - 0x70]                 
  000140787aee: test     r12d, r12d                                  
  000140787af1: je       0x140787b56                                 
  000140787af3: add      rcx, 0x2001                                 
  000140787afa: shl      rcx, 4                                      
  000140787afe: add      rcx, r11                                    
  000140787b01: movzx    eax, word ptr [rcx + 2]                     
  000140787b05: movzx    r10d, byte ptr [rcx + 0xc]                  
  000140787b0a: mov      byte ptr [rbp + 0x82d0], r10b               
  000140787b11: cmp      eax, r15d                                   
  000140787b14: jne      0x140787b29                                 
  000140787b16: mov      r8d, dword ptr [rcx + 4]                    
  000140787b1a: mov      r9d, dword ptr [rcx + 8]                    
  000140787b1e: mov      dword ptr [rbp - 0x74], r8d                 
  000140787b22: mov      dword ptr [rsp + 0x48], r9d                 
  000140787b27: jmp      0x140787b67                                   ; FUN_140785660 (15299B)
  000140787b29: movzx    eax, word ptr [rcx + 6]                     
  000140787b2d: cmp      eax, r15d                                   
  000140787b30: jne      0x140787b44                                 
  000140787b32: mov      r8d, dword ptr [rcx + 8]                    
  000140787b36: mov      r9d, dword ptr [rcx]                        
  000140787b39: mov      dword ptr [rbp - 0x74], r8d                 
  000140787b3d: mov      dword ptr [rsp + 0x48], r9d                 
  000140787b42: jmp      0x140787b67                                   ; FUN_140785660 (15299B)
  000140787b44: mov      r8d, dword ptr [rcx]                        
  000140787b47: mov      r9d, dword ptr [rcx + 4]                    
  000140787b4b: mov      dword ptr [rbp - 0x74], r8d                 
  000140787b4f: mov      dword ptr [rsp + 0x48], r9d                 
  000140787b54: jmp      0x140787b67                                   ; FUN_140785660 (15299B)
  000140787b56: mov      r8d, dword ptr [rbp - 0x74]                 
  000140787b5a: mov      r9d, dword ptr [rsp + 0x48]                 
  000140787b5f: movzx    r10d, byte ptr [rbp + 0x82d0]               
  000140787b67: cmp      dword ptr [rbp - 8], 1                      
  000140787b6b: jne      0x140787b89                                 
  000140787b6d: movzx    eax, r10b                                   
  000140787b71: mov      r10, qword ptr [rbp + 0x82e8]               
  000140787b78: cmp      byte ptr [rax + r10 + 0x2a], 3              
  000140787b7e: jne      0x140787b89                                 
  000140787b80: cmp      edx, r12d                                   
  000140787b83: jne      0x140787f71                                 
  000140787b89: mov      eax, r8d                                    
  000140787b8c: lea      rdx, [rsp + 0x70]                           
  000140787b91: mov      r8d, dword ptr [rbp + 0x98]                 
  000140787b98: and      eax, 0x7fff                                 
  000140787b9d: mov      ecx, dword ptr [r11 + rax*4 + 0x10]         
  000140787ba2: mov      eax, ecx                                    
  000140787ba4: and      eax, 0xfff                                  
  000140787ba9: shr      ecx, 0xc                                    
  000140787bac: shl      eax, 8                                      
  000140787baf: and      ecx, 0xfff                                  
  000140787bb5: mov      dword ptr [rbp - 0x80], eax                 
  000140787bb8: shl      ecx, 8                                      
  000140787bbb: mov      dword ptr [rbp - 0x7c], ecx                 
  000140787bbe: mov      rax, qword ptr [rbp - 0x80]                 
  000140787bc2: mov      qword ptr [rsp + 0x60], rax                 
  000140787bc7: mov      eax, r9d                                    
  000140787bca: and      eax, 0x7fff                                 
  000140787bcf: mov      ecx, dword ptr [r11 + rax*4 + 0x10]         
  000140787bd4: mov      eax, ecx                                    
  000140787bd6: shr      ecx, 0xc                                    
  000140787bd9: and      eax, 0xfff                                  
  000140787bde: and      ecx, 0xfff                                  
  000140787be4: shl      eax, 8                                      
  000140787be7: shl      ecx, 8                                      
  000140787bea: mov      dword ptr [rbp + 0x34], ecx                 
  000140787bed: lea      rcx, [rsp + 0x60]                           
  000140787bf2: mov      dword ptr [rbp + 0x30], eax                 
  000140787bf5: mov      rax, qword ptr [rbp + 0x30]                 
  000140787bf9: mov      qword ptr [rsp + 0x70], rax                 
  000140787bfe: call     0x1407978e0                                   ; FUN_1407978e0 (187B)
  000140787c03: test     r13d, r13d                                  
  000140787c06: jne      0x140787c38                                 
  000140787c08: mov      rbx, qword ptr [rsp + 0x60]                 
  000140787c0d: mov      r13d, r15d                                  
  000140787c10: mov      rsi, qword ptr [rsp + 0x70]                 
  000140787c15: mov      qword ptr [rbp - 0x28], rbx                 
  000140787c19: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787c1d: lea      r10, [rip + 0x3bf2f8c]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140787c24: mov      r8, qword ptr [rbp + 0x82f0]                
  000140787c2b: mov      r11d, r15d                                  
  000140787c2e: mov      dword ptr [rsp + 0x30], r15d                
  000140787c33: jmp      0x140787740                                   ; FUN_140785660 (15299B)
  000140787c38: mov      rax, rsi                                    
  000140787c3b: shr      rax, 0x20                                   
  000140787c3f: sub      eax, r14d                                   
  000140787c42: movsxd   r9, eax                                     
  000140787c45: mov      rax, qword ptr [rsp + 0x60]                 
  000140787c4a: mov      ecx, eax                                    
  000140787c4c: mov      qword ptr [rbp + 0x168], r9                 
  000140787c53: sub      ecx, edi                                    
  000140787c55: movsxd   r8, ecx                                     
  000140787c58: mov      ecx, esi                                    
  000140787c5a: sub      ecx, edi                                    
  000140787c5c: mov      qword ptr [rbp + 0xc0], r8                  
  000140787c63: movsxd   r11, ecx                                    
  000140787c66: mov      ecx, dword ptr [rsp + 0x64]                 
  000140787c6a: sub      ecx, r14d                                   
  000140787c6d: mov      qword ptr [rbp + 0xa8], r11                 
  000140787c74: movsxd   r10, ecx                                    
  000140787c77: mov      rcx, r8                                     
  000140787c7a: imul     rcx, r9                                     
  000140787c7e: mov      rdx, r10                                    
  000140787c81: imul     rdx, r11                                    
  000140787c85: sub      rdx, rcx                                    
  000140787c88: mov      rcx, rdx                                    
  000140787c8b: shr      rcx, 0x20                                   
  000140787c8f: test     ecx, ecx                                    
  000140787c91: jne      0x140787c9a                                 
  000140787c93: test     edx, edx                                    
  000140787c95: setne    cl                                          
  000140787c98: test     ecx, ecx                                    
  000140787c9a: jns      0x140787cec                                 
  000140787c9c: mov      edx, dword ptr [rbp + 0x82e0]               
  000140787ca2: lea      rax, [rsp + 0x38]                           
  000140787ca7: mov      rcx, qword ptr [rbp + 0x82e8]               
  000140787cae: lea      r9, [rbp - 0x58]                            
  000140787cb2: mov      r15d, dword ptr [rsp + 0x30]                
  000140787cb7: lea      r8, [rbp + 8]                               
  000140787cbb: xor      r13d, r13d                                  
  000140787cbe: mov      qword ptr [rsp + 0x20], rax                 
  000140787cc3: mov      rdi, rsi                                    
  000140787cc6: mov      qword ptr [rbp + 8], rsi                    
  000140787cca: call     0x140784470                                   ; FUN_140784470 (266B)
  000140787ccf: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787cd3: lea      r10, [rip + 0x3bf2ed6]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140787cda: mov      r8, qword ptr [rbp + 0x82f0]                
  000140787ce1: mov      r11d, r15d                                  
  000140787ce4: mov      rbx, rsi                                    
  000140787ce7: jmp      0x140787735                                   ; FUN_140785660 (15299B)
  000140787cec: mov      rcx, qword ptr [rsp + 0x70]                 
  000140787cf1: mov      edx, ecx                                    
  000140787cf3: sub      edx, edi                                    
  000140787cf5: movsxd   r11, edx                                    
  000140787cf8: mov      edx, ebx                                    
  000140787cfa: sub      edx, edi                                    
  000140787cfc: mov      qword ptr [rbp + 0x170], r11                
  000140787d03: movsxd   rdx, edx                                    
  000140787d06: mov      qword ptr [rbp + 0x40], rdx                 
  000140787d0a: mov      edx, dword ptr [rsp + 0x74]                 
  000140787d0e: sub      edx, r14d                                   
  000140787d11: movsxd   r9, edx                                     
  000140787d14: mov      rdx, rbx                                    
  000140787d17: shr      rdx, 0x20                                   
  000140787d1b: sub      edx, r14d                                   
  000140787d1e: movsxd   r8, edx                                     
  000140787d21: imul     r8, r11                                     
  000140787d25: mov      r11, r9                                     
  000140787d28: imul     r11, qword ptr [rbp + 0x40]                 
  000140787d2d: sub      r11, r8                                     
  000140787d30: mov      rdx, r11                                    
  000140787d33: shr      rdx, 0x20                                   
  000140787d37: test     edx, edx                                    
  000140787d39: jne      0x140787d43                                 
  000140787d3b: test     r11d, r11d                                  
  000140787d3e: setne    dl                                          
  000140787d41: test     edx, edx                                    
  000140787d43: jle      0x140787d95                                 
  000140787d45: mov      edx, dword ptr [rbp + 0x82e0]               
  000140787d4b: lea      rax, [rsp + 0x38]                           
  000140787d50: mov      rcx, qword ptr [rbp + 0x82e8]               
  000140787d57: lea      r9, [rbp - 0x58]                            
  000140787d5b: mov      r15d, r13d                                  
  000140787d5e: mov      qword ptr [rsp + 0x20], rax                 
  000140787d63: xor      r13d, r13d                                  
  000140787d66: mov      qword ptr [rbp + 8], rbx                    
  000140787d6a: lea      r8, [rbp + 8]                               
  000140787d6e: mov      rdi, rbx                                    
  000140787d71: call     0x140784470                                   ; FUN_140784470 (266B)
  000140787d76: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787d7a: lea      r10, [rip + 0x3bf2e2f]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140787d81: mov      r11d, dword ptr [rsp + 0x30]                
  000140787d86: mov      rsi, rbx                                    
  000140787d89: mov      r8, qword ptr [rbp + 0x82f0]                
  000140787d90: jmp      0x140787739                                   ; FUN_140785660 (15299B)
  000140787d95: mov      edx, dword ptr [rbp - 0x24]                 
  000140787d98: imul     r10, qword ptr [rbp + 0x40]                 
  000140787d9d: sub      edx, r14d                                   
  000140787da0: movsxd   r8, edx                                     
  000140787da3: imul     r8, qword ptr [rbp + 0xc0]                  
  000140787dab: sub      r10, r8                                     
  000140787dae: mov      rdx, r10                                    
  000140787db1: shr      rdx, 0x20                                   
  000140787db5: test     edx, edx                                    
  000140787db7: jne      0x140787dc1                                 
  000140787db9: test     r10d, r10d                                  
  000140787dbc: setne    dl                                          
  000140787dbf: test     edx, edx                                    
  000140787dc1: jg       0x140787dcd                                 
  000140787dc3: mov      rbx, rax                                    
  000140787dc6: mov      qword ptr [rbp - 0x28], rax                 
  000140787dca: mov      r13d, r15d                                  
  000140787dcd: imul     r9, qword ptr [rbp + 0xa8]                  
  000140787dd5: mov      rax, qword ptr [rbp + 0x170]                
  000140787ddc: imul     rax, qword ptr [rbp + 0x168]                
  000140787de4: sub      r9, rax                                     
  000140787de7: mov      rax, r9                                     
  000140787dea: shr      rax, 0x20                                   
  000140787dee: test     eax, eax                                    
  000140787df0: jne      0x140787dfa                                 
  000140787df2: test     r9d, r9d                                    
  000140787df5: setne    al                                          
  000140787df8: test     eax, eax                                    
  000140787dfa: jns      0x140787e18                                 
  000140787dfc: mov      r11d, dword ptr [rsp + 0x30]                
  000140787e01: lea      r10, [rip + 0x3bf2da8]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140787e08: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787e0c: mov      r8, qword ptr [rbp + 0x82f0]                
  000140787e13: jmp      0x140787740                                   ; FUN_140785660 (15299B)
  000140787e18: mov      rsi, rcx                                    
  000140787e1b: jmp      0x140787c19                                   ; FUN_140785660 (15299B)
  000140787e20: mov      rsi, qword ptr [rbp - 0x18]                 
  000140787e24: mov      rcx, qword ptr [rbp + 0x88]                 
  000140787e2b: mov      eax, dword ptr [rbp + 0x8c]                 
  000140787e31: mov      edx, ecx                                    
  000140787e33: mov      r8d, eax                                    
  000140787e36: xor      r8d, dword ptr [rsi + 4]                    
  000140787e3a: xor      edx, dword ptr [rsi]                        
  000140787e3c: or       r8d, edx                                    
  000140787e3f: je       0x140787fa6                                 
  000140787e45: lea      edx, [r9 - 1]                               
  000140787e49: mov      r8d, edx                                    
  000140787e4c: mov      edx, dword ptr [rbp + rdx*8 - 0x4c]         
  000140787e50: sub      edx, eax                                    
  000140787e52: movsxd   r9, edx                                     
  000140787e55: mov      eax, dword ptr [rbp + r8*8 - 0x50]          
  000140787e5a: sub      eax, ecx                                    
  000140787e5c: movsxd   rcx, eax                                    
  000140787e5f: mov      eax, dword ptr [rsp + 0x3c]                 
  000140787e63: imul     rcx, rcx                                    
  000140787e67: imul     r9, r9                                      
  000140787e6b: shl      eax, 0x10                                   
  000140787e6e: add      rcx, r9                                     
  000140787e71: cmp      rcx, rax                                    
  000140787e74: jb       0x140787fa6                                 
  000140787e7a: mov      r8d, dword ptr [rsp + 0x38]                 
  000140787e7f: lea      r9, [rbp + 0x148]                           
  000140787e86: mov      rbx, qword ptr [rbp + 0x82e8]               
  000140787e8d: lea      rdx, [rbp + 0x88]                           
  000140787e94: add      r8d, 0x200                                  
  000140787e9b: mov      qword ptr [rbp + 0x148], 0                  
  000140787ea6: mov      rcx, rbx                                    
  000140787ea9: call     0x140792170                                   ; FUN_140792170 (304B)
  000140787eae: mov      eax, dword ptr [rbp - 0x58]                 
  000140787eb1: cmp      eax, 1                                      
  000140787eb4: jbe      0x140787f20                                 
  000140787eb6: mov      edx, dword ptr [rbp + 0x82e0]               
  000140787ebc: lea      rax, [rsp + 0x38]                           
  000140787ec1: lea      r9, [rbp + 0x148]                           
  000140787ec8: mov      qword ptr [rsp + 0x20], rax                 
  000140787ecd: lea      r8, [rbp - 0x50]                            
  000140787ed1: mov      rcx, rbx                                    
  000140787ed4: call     0x14079ccc0                                   ; FUN_14079ccc0 (10274B)
  000140787ed9: test     al, al                                      
  000140787edb: je       0x140787f1d                                 
  000140787edd: mov      eax, dword ptr [rbp - 0x58]                 
  000140787ee0: cmp      eax, 1                                      
  000140787ee3: jae      0x140787f41                                 
  000140787ee5: mov      r8d, 1                                      
  000140787eeb: sub      r8d, eax                                    
  000140787eee: je       0x140787f20                                 
  000140787ef0: mov      ecx, eax                                    
  000140787ef2: add      eax, r8d                                    
  000140787ef5: mov      dword ptr [rbp - 0x58], eax                 
  000140787ef8: mov      edx, ecx                                    
  000140787efa: cmp      ecx, eax                                    
  000140787efc: jae      0x140787f20                                 
  000140787efe: sub      eax, ecx                                    
  000140787f00: lea      rcx, [rbp - 0x50]                           
  000140787f04: cmp      r8d, eax                                    
  000140787f07: lea      rcx, [rcx + rdx*8]                          
  000140787f0b: cmovb    eax, r8d                                    
  000140787f0f: xor      edx, edx                                    
  000140787f11: mov      r8d, eax                                    
  000140787f14: shl      r8, 3                                       
  000140787f18: call     0x141bc2b40                                   ; FUN_141bc2b40 (400B)
  000140787f1d: mov      eax, dword ptr [rbp - 0x58]                 
  000140787f20: mov      r10, qword ptr [rbp + 0x82e8]               
  000140787f27: inc      eax                                         
  000140787f29: cmp      eax, 3                                      
  000140787f2c: ja       0x140787f7e                                 
  000140787f2e: mov      ecx, eax                                    
  000140787f30: mov      dword ptr [rbp - 0x58], eax                 
  000140787f33: mov      rax, qword ptr [rbp + 0x148]                
  000140787f3a: mov      qword ptr [rbp + rcx*8 - 0x58], rax         
  000140787f3f: jmp      0x140787f7e                                   ; FUN_140785660 (15299B)
  000140787f41: jbe      0x140787f20                                 
  000140787f43: lea      ebx, [rax - 1]                              
  000140787f46: mov      ecx, eax                                    
  000140787f48: sub      ecx, ebx                                    
  000140787f4a: sub      ecx, 1                                      
  000140787f4d: je       0x140787f6a                                 
  000140787f4f: mov      r8d, ecx                                    
  000140787f52: lea      rdx, [rbp - 0x48]                           
  000140787f56: shl      r8, 3                                       
  000140787f5a: lea      rdx, [rdx + rbx*8]                          
  000140787f5e: lea      rcx, [rbp - 0x48]                           
  000140787f62: call     0x14012fb50                                 
  000140787f67: mov      eax, dword ptr [rbp - 0x58]                 
  000140787f6a: sub      eax, ebx                                    
  000140787f6c: mov      dword ptr [rbp - 0x58], eax                 
  000140787f6f: jmp      0x140787f20                                   ; FUN_140785660 (15299B)
  000140787f71: cmp      r12d, dword ptr [rbp + 0x82d8]              
  000140787f78: jne      0x140787faf                                 
  000140787f7a: mov      rsi, qword ptr [rbp - 0x18]                 
  000140787f7e: mov      edx, dword ptr [rbp + 0x82e0]               
  000140787f84: lea      rax, [rsp + 0x38]                           
  000140787f89: lea      r9, [rbp - 0x58]                            
  000140787f8d: mov      qword ptr [rsp + 0x20], rax                 
  000140787f92: mov      r8, rsi                                     
  000140787f95: mov      rcx, r10                                    
  000140787f98: call     0x140784470                                   ; FUN_140784470 (266B)
  000140787f9d: mov      r9d, dword ptr [rbp - 0x58]                 
  000140787fa1: jmp      0x140788a87                                   ; FUN_140785660 (15299B)
  000140787fa6: mov      r10, qword ptr [rbp + 0x82e8]               
  000140787fad: jmp      0x140787f7e                                   ; FUN_140785660 (15299B)
  000140787faf: test     edx, edx                                    
  000140787fb1: je       0x140787fec                                 
  000140787fb3: lea      rcx, [rdx + 0x2001]                         
  000140787fba: shl      rcx, 4                                      
  000140787fbe: add      rcx, r11                                    
  000140787fc1: movzx    eax, word ptr [rcx + 2]                     
  000140787fc5: cmp      eax, r12d                                   
  000140787fc8: jne      0x140787fd3                                 
  000140787fca: mov      edx, dword ptr [rcx + 4]                    
  000140787fcd: mov      r8d, dword ptr [rcx + 8]                    
  000140787fd1: jmp      0x140787ff4                                   ; FUN_140785660 (15299B)
  000140787fd3: movzx    eax, word ptr [rcx + 6]                     
  000140787fd7: cmp      eax, r12d                                   
  000140787fda: jne      0x140787fe4                                 
  000140787fdc: mov      edx, dword ptr [rcx + 8]                    
  000140787fdf: mov      r8d, dword ptr [rcx]                        
  000140787fe2: jmp      0x140787ff4                                   ; FUN_140785660 (15299B)
  000140787fe4: mov      edx, dword ptr [rcx]                        
  000140787fe6: mov      r8d, dword ptr [rcx + 4]                    
  000140787fea: jmp      0x140787ff4                                   ; FUN_140785660 (15299B)
  000140787fec: mov      edx, dword ptr [rbp - 0x74]                 
  000140787fef: mov      r8d, dword ptr [rsp + 0x48]                 
  000140787ff4: mov      eax, edx                                    
  000140787ff6: lea      rsi, [rip + 0x3bf2bb3]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140787ffd: and      eax, 0x7fff                                 
  000140788002: mov      ebx, dword ptr [r11 + rax*4 + 0x10]         
  000140788007: mov      eax, r8d                                    
  00014078800a: and      eax, 0x7fff                                 
  00014078800f: mov      dword ptr [rbp - 0x64], ebx                 
  000140788012: mov      edi, dword ptr [r11 + rax*4 + 0x10]         
  000140788017: mov      dword ptr [rbp + 0x82f0], edi               
  00014078801d: nop      dword ptr [rax]                             
  000140788020: mov      ecx, r15d                                   
  000140788023: mov      r9d, r12d                                   
  000140788026: mov      r12d, r15d                                  
  000140788029: lea      rax, [rcx + rcx*2]                          
  00014078802d: mov      r15d, dword ptr [rsi + rax*4]               
  000140788031: test     r15d, r15d                                  
  000140788034: je       0x14078804a                                 
  000140788036: add      rcx, rcx                                    
  000140788039: movzx    eax, byte ptr [r11 + rcx*8 + 0x2001c]       
  000140788042: cmp      byte ptr [rax + r10 + 0x2a], 3              
  000140788048: je       0x140788020                                 
  00014078804a: test     r9d, r9d                                    
  00014078804d: je       0x140788086                                 
  00014078804f: lea      rcx, [r9 + 0x2001]                          
  000140788056: shl      rcx, 4                                      
  00014078805a: add      rcx, r11                                    
  00014078805d: movzx    eax, word ptr [rcx + 2]                     
  000140788061: cmp      eax, r12d                                   
  000140788064: jne      0x14078806f                                 
  000140788066: mov      edx, dword ptr [rcx + 4]                    
  000140788069: mov      r8d, dword ptr [rcx + 8]                    
  00014078806d: jmp      0x140788086                                   ; FUN_140785660 (15299B)
  00014078806f: movzx    eax, word ptr [rcx + 6]                     
  000140788073: cmp      eax, r12d                                   
  000140788076: jne      0x140788080                                 
  000140788078: mov      edx, dword ptr [rcx + 8]                    
  00014078807b: mov      r8d, dword ptr [rcx]                        
  00014078807e: jmp      0x140788086                                   ; FUN_140785660 (15299B)
  000140788080: mov      edx, dword ptr [rcx]                        
  000140788082: mov      r8d, dword ptr [rcx + 4]                    
  000140788086: mov      eax, edx                                    
  000140788088: and      eax, 0x7fff                                 
  00014078808d: mov      ecx, dword ptr [r11 + rax*4 + 0x10]         
  000140788092: mov      eax, r8d                                    
  000140788095: and      eax, 0x7fff                                 
  00014078809a: mov      dword ptr [rbp + 4], ecx                    
  00014078809d: mov      edx, dword ptr [r11 + rax*4 + 0x10]         
  0001407880a2: mov      eax, dword ptr [rsp + 0x40]                 
  0001407880a6: mov      dword ptr [rbp], edx                        
  0001407880a9: lea      esi, [rax + rax]                            
  0001407880ac: call     0x140797e20                                 
  0001407880b1: lea      r9, [rbp + 0x82d0]                          
  0001407880b8: mov      dword ptr [rbp + 0x82d0], eax               
  0001407880be: lea      r8, [rbp + 0x82f0]                          
  0001407880c5: mov      ecx, esi                                    
  0001407880c7: lea      rdx, [rbp - 0x64]                           
  0001407880cb: call     0x140791b80                                   ; FUN_140791b80 (313B)
  0001407880d0: mov      r14d, dword ptr [rbp - 0x30]                
  0001407880d4: lea      r9, [rbp + 0x82d0]                          
  0001407880db: mov      r13, qword ptr [rbp - 0x70]                 
  0001407880df: lea      rcx, [rsp + 0x60]                           
  0001407880e4: mov      dword ptr [rbp + 0x82d0], eax               
  0001407880ea: mov      r8d, r14d                                   
  0001407880ed: mov      eax, dword ptr [rsp + 0x38]                 
  0001407880f1: mov      rdx, r13                                    
  0001407880f4: mov      dword ptr [rsp + 0x20], eax                 
  0001407880f8: call     0x1407a0080                                   ; FUN_1407a0080 (342B)
  0001407880fd: mov      edx, edi                                    
  0001407880ff: mov      ecx, ebx                                    
  000140788101: call     0x140797e20                                 
  000140788106: lea      r9, [rbp + 0x82d0]                          
  00014078810d: mov      dword ptr [rbp + 0x82d0], eax               
  000140788113: lea      r8, [rbp]                                   
  000140788117: mov      ecx, esi                                    
  000140788119: lea      rdx, [rbp + 4]                              
  00014078811d: call     0x140791b80                                   ; FUN_140791b80 (313B)
  000140788122: mov      dword ptr [rbp + 0x82d0], eax               
  000140788128: lea      r9, [rbp + 0x82d0]                          
  00014078812f: mov      eax, dword ptr [rsp + 0x38]                 
  000140788133: lea      rcx, [rbp + 0x58]                           
  000140788137: mov      r8d, r12d                                   
  00014078813a: mov      dword ptr [rsp + 0x20], eax                 
  00014078813e: mov      rdx, r13                                    
  000140788141: call     0x1407a0080                                   ; FUN_1407a0080 (342B)
  000140788146: mov      rbx, qword ptr [rbp + 0x82e8]               
  00014078814d: lea      rax, [rsp + 0x38]                           
  000140788152: mov      edi, dword ptr [rbp + 0x82e0]               
  000140788158: lea      r9, [rbp - 0x58]                            
  00014078815c: mov      rcx, rbx                                    
  00014078815f: mov      qword ptr [rsp + 0x20], rax                 
  000140788164: lea      r8, [rsp + 0x60]                            
  000140788169: mov      edx, edi                                    
  00014078816b: call     0x140784470                                   ; FUN_140784470 (266B)
  000140788170: test     r15d, r15d                                  
  000140788173: jne      0x1407881aa                                 
  000140788175: mov      eax, dword ptr [rbp - 0x58]                 
  000140788178: lea      r8, [rbp - 0x50]                            
  00014078817c: mov      rsi, qword ptr [rbp - 0x18]                 
  000140788180: dec      eax                                         
  000140788182: mov      r9, rsi                                     
  000140788185: mov      edx, edi                                    
  000140788187: mov      rcx, rbx                                    
  00014078818a: lea      r8, [r8 + rax*8]                            
  00014078818e: lea      rax, [rsp + 0x38]                           
  000140788193: mov      qword ptr [rsp + 0x20], rax                 
  000140788198: call     0x14079ccc0                                   ; FUN_14079ccc0 (10274B)
  00014078819d: test     al, al                                      
  00014078819f: je       0x1407881aa                                 
  0001407881a1: mov      r9d, dword ptr [rbp - 0x58]                 
  0001407881a5: jmp      0x140788a87                                   ; FUN_140785660 (15299B)
  0001407881aa: mov      rcx, qword ptr [rbp + 0x82e8]               
  0001407881b1: lea      r9, [rbp + 0x58]                            
  0001407881b5: lea      rdx, [rbp + 0x98]                           
  0001407881bc: movzx    eax, byte ptr [rcx + 0x51]                  
  0001407881c0: mov      byte ptr [rcx + 0x51], 2                    
  0001407881c4: mov      r8d, dword ptr [rsp + 0x38]                 
  0001407881c9: mov      byte ptr [rbp + 0x82f0], al                 
  0001407881cf: mov      rax, qword ptr [rbp + 0x58]                 
  0001407881d3: mov      qword ptr [rbp + 0x98], rax                 
  0001407881da: call     0x140792170                                   ; FUN_140792170 (304B)
  0001407881df: test     r15d, r15d                                  
  0001407881e2: je       0x140788a4e                                 
  0001407881e8: mov      rdx, qword ptr [rbp + 0x82e8]               
  0001407881ef: mov      rax, r14                                    
  0001407881f2: add      rax, rax                                    
  0001407881f5: movzx    eax, byte ptr [r13 + rax*8 + 0x2001c]       
  0001407881fe: cmp      byte ptr [rax + rdx + 0x2a], 3              
  000140788203: je       0x140788a4e                                 
  000140788209: mov      rax, qword ptr [rip + 0x3b20180]              ; 0x1442a8390 DAT_1442a8390 (.bss)
  000140788210: mov      rcx, qword ptr [rbp + 0x90]                 
  000140788217: mov      rdi, qword ptr [rsp + 0x60]                 
  00014078821c: mov      r9d, dword ptr [rsp + 0x64]                 
  000140788221: mov      qword ptr [rbp + 0xc0], rax                 
  000140788228: and      byte ptr [rax + rcx + 4], 0xfe              
  00014078822d: mov      ecx, r9d                                    
  000140788230: mov      r15, qword ptr [rdx + 0x58]                 
  000140788234: mov      edx, edi                                    
  000140788236: mov      rax, qword ptr [rbp + 0x58]                 
  00014078823a: mov      r8d, dword ptr [rbp + 0x5c]                 
  00014078823e: xor      edx, eax                                    
  000140788240: xor      ecx, r8d                                    
  000140788243: or       edx, ecx                                    
  000140788245: je       0x140788a4e                                 
  00014078824b: sar      r8d, 8                                      
  00014078824f: lea      rdx, [rsp + 0x60]                           
  000140788254: and      r8d, 0xfff                                  
  00014078825b: sar      eax, 8                                      
  00014078825e: mov      ebx, r9d                                    
  000140788261: shl      r8d, 0xc                                    
  000140788265: sar      ebx, 8                                      
  000140788268: mov      ecx, edi                                    
  00014078826a: sar      ecx, 8                                      
  00014078826d: and      ebx, 0xfff                                  
  000140788273: and      ecx, 0xfff                                  
  000140788279: shl      ebx, 0xc                                    
  00014078827c: or       ebx, ecx                                    
  00014078827e: and      eax, 0xfff                                  
  000140788283: or       r8d, eax                                    
  000140788286: mov      dword ptr [rbp + 0x48], ebx                 
  000140788289: mov      rcx, r15                                    
  00014078828c: mov      dword ptr [rbp + 0x50], r8d                 
  000140788290: xor      esi, esi                                    
  000140788292: call     0x1407971d0                                   ; FUN_1407971d0 (226B)
  000140788297: mov      edx, eax                                    
  000140788299: lea      rcx, [rsp + 0x50]                           
  00014078829e: add      rdx, 0x2001                                 
  0001407882a5: mov      r12d, eax                                   
  0001407882a8: shl      rdx, 4                                      
  0001407882ac: add      rdx, r15                                    
  0001407882af: call     0x14078d710                                 
  0001407882b4: mov      rcx, qword ptr [rsp + 0x50]                 
  0001407882b9: mov      r9d, dword ptr [rbp + 0x5c]                 
  0001407882bd: and      ecx, 0x7fff                                 
  0001407882c3: mov      r13d, dword ptr [r15 + rcx*4 + 0x10]        
  0001407882c8: mov      r14d, r13d                                  
  0001407882cb: and      r14d, 0xfff                                 
  0001407882d2: shr      r13d, 0xc                                   
  0001407882d6: mov      eax, r14d                                   
  0001407882d9: mov      dword ptr [rbp + 0x82d0], r14d              
  0001407882e0: shl      eax, 8                                      
  0001407882e3: and      r13d, 0xfff                                 
  0001407882ea: mov      r10d, eax                                   
  0001407882ed: mov      dword ptr [rbp - 0x30], eax                 
  0001407882f0: mov      eax, r13d                                   
  0001407882f3: sub      r10d, edi                                   
  0001407882f6: shl      eax, 8                                      
  0001407882f9: mov      r8d, eax                                    
  0001407882fc: mov      dword ptr [rbp - 0x64], eax                 
  0001407882ff: sub      r8d, dword ptr [rsp + 0x64]                 
  000140788304: mov      rax, qword ptr [rbp + 0x58]                 
  000140788308: mov      ecx, eax                                    
  00014078830a: movsxd   rdx, r10d                                   
  00014078830d: sub      ecx, edi                                    
  00014078830f: movsxd   r11, ecx                                    
  000140788312: mov      ecx, r9d                                    
  000140788315: sub      ecx, dword ptr [rsp + 0x64]                 
  000140788319: movsxd   rcx, ecx                                    
  00014078831c: imul     rdx, rcx                                    
  000140788320: mov      qword ptr [rbp - 0x80], rcx                 
  000140788324: movsxd   rcx, r8d                                    
  000140788327: imul     rcx, r11                                    
  00014078832b: mov      qword ptr [rbp + 0x30], r11                 
  00014078832f: sub      rdx, rcx                                    
  000140788332: mov      rcx, rdx                                    
  000140788335: shr      rcx, 0x20                                   
  000140788339: test     ecx, ecx                                    
  00014078833b: js       0x1407884db                                 
  000140788341: test     rdx, rdx                                    
  000140788344: jne      0x14078835a                                 
  000140788346: test     r8d, r8d                                    
  000140788349: jg       0x1407884db                                 
  00014078834f: jne      0x14078835a                                 
  000140788351: test     r10d, r10d                                  
  000140788354: js       0x1407884db                                 
  00014078835a: mov      rcx, qword ptr [rsp + 0x58]                 
  00014078835f: and      ecx, 0x7fff                                 
  000140788365: mov      r10d, dword ptr [r15 + rcx*4 + 0x10]        
  00014078836a: mov      r11d, r10d                                  
  00014078836d: shr      r10d, 0xc                                   
  000140788371: and      r11d, 0xfff                                 
  000140788378: and      r10d, 0xfff                                 
  00014078837f: mov      ecx, r11d                                   
  000140788382: shl      ecx, 8                                      
  000140788385: mov      edx, r10d                                   
  000140788388: shl      edx, 8                                      
  00014078838b: mov      dword ptr [rbp - 0x64], ecx                 
  00014078838e: mov      r8d, edx                                    
  000140788391: sub      r8d, dword ptr [rsp + 0x64]                 
  000140788396: sub      ecx, edi                                    
  000140788398: mov      dword ptr [rbp + 0x82d0], ecx               
  00014078839e: mov      dword ptr [rbp - 0x30], edx                 
  0001407883a1: movsxd   rdx, ecx                                    
  0001407883a4: imul     rdx, qword ptr [rbp - 0x80]                 
  0001407883a9: movsxd   rcx, r8d                                    
  0001407883ac: imul     rcx, qword ptr [rbp + 0x30]                 
  0001407883b1: sub      rdx, rcx                                    
  0001407883b4: mov      rcx, rdx                                    
  0001407883b7: shr      rcx, 0x20                                   
  0001407883bb: test     ecx, ecx                                    
  0001407883bd: js       0x14078846a                                 
  0001407883c3: test     rdx, rdx                                    
  0001407883c6: jne      0x1407883df                                 
  0001407883c8: test     r8d, r8d                                    
  0001407883cb: jg       0x14078846a                                 
  0001407883d1: jne      0x1407883df                                 
  0001407883d3: cmp      dword ptr [rbp + 0x82d0], esi               
  0001407883d9: jl       0x14078846a                                 
  0001407883df: mov      ecx, dword ptr [rsp + 0x54]                 
  0001407883e3: mov      r14d, r10d                                  
  0001407883e6: and      ecx, 0x7fff                                 
  0001407883ec: mov      edx, dword ptr [r15 + rcx*4 + 0x10]         
  0001407883f1: mov      ecx, edx                                    
  0001407883f3: and      ecx, 0xfff                                  
  0001407883f9: shr      edx, 0xc                                    
  0001407883fc: mov      r13d, ecx                                   
  0001407883ff: and      edx, 0xfff                                  
  000140788405: mov      r8d, edx                                    
  000140788408: sub      r14d, edx                                   
  00014078840b: mov      edx, ecx                                    
  00014078840d: mov      ecx, eax                                    
  00014078840f: shl      edx, 8                                      
  000140788412: sub      ecx, edx                                    
  000140788414: movsxd   rdx, ecx                                    
  000140788417: mov      ecx, r10d                                   
  00014078841a: sub      rcx, r8                                     
  00014078841d: shl      r8d, 8                                      
  000140788421: imul     rdx, rcx                                    
  000140788425: mov      ecx, r9d                                    
  000140788428: sub      ecx, r8d                                    
  00014078842b: movsxd   r8, ecx                                     
  00014078842e: mov      ecx, r11d                                   
  000140788431: sub      rcx, r13                                    
  000140788434: imul     r8, rcx                                     
  000140788438: sub      r8, rdx                                     
  00014078843b: mov      rcx, r8                                     
  00014078843e: shr      rcx, 0x20                                   
  000140788442: test     ecx, ecx                                    
  000140788444: js       0x140788a4e                                 
  00014078844a: test     r8, r8                                      
  00014078844d: jne      0x140788645                                 
  000140788453: test     r14d, r14d                                  
  000140788456: jg       0x140788a4e                                 
  00014078845c: jne      0x140788645                                 
  000140788462: cmp      r11d, r13d                                  
  000140788465: jmp      0x14078863f                                   ; FUN_140785660 (15299B)
  00014078846a: mov      ecx, r13d                                   
  00014078846d: mov      r8d, r13d                                   
  000140788470: sub      ecx, r10d                                   
  000140788473: mov      dword ptr [rbp + 0x82d0], ecx               
  000140788479: mov      ecx, r10d                                   
  00014078847c: sub      r8, rcx                                     
  00014078847f: mov      r10d, r14d                                  
  000140788482: mov      ecx, eax                                    
  000140788484: sub      ecx, dword ptr [rbp - 0x64]                 
  000140788487: movsxd   rdx, ecx                                    
  00014078848a: mov      ecx, r11d                                   
  00014078848d: sub      r10, rcx                                    
  000140788490: mov      ecx, r9d                                    
  000140788493: sub      ecx, dword ptr [rbp - 0x30]                 
  000140788496: imul     r8, rdx                                     
  00014078849a: movsxd   rdx, ecx                                    
  00014078849d: imul     r10, rdx                                    
  0001407884a1: sub      r10, r8                                     
  0001407884a4: mov      rcx, r10                                    
  0001407884a7: shr      rcx, 0x20                                   
  0001407884ab: test     ecx, ecx                                    
  0001407884ad: js       0x140788a4e                                 
  0001407884b3: test     r10, r10                                    
  0001407884b6: jne      0x1407884d1                                 
  0001407884b8: mov      ecx, dword ptr [rbp + 0x82d0]               
  0001407884be: test     ecx, ecx                                    
  0001407884c0: jg       0x140788a4e                                 
  0001407884c6: jne      0x1407884d1                                 
  0001407884c8: cmp      r14d, r11d                                  
  0001407884cb: js       0x140788a4e                                 
  0001407884d1: mov      r14d, dword ptr [rsp + 0x54]                
  0001407884d6: jmp      0x14078864a                                   ; FUN_140785660 (15299B)
  0001407884db: mov      ecx, dword ptr [rsp + 0x54]                 
  0001407884df: and      ecx, 0x7fff                                 
  0001407884e5: mov      r10d, dword ptr [r15 + rcx*4 + 0x10]        
  0001407884ea: mov      r14d, r10d                                  
  0001407884ed: and      r14d, 0xfff                                 
  0001407884f4: shr      r10d, 0xc                                   
  0001407884f8: mov      ecx, r14d                                   
  0001407884fb: and      r10d, 0xfff                                 
  000140788502: shl      ecx, 8                                      
  000140788505: mov      r11d, ecx                                   
  000140788508: mov      dword ptr [rbp + 4], ecx                    
  00014078850b: mov      ecx, r10d                                   
  00014078850e: sub      r11d, edi                                   
  000140788511: shl      ecx, 8                                      
  000140788514: mov      r8d, ecx                                    
  000140788517: mov      dword ptr [rbp], ecx                        
  00014078851a: sub      r8d, dword ptr [rsp + 0x64]                 
  00014078851f: movsxd   rcx, r8d                                    
  000140788522: imul     rcx, qword ptr [rbp + 0x30]                 
  000140788527: movsxd   rdx, r11d                                   
  00014078852a: imul     rdx, qword ptr [rbp - 0x80]                 
  00014078852f: sub      rdx, rcx                                    
  000140788532: mov      rcx, rdx                                    
  000140788535: shr      rcx, 0x20                                   
  000140788539: test     ecx, ecx                                    
  00014078853b: js       0x1407885c4                                 
  000140788541: test     rdx, rdx                                    
  000140788544: jne      0x140788552                                 
  000140788546: test     r8d, r8d                                    
  000140788549: jg       0x1407885c4                                 
  00014078854b: jne      0x140788552                                 
  00014078854d: test     r11d, r11d                                  
  000140788550: js       0x1407885c4                                 
  000140788552: mov      ecx, r10d                                   
  000140788555: mov      r11d, r14d                                  
  000140788558: sub      ecx, r13d                                   
  00014078855b: mov      r8d, r10d                                   
  00014078855e: mov      dword ptr [rbp], ecx                        
  000140788561: mov      ecx, dword ptr [rbp + 0x82d0]               
  000140788567: sub      r11, rcx                                    
  00014078856a: mov      ecx, r9d                                    
  00014078856d: sub      ecx, dword ptr [rbp - 0x64]                 
  000140788570: movsxd   rdx, ecx                                    
  000140788573: mov      ecx, r13d                                   
  000140788576: sub      r8, rcx                                     
  000140788579: mov      ecx, eax                                    
  00014078857b: sub      ecx, dword ptr [rbp - 0x30]                 
  00014078857e: imul     r11, rdx                                    
  000140788582: movsxd   rdx, ecx                                    
  000140788585: imul     r8, rdx                                     
  000140788589: sub      r11, r8                                     
  00014078858c: mov      rcx, r11                                    
  00014078858f: shr      rcx, 0x20                                   
  000140788593: test     ecx, ecx                                    
  000140788595: js       0x140788a4e                                 
  00014078859b: test     r11, r11                                    
  00014078859e: jne      0x1407885ba                                 
  0001407885a0: mov      ecx, dword ptr [rbp]                        
  0001407885a3: test     ecx, ecx                                    
  0001407885a5: jg       0x140788a4e                                 
  0001407885ab: jne      0x1407885ba                                 
  0001407885ad: cmp      r14d, dword ptr [rbp + 0x82d0]              
  0001407885b4: js       0x140788a4e                                 
  0001407885ba: mov      r14d, dword ptr [rsp + 0x58]                
  0001407885bf: jmp      0x14078864a                                   ; FUN_140785660 (15299B)
  0001407885c4: mov      rcx, qword ptr [rsp + 0x58]                 
  0001407885c9: and      ecx, 0x7fff                                 
  0001407885cf: mov      edx, dword ptr [r15 + rcx*4 + 0x10]         
  0001407885d4: mov      r11d, edx                                   
  0001407885d7: and      r11d, 0xfff                                 
  0001407885de: shr      edx, 0xc                                    
  0001407885e1: and      edx, 0xfff                                  
  0001407885e7: mov      ecx, r14d                                   
  0001407885ea: mov      qword ptr [rbp - 0x80], r11                 
  0001407885ee: mov      r13d, edx                                   
  0001407885f1: sub      r11, rcx                                    
  0001407885f4: mov      r8d, edx                                    
  0001407885f7: mov      ecx, r9d                                    
  0001407885fa: sub      r13d, r10d                                  
  0001407885fd: sub      ecx, dword ptr [rbp]                        
  000140788600: movsxd   rdx, ecx                                    
  000140788603: mov      ecx, r10d                                   
  000140788606: sub      r8, rcx                                     
  000140788609: mov      ecx, eax                                    
  00014078860b: sub      ecx, dword ptr [rbp + 4]                    
  00014078860e: imul     r11, rdx                                    
  000140788612: movsxd   rdx, ecx                                    
  000140788615: imul     r8, rdx                                     
  000140788619: sub      r11, r8                                     
  00014078861c: mov      rcx, r11                                    
  00014078861f: shr      rcx, 0x20                                   
  000140788623: test     ecx, ecx                                    
  000140788625: js       0x140788a4e                                 
  00014078862b: test     r11, r11                                    
  00014078862e: jne      0x140788645                                 
  000140788630: test     r13d, r13d                                  
  000140788633: jg       0x140788a4e                                 
  000140788639: jne      0x140788645                                 
  00014078863b: sub      dword ptr [rbp - 0x80], r14d                
  00014078863f: js       0x140788a4e                                 
  000140788645: mov      r14d, dword ptr [rsp + 0x50]                
  00014078864a: movzx    r11d, byte ptr [rsp + 0x5c]                 
  000140788650: shr      r14d, 0x10                                  
  000140788654: movzx    r8d, r11b                                   
  000140788658: mov      dword ptr [rbp - 0x64], r14d                
  00014078865c: mov      dword ptr [rbp - 0x30], r14d                
  000140788660: test     r14d, r14d                                  
  000140788663: je       0x140788a4e                                 
  000140788669: mov      edx, r14d                                   
  00014078866c: add      rdx, 0x2001                                 
  000140788673: shl      rdx, 4                                      
  000140788677: add      rdx, r15                                    
  00014078867a: movzx    ecx, word ptr [rdx + 2]                     
  00014078867e: movzx    r11d, byte ptr [rdx + 0xc]                  
  000140788683: mov      byte ptr [rsp + 0x5c], r11b                 
  000140788688: cmp      ecx, r12d                                   
  00014078868b: jne      0x14078869a                                 
  00014078868d: mov      r12d, dword ptr [rdx]                       
  000140788690: mov      r14d, dword ptr [rdx + 4]                   
  000140788694: mov      r13d, dword ptr [rdx + 8]                   
  000140788698: jmp      0x1407886bb                                   ; FUN_140785660 (15299B)
  00014078869a: movzx    ecx, word ptr [rdx + 6]                     
  00014078869e: cmp      ecx, r12d                                   
  0001407886a1: jne      0x1407886b0                                 
  0001407886a3: mov      r12d, dword ptr [rdx + 4]                   
  0001407886a7: mov      r14d, dword ptr [rdx + 8]                   
  0001407886ab: mov      r13d, dword ptr [rdx]                       
  0001407886ae: jmp      0x1407886bb                                   ; FUN_140785660 (15299B)
  0001407886b0: mov      r12d, dword ptr [rdx + 8]                   
  0001407886b4: mov      r14d, dword ptr [rdx]                       
  0001407886b7: mov      r13d, dword ptr [rdx + 4]                   
  0001407886bb: mov      rcx, r8                                     
  0001407886be: mov      dword ptr [rsp + 0x58], r13d                
  0001407886c3: mov      r8, qword ptr [rbp + 0x82e8]                
  0001407886ca: mov      dword ptr [rsp + 0x50], r12d                
  0001407886cf: mov      dword ptr [rsp + 0x54], r14d                
  0001407886d4: movzx    edx, byte ptr [rcx + r8 + 0x2a]             
  0001407886da: mov      ecx, r14d                                   
  0001407886dd: and      ecx, 0x7fff                                 
  0001407886e3: mov      byte ptr [rbp + 0x82d0], dl                 
  0001407886e9: mov      qword ptr [rbp + 0x30], rcx                 
  0001407886ed: mov      edx, dword ptr [r15 + rcx*4 + 0x10]         
  0001407886f2: mov      r8d, edx                                    
  0001407886f5: mov      rcx, qword ptr [rsp + 0x58]                 
  0001407886fa: and      r8d, 0xfff                                  
  000140788701: and      ecx, 0x7fff                                 
  000140788707: shr      edx, 0xc                                    
  00014078870a: mov      qword ptr [rbp + 0x40], rcx                 
  00014078870e: and      edx, 0xfff                                  
  000140788714: mov      r9d, edx                                    
  000140788717: mov      qword ptr [rbp + 0x98], r8                  
  00014078871e: mov      r10d, r9d                                   
  000140788721: mov      edx, dword ptr [r15 + rcx*4 + 0x10]         
  000140788726: mov      ecx, edx                                    
  000140788728: and      ecx, 0xfff                                  
  00014078872e: shr      edx, 0xc                                    
  000140788731: mov      qword ptr [rbp - 0x80], rcx                 
  000140788735: and      edx, 0xfff                                  
  00014078873b: mov      r8d, edx                                    
  00014078873e: sub      r10d, edx                                   
  000140788741: mov      edx, ecx                                    
  000140788743: sub      r9, r8                                      
  000140788746: shl      r8d, 8                                      
  00014078874a: mov      ecx, eax                                    
  00014078874c: shl      edx, 8                                      
  00014078874f: sub      ecx, edx                                    
  000140788751: movsxd   rdx, ecx                                    
  000140788754: mov      ecx, dword ptr [rbp + 0x5c]                 
  000140788757: sub      ecx, r8d                                    
  00014078875a: movsxd   r8, ecx                                     
  00014078875d: imul     rdx, r9                                     
  000140788761: mov      r9, qword ptr [rbp + 0x98]                  
  000140788768: mov      rcx, r9                                     
  00014078876b: sub      rcx, qword ptr [rbp - 0x80]                 
  00014078876f: imul     r8, rcx                                     
  000140788773: sub      r8, rdx                                     
  000140788776: mov      rcx, r8                                     
  000140788779: shr      rcx, 0x20                                   
  00014078877d: test     ecx, ecx                                    
  00014078877f: js       0x140788a4e                                 
  000140788785: test     r8, r8                                      
  000140788788: jne      0x14078879f                                 
  00014078878a: test     r10d, r10d                                  
  00014078878d: jg       0x140788a4e                                 
  000140788793: jne      0x14078879f                                 
  000140788795: cmp      r9d, dword ptr [rbp - 0x80]                 
  000140788799: js       0x140788a4e                                 
  00014078879f: mov      r9, qword ptr [rbp + 0x82e8]                
  0001407887a6: movzx    ecx, byte ptr [rbp + 0x82d0]                
  0001407887ad: movzx    edx, byte ptr [r11 + r9 + 0x2a]             
  0001407887b3: cmp      cl, 1                                       
  0001407887b6: jne      0x140788875                                 
  0001407887bc: cmp      dl, 3                                       
  0001407887bf: jne      0x14078897c                                 
  0001407887c5: mov      rax, qword ptr [rbp + 0x30]                 
  0001407887c9: lea      rdx, [rbp + 0x50]                           
  0001407887cd: add      rax, 4                                      
  0001407887d1: lea      rcx, [rbp + 0x48]                           
  0001407887d5: lea      r9, [r15 + rax*4]                           
  0001407887d9: mov      rax, qword ptr [rbp + 0x40]                 
  0001407887dd: add      rax, 4                                      
  0001407887e1: lea      r8, [r15 + rax*4]                           
  0001407887e5: call     0x140796f70                                   ; FUN_140796f70 (302B)
  0001407887ea: shr      r12d, 0x10                                  
  0001407887ee: lea      rcx, [rbp + 0x208]                          
  0001407887f5: mov      r8d, r12d                                   
  0001407887f8: mov      rdx, r15                                    
  0001407887fb: mov      ebx, eax                                    
  0001407887fd: call     0x140796bd0                                   ; FUN_140796bd0 (166B)
  000140788802: mov      r8d, dword ptr [rip + 0x3a3ecaf]              ; 0x1441c74b8 DAT_1441c74b8 (.bss)
  000140788809: sub      r8d, dword ptr [rip + 0x3a3eca0]              ; 0x1441c74b0 DAT_1441c74b0 (.bss)
  000140788810: movzx    r11d, byte ptr [rsp + 0x5c]                 
  000140788816: dec      r8d                                         
  000140788819: mov      ecx, dword ptr [rax]                        
  00014078881b: mov      edx, dword ptr [rax + 4]                    
  00014078881e: sar      ecx, 0xc                                    
  000140788821: sar      edx, 0xc                                    
  000140788824: cmp      ecx, r8d                                    
  000140788827: cmovle   r8d, ecx                                    
  00014078882b: mov      ecx, dword ptr [rip + 0x3a3ec8b]              ; 0x1441c74bc DAT_1441c74bc (.bss)
  000140788831: sub      ecx, dword ptr [rip + 0x3a3ec7d]              ; 0x1441c74b4 DAT_1441c74b4 (.bss)
  000140788837: dec      ecx                                         
  000140788839: cmp      edx, ecx                                    
  00014078883b: cmovle   ecx, edx                                    
  00014078883e: xor      eax, eax                                    
  000140788840: test     ecx, ecx                                    
  000140788842: cmovns   eax, ecx                                    
  000140788845: movsxd   rcx, eax                                    
  000140788848: xor      eax, eax                                    
  00014078884a: shl      rcx, 8                                      
  00014078884e: test     r8d, r8d                                    
  000140788851: cmovns   eax, r8d                                    
  000140788855: cdqe                                                 
  000140788857: add      rcx, rax                                    
  00014078885a: lea      rax, [rip + 0x3a1ec2f]                        ; 0x1441a7490 DAT_1441a7490 (.bss)
  000140788861: movzx    esi, byte ptr [rcx + rax + 0x20030]         
  000140788869: mov      rax, qword ptr [rbp + 0x58]                 
  00014078886d: shl      esi, 0xa                                    
  000140788870: jmp      0x140788991                                   ; FUN_140785660 (15299B)
  000140788875: cmp      cl, 3                                       
  000140788878: jne      0x14078897c                                 
  00014078887e: cmp      dl, 1                                       
  000140788881: jne      0x14078897c                                 
  000140788887: cmp      r11b, 0x27                                  
  00014078888b: je       0x140788a4e                                 
  000140788891: mov      r8d, dword ptr [rbp - 0x64]                 
  000140788895: lea      rcx, [rbp + 0x210]                          
  00014078889c: mov      rdx, r15                                    
  00014078889f: call     0x140796bd0                                   ; FUN_140796bd0 (166B)
  0001407888a4: mov      r8d, dword ptr [rip + 0x3a3ec0d]              ; 0x1441c74b8 DAT_1441c74b8 (.bss)
  0001407888ab: sub      r8d, dword ptr [rip + 0x3a3ebfe]              ; 0x1441c74b0 DAT_1441c74b0 (.bss)
  0001407888b2: dec      r8d                                         
  0001407888b5: mov      ecx, dword ptr [rax]                        
  0001407888b7: mov      edx, dword ptr [rax + 4]                    
  0001407888ba: sar      ecx, 0xc                                    
  0001407888bd: sar      edx, 0xc                                    
  0001407888c0: cmp      ecx, r8d                                    
  0001407888c3: cmovle   r8d, ecx                                    
  0001407888c7: mov      ecx, dword ptr [rip + 0x3a3ebef]              ; 0x1441c74bc DAT_1441c74bc (.bss)
  0001407888cd: sub      ecx, dword ptr [rip + 0x3a3ebe1]              ; 0x1441c74b4 DAT_1441c74b4 (.bss)
  0001407888d3: dec      ecx                                         
  0001407888d5: cmp      edx, ecx                                    
  0001407888d7: cmovle   ecx, edx                                    
  0001407888da: xor      eax, eax                                    
  0001407888dc: test     ecx, ecx                                    
  0001407888de: cmovns   eax, ecx                                    
  0001407888e1: movsxd   rcx, eax                                    
  0001407888e4: xor      eax, eax                                    
  0001407888e6: shl      rcx, 8                                      
  0001407888ea: test     r8d, r8d                                    
  0001407888ed: cmovns   eax, r8d                                    
  0001407888f1: cdqe                                                 
  0001407888f3: add      rcx, rax                                    
  0001407888f6: lea      rax, [rip + 0x3a1eb93]                        ; 0x1441a7490 DAT_1441a7490 (.bss)
  0001407888fd: movzx    eax, byte ptr [rcx + rax + 0x20030]         
  000140788905: shl      eax, 0xa                                    
  000140788908: cmp      eax, esi                                    
  00014078890a: je       0x140788a4e                                 
  000140788910: mov      rax, qword ptr [rbp + 0x30]                 
  000140788914: lea      rdx, [rbp + 0x50]                           
  000140788918: add      rax, 4                                      
  00014078891c: lea      rcx, [rbp + 0x48]                           
  000140788920: lea      r9, [r15 + rax*4]                           
  000140788924: mov      rax, qword ptr [rbp + 0x40]                 
  000140788928: add      rax, 4                                      
  00014078892c: lea      r8, [r15 + rax*4]                           
  000140788930: call     0x140796f70                                   ; FUN_140796f70 (302B)
  000140788935: mov      ecx, eax                                    
  000140788937: mov      edx, ebx                                    
  000140788939: and      ecx, 0xfff                                  
  00014078893f: shr      eax, 0xc                                    
  000140788942: and      edx, 0xfff                                  
  000140788948: and      eax, 0xfff                                  
  00014078894d: sub      edx, ecx                                    
  00014078894f: mov      ecx, ebx                                    
  000140788951: shr      ecx, 0xc                                    
  000140788954: and      ecx, 0xfff                                  
  00014078895a: imul     edx, edx                                    
  00014078895d: sub      ecx, eax                                    
  00014078895f: imul     ecx, ecx                                    
  000140788962: add      ecx, edx                                    
  000140788964: cmp      ecx, 0x1900                                 
  00014078896a: ja       0x140788a4e                                 
  000140788970: mov      rax, qword ptr [rbp + 0x58]                 
  000140788974: movzx    r11d, byte ptr [rsp + 0x5c]                 
  00014078897a: jmp      0x140788991                                   ; FUN_140785660 (15299B)
  00014078897c: inc      rcx                                         
  00014078897f: add      rdx, r9                                     
  000140788982: lea      r8, [rcx + rcx*2]                           
  000140788986: cmp      byte ptr [rdx + r8*2], 0                    
  00014078898b: je       0x140788a10                                 
  000140788991: mov      rcx, qword ptr [rsp + 0x50]                 
  000140788996: and      ecx, 0x7fff                                 
  00014078899c: mov      r8d, dword ptr [r15 + rcx*4 + 0x10]         
  0001407889a1: mov      r9d, r8d                                    
  0001407889a4: shr      r8d, 0xc                                    
  0001407889a8: and      r9d, 0xfff                                  
  0001407889af: and      r8d, 0xfff                                  
  0001407889b6: shl      r9d, 8                                      
  0001407889ba: mov      ecx, eax                                    
  0001407889bc: shl      r8d, 8                                      
  0001407889c0: sub      r8d, dword ptr [rsp + 0x64]                 
  0001407889c5: sub      ecx, edi                                    
  0001407889c7: movsxd   rdx, ecx                                    
  0001407889ca: sub      r9d, edi                                    
  0001407889cd: movsxd   rcx, r8d                                    
  0001407889d0: imul     rdx, rcx                                    
  0001407889d4: mov      ecx, dword ptr [rbp + 0x5c]                 
  0001407889d7: sub      ecx, dword ptr [rsp + 0x64]                 
  0001407889db: movsxd   r10, ecx                                    
  0001407889de: movsxd   rcx, r9d                                    
  0001407889e1: imul     r10, rcx                                    
  0001407889e5: sub      r10, rdx                                    
  0001407889e8: mov      rcx, r10                                    
  0001407889eb: shr      rcx, 0x20                                   
  0001407889ef: test     ecx, ecx                                    
  0001407889f1: js       0x140788a04                                 
  0001407889f3: test     r10, r10                                    
  0001407889f6: jne      0x140788a07                                 
  0001407889f8: test     r8d, r8d                                    
  0001407889fb: jg       0x140788a04                                 
  0001407889fd: jne      0x140788a07                                 
  0001407889ff: test     r9d, r9d                                    
  000140788a02: jns      0x140788a07                                 
  000140788a04: mov      r14d, r13d                                  
  000140788a07: mov      r12d, dword ptr [rbp - 0x30]                
  000140788a0b: jmp      0x140788650                                   ; FUN_140785660 (15299B)
  000140788a10: mov      rax, qword ptr [rsp + 0x58]                 
  000140788a15: mov      rcx, qword ptr [rbp + 0xc0]                 
  000140788a1c: and      eax, 0x7fff                                 
  000140788a21: mov      rdx, qword ptr [rbp + 0x90]                 
  000140788a28: mov      eax, dword ptr [r15 + rax*4 + 0x10]         
  000140788a2d: mov      dword ptr [rbp - 0x80], eax                 
  000140788a30: mov      eax, r14d                                   
  000140788a33: and      eax, 0x7fff                                 
  000140788a38: mov      eax, dword ptr [r15 + rax*4 + 0x10]         
  000140788a3d: mov      dword ptr [rbp - 0x7c], eax                 
  000140788a40: mov      rax, qword ptr [rbp - 0x80]                 
  000140788a44: mov      qword ptr [rcx + rdx*8 + 0x24], rax         
  000140788a49: or       byte ptr [rcx + rdx + 4], 1                 
  000140788a4e: mov      rbx, qword ptr [rbp + 0x82e8]               
  000140788a55: lea      rax, [rsp + 0x38]                           
  000140788a5a: mov      edx, dword ptr [rbp + 0x82e0]               
  000140788a60: lea      r9, [rbp - 0x58]                            
  000140788a64: mov      rcx, rbx                                    
  000140788a67: mov      qword ptr [rsp + 0x20], rax                 
  000140788a6c: lea      r8, [rbp + 0x58]                            
  000140788a70: call     0x140784470                                   ; FUN_140784470 (266B)
  000140788a75: movzx    eax, byte ptr [rbp + 0x82f0]                
  000140788a7c: mov      byte ptr [rbx + 0x51], al                   
  000140788a7f: mov      r9d, dword ptr [rbp - 0x58]                 
  000140788a83: mov      rsi, qword ptr [rbp - 0x18]                 
  000140788a87: lea      eax, [r9 + 1]                               
  000140788a8b: cmp      eax, 3                                      
  000140788a8e: ja       0x140788aa1                                 
  000140788a90: mov      dword ptr [rbp - 0x58], eax                 
  000140788a93: mov      ecx, eax                                    
  000140788a95: mov      rax, qword ptr [rsi]                        
  000140788a98: mov      qword ptr [rbp + rcx*8 - 0x58], rax         
  000140788a9d: mov      r9d, dword ptr [rbp - 0x58]                 
  000140788aa1: lea      eax, [r9 + 1]                               
  000140788aa5: cmp      eax, 3                                      
  000140788aa8: ja       0x140788abb                                 
  000140788aaa: mov      dword ptr [rbp - 0x58], eax                 
  000140788aad: mov      ecx, eax                                    
  000140788aaf: mov      rax, qword ptr [rsi]                        
  000140788ab2: mov      qword ptr [rbp + rcx*8 - 0x58], rax         
  000140788ab7: mov      r9d, dword ptr [rbp - 0x58]                 
  000140788abb: mov      r10d, 3                                     
  000140788ac1: cmp      r9d, r10d                                   
  000140788ac4: cmovb    r10d, r9d                                   
  000140788ac8: cmp      r10d, 1                                     
  000140788acc: jbe      0x140788af4                                 
  000140788ace: lea      rcx, [rbp - 0x48]                           
  000140788ad2: lea      rdx, [rbp + 0x60]                           
  000140788ad6: lea      r8d, [r10 - 1]                              
  000140788ada: nop      word ptr [rax + rax]                        
  000140788ae0: mov      rax, qword ptr [rcx]                        
  000140788ae3: lea      rcx, [rcx + 8]                              
  000140788ae7: mov      qword ptr [rdx], rax                        
  000140788aea: lea      rdx, [rdx + 8]                              
  000140788aee: sub      r8, 1                                       
  000140788af2: jne      0x140788ae0                                 
  000140788af4: mov      ebx, dword ptr [rbp + 0x82d8]               
  000140788afa: lea      eax, [r10 - 1]                              
  000140788afe: mov      r13, qword ptr [rbp - 0x70]                 
  000140788b02: mov      dword ptr [rbp + 0x114], eax                
  000140788b08: mov      edi, dword ptr [rsp + 0x4c]                 
  000140788b0c: mov      r15, qword ptr [rbp - 0x18]                 
  000140788b10: mov      esi, dword ptr [rbp + 0x82e0]               
  000140788b16: lea      r12, [rip + 0x18fb3]                          ; 0x1407a1ad0 .text+0x7a1ad0
  000140788b1d: mov      eax, dword ptr [rbp + 0x110]                
  000140788b23: mov      ecx, dword ptr [rbp + 0x28]                 
  000140788b26: sar      ecx, 4                                      
  000140788b29: cmp      ecx, eax                                    
  000140788b2b: cmovb    eax, ecx                                    
  000140788b2e: mov      dword ptr [rbp + 0x110], eax                
  000140788b34: cmp      edi, dword ptr [rbp - 0x20]                 
  000140788b37: je       0x140789158                                 
  000140788b3d: lea      r8, [rbp - 0x78]                            
  000140788b41: mov      edx, ebx                                    
  000140788b43: mov      rcx, r13                                    
  000140788b46: call     0x1407919f0                                   ; FUN_1407919f0 (385B)
  000140788b4b: mov      dword ptr [rbp + 0x82d0], eax               
  000140788b51: lea      r9, [rbp + 0x82d0]                          
  000140788b58: mov      eax, dword ptr [rsp + 0x38]                 
  000140788b5c: lea      rcx, [rbp + 0x220]                          
  000140788b63: mov      r8d, ebx                                    
  000140788b66: mov      dword ptr [rsp + 0x20], eax                 
  000140788b6a: mov      rdx, r13                                    
  000140788b6d: call     0x1407a0080                                   ; FUN_1407a0080 (342B)
  000140788b72: mov      r9, r15                                     
  000140788b75: lea      r8, [rbp + 0x124]                           
  000140788b7c: mov      rcx, qword ptr [rax]                        
  000140788b7f: mov      rax, qword ptr [rbp + 0xd8]                 
  000140788b86: mov      qword ptr [rbp + 0x124], rcx                
  000140788b8d: cmp      rax, r12                                    
  000140788b90: jne      0x140789120                                 
  000140788b96: mov      edx, dword ptr [rbp + 0x82e0]               
  000140788b9c: lea      rax, [rsp + 0x38]                           
  000140788ba1: mov      rcx, qword ptr [rbp + 0x82e8]               
  000140788ba8: mov      qword ptr [rsp + 0x20], rax                 
  000140788bad: call     qword ptr [rbp + 0xe8]                      
  000140788bb3: jmp      0x140789141                                   ; FUN_140785660 (15299B)
  000140788bb8: mov      eax, dword ptr [rbp + 8]                    
  000140788bbb: mov      rsi, qword ptr [rbp + 0x60]                 
  000140788bbf: mov      dword ptr [rbp + 0x82d0], eax               
  000140788bc5: nop      word ptr [rax + rax]                        
  000140788bd0: mov      r12d, r15d                                  
  000140788bd3: lea      rdi, [r12 + 0x2001]                         
  000140788bdb: shl      rdi, 4                                      
  000140788bdf: add      rdi, r13                                    
  000140788be2: movzx    eax, byte ptr [rdi + 0xc]                   
  000140788be6: cmp      byte ptr [rax + r14 + 0x2a], 3              
  000140788bec: jne      0x140788c22                                 
  000140788bee: mov      ecx, dword ptr [rdi + 4]                    
  000140788bf1: mov      eax, dword ptr [rdi + 8]                    
  000140788bf4: and      ecx, 0x7fff                                 
  000140788bfa: mov      r9d, dword ptr [rdi]                        
  000140788bfd: and      eax, 0x7fff                                 
  000140788c02: and      r9d, 0x7fff                                 
  000140788c09: mov      edx, dword ptr [r13 + rcx*4 + 0x10]         
  000140788c0e: mov      r8d, dword ptr [r13 + rax*4 + 0x10]         
  000140788c13: mov      ecx, dword ptr [r13 + r9*4 + 0x10]          
  000140788c18: call     0x140797da0                                 
  000140788c1d: jmp      0x140788ca8                                   ; FUN_140785660 (15299B)
  000140788c22: lea      rax, [r12 + r12*2]                          
  000140788c26: mov      edx, dword ptr [r10 + rax*4]                
  000140788c2a: movzx    eax, word ptr [rdi + 2]                     
  000140788c2e: cmp      edx, eax                                    
  000140788c30: jne      0x140788c47                                 
  000140788c32: mov      eax, dword ptr [rdi + 8]                    
  000140788c35: and      eax, 0x7fff                                 
  000140788c3a: lea      r8, [rax*4 + 0x10]                          
  000140788c42: mov      eax, dword ptr [rdi + 4]                    
  000140788c45: jmp      0x140788c81                                   ; FUN_140785660 (15299B)
  000140788c47: movzx    eax, word ptr [rdi + 6]                     
  000140788c4b: cmp      edx, eax                                    
  000140788c4d: jne      0x140788c63                                 
  000140788c4f: mov      eax, dword ptr [rdi]                        
  000140788c51: and      eax, 0x7fff                                 
  000140788c56: lea      r8, [rax*4 + 0x10]                          
  000140788c5e: mov      eax, dword ptr [rdi + 8]                    
  000140788c61: jmp      0x140788c81                                   ; FUN_140785660 (15299B)
  000140788c63: movzx    eax, word ptr [rdi + 0xa]                   
  000140788c67: cmp      edx, eax                                    
  000140788c69: jne      0x140788e46                                 
  000140788c6f: mov      eax, dword ptr [rdi + 4]                    
  000140788c72: and      eax, 0x7fff                                 
  000140788c77: lea      r8, [rax*4 + 0x10]                          
  000140788c7f: mov      eax, dword ptr [rdi]                        
  000140788c81: mov      ecx, dword ptr [rsp + 0x40]                 
  000140788c85: lea      r9, [rbp + 0x82d0]                          
  000140788c8c: and      eax, 0x7fff                                 
  000140788c91: add      r8, r13                                     
  000140788c94: lea      rax, [rax + 4]                              
  000140788c98: lea      rdx, [rax*4]                                
  000140788ca0: add      rdx, r13                                    
  000140788ca3: call     0x140791b80                                   ; FUN_140791b80 (313B)
  000140788ca8: mov      rdx, qword ptr [rbp + 0x82f0]               
  000140788caf: mov      ebx, eax                                    
  000140788cb1: shr      eax, 0xc                                    
  000140788cb4: mov      ecx, ebx                                    
  000140788cb6: and      ecx, 0xfff                                  
  000140788cbc: and      eax, 0xfff                                  
  000140788cc1: shl      ecx, 8                                      
  000140788cc4: shl      eax, 8                                      
  000140788cc7: cmp      qword ptr [rdx + 0x20], 0                   
  000140788ccc: je       0x140788d1e                                 
  000140788cce: mov      dword ptr [rbp - 0x28], ecx                 
  000140788cd1: lea      rdx, [rbp - 0x28]                           
  000140788cd5: mov      dword ptr [rbp - 0x24], eax                 
  000140788cd8: mov      rdi, qword ptr [rbp - 0x28]                 
  000140788cdc: mov      qword ptr [rbp + 0x60], rdi                 
  000140788ce0: mov      qword ptr [rbp + 0x68], rsi                 
  000140788ce4: mov      r14, qword ptr [r14 + 0x58]                 
  000140788ce8: mov      rcx, r14                                    
  000140788ceb: call     0x1407971d0                                   ; FUN_1407971d0 (226B)
  000140788cf0: mov      ecx, eax                                    
  000140788cf2: add      rcx, rcx                                    
  000140788cf5: movzx    eax, byte ptr [r14 + rcx*8 + 0x2001c]       
  000140788cfe: mov      r14, qword ptr [rbp + 0x82e8]               
  000140788d05: movzx    ecx, byte ptr [rax + r14 + 0x2a]            
  000140788d0b: cmp      byte ptr [rcx + r14], 0                     
  000140788d10: jne      0x140788e24                                 
  000140788d16: mov      rsi, rdi                                    
  000140788d19: jmp      0x140788e24                                   ; FUN_140785660 (15299B)
  000140788d1e: mov      dword ptr [rbp + 0xb8], ecx                 
  000140788d24: mov      dword ptr [rbp + 0xbc], eax                 
  000140788d2a: movzx    eax, byte ptr [rdi + 0xc]                   
  000140788d2e: movzx    ecx, byte ptr [rax + r14 + 0x2a]            
  000140788d34: cmp      byte ptr [rcx + r14], 0                     
  000140788d39: jne      0x140788d5d                                 
  000140788d3b: mov      r8d, dword ptr [rsp + 0x38]                 
  000140788d40: lea      r9, [rbp + 0xb8]                            
  000140788d47: add      r8d, 0x100                                  
  000140788d4e: lea      rdx, [rbp + 0xb8]                           
  000140788d55: mov      rcx, r14                                    
  000140788d58: call     0x140792170                                   ; FUN_140792170 (304B)
  000140788d5d: mov      rax, qword ptr [rbp + 0xd8]                 
  000140788d64: lea      rcx, [rip + 0x18d65]                          ; 0x1407a1ad0 .text+0x7a1ad0
  000140788d6b: mov      edi, dword ptr [rbp + 0x82e0]               
  000140788d71: lea      r9, [rbp + 0x68]                            
  000140788d75: lea      r8, [rbp + 0xb8]                            
  000140788d7c: mov      edx, edi                                    
  000140788d7e: cmp      rax, rcx                                    
  000140788d81: jne      0x140788d98                                 
  000140788d83: lea      rax, [rsp + 0x38]                           
  000140788d88: mov      rcx, r14                                    
  000140788d8b: mov      qword ptr [rsp + 0x20], rax                 
  000140788d90: call     qword ptr [rbp + 0xe8]                      
  000140788d96: jmp      0x140788db3                                   ; FUN_140785660 (15299B)
  000140788d98: lea      rcx, [rbp + 0xe8]                           
  000140788d9f: mov      qword ptr [rsp + 0x28], rcx                 
  000140788da4: lea      rcx, [rsp + 0x38]                           
  000140788da9: mov      qword ptr [rsp + 0x20], rcx                 
  000140788dae: mov      rcx, r14                                    
  000140788db1: call     rax                                         
  000140788db3: mov      r8, qword ptr [rbp + 0x82f0]                
  000140788dba: lea      r9, [rbp + 0x60]                            
  000140788dbe: movzx    ecx, al                                     
  000140788dc1: mov      edx, edi                                    
  000140788dc3: mov      rax, qword ptr [rbp + 0x68]                 
  000140788dc7: test     cl, cl                                      
  000140788dc9: lea      rcx, [rip + 0x18d00]                          ; 0x1407a1ad0 .text+0x7a1ad0
  000140788dd0: cmove    rax, qword ptr [rbp + 0x60]                 
  000140788dd5: mov      qword ptr [rbp + 0x68], rax                 
  000140788dd9: mov      rax, qword ptr [rbp + 0xb8]                 
  000140788de0: mov      qword ptr [rbp + 0x60], rax                 
  000140788de4: mov      rax, qword ptr [rbp + 0xd8]                 
  000140788deb: cmp      rax, rcx                                    
  000140788dee: jne      0x140788e05                                 
  000140788df0: lea      rax, [rsp + 0x38]                           
  000140788df5: mov      rcx, r14                                    
  000140788df8: mov      qword ptr [rsp + 0x20], rax                 
  000140788dfd: call     qword ptr [rbp + 0xe8]                      
  000140788e03: jmp      0x140788e20                                   ; FUN_140785660 (15299B)
  000140788e05: lea      rcx, [rbp + 0xe8]                           
  000140788e0c: mov      qword ptr [rsp + 0x28], rcx                 
  000140788e11: lea      rcx, [rsp + 0x38]                           
  000140788e16: mov      qword ptr [rsp + 0x20], rcx                 
  000140788e1b: mov      rcx, r14                                    
  000140788e1e: call     rax                                         
  000140788e20: test     al, al                                      
  000140788e22: jne      0x140788e46                                 
  000140788e24: lea      rax, [r12 + r12*2]                          
  000140788e28: lea      r10, [rip + 0x3bf1d81]                        ; 0x14437abb0 DAT_14437abb0 (.bss)
  000140788e2f: mov      ecx, dword ptr [r10 + rax*4]                
  000140788e33: cmp      ecx, r15d                                   
  000140788e36: je       0x140788e46                                 
  000140788e38: mov      r15d, ecx                                   
  000140788e3b: mov      dword ptr [rbp + 0x82d0], ebx               
  000140788e41: jmp      0x140788bd0                                   ; FUN_140785660 (15299B)
  000140788e46: mov      rdi, qword ptr [rbp + 0x82f0]               
  000140788e4d: cmp      qword ptr [rdi + 0x20], 0                   
  000140788e52: je       0x140788f4c                                 
  000140788e58: mov      r15, qword ptr [rbp - 0x18]                 
  000140788e5c: mov      ecx, dword ptr [rbp + 0x120]                
  000140788e62: mov      eax, dword ptr [rbp + 0x11c]                
  000140788e68: mov      edi, dword ptr [rsp + 0x4c]                 
  000140788e6c: xor      ecx, dword ptr [r15 + 4]                    
  000140788e70: xor      eax, dword ptr [r15]                        
  000140788e73: or       ecx, eax                                    
  000140788e75: jne      0x140788f41                                 
  000140788e7b: cmp      edi, dword ptr [rbp - 0x20]                 
  000140788e7e: je       0x140788f41                                 
  000140788e84: lea      r8, [rbp - 0x78]                            
  000140788e88: mov      edx, edi                                    
  000140788e8a: mov      rcx, r13                                    
  000140788e8d: call     0x1407919f0                                   ; FUN_1407919f0 (385B)
  000140788e92: mov      dword ptr [rbp + 0x82d0], eax               
  000140788e98: lea      r9, [rbp + 0x82d0]                          
  000140788e9f: mov      eax, dword ptr [rsp + 0x38]                 
  000140788ea3: lea      rcx, [rbp + 0x218]                          
  000140788eaa: mov      r8d, edi                                    
  000140788ead: mov      dword ptr [rsp + 0x20], eax                 
  000140788eb1: mov      rdx, r13                                    
  000140788eb4: call     0x1407a0080                                   ; FUN_1407a0080 (342B)
  000140788eb9: lea      r12, [rip + 0x18c10]                          ; 0x1407a1ad0 .text+0x7a1ad0
  000140788ec0: mov      r9, r15                                     
  000140788ec3: lea      r8, [rbp + 0x11c]                           
  000140788eca: mov      rcx, qword ptr [rax]                        
  000140788ecd: mov      rax, qword ptr [rbp + 0xd8]                 
  000140788ed4: mov      qword ptr [rbp + 0x11c], rcx                
  000140788edb: cmp      rax, r12                                    
  000140788ede: jne      0x140788f01                                 
  000140788ee0: mov      edx, dword ptr [rbp + 0x82e0]               
  000140788ee6: lea      rax, [rsp + 0x38]                           
  000140788eeb: mov      rcx, r14                                    
  000140788eee: mov      qword ptr [rsp + 0x20], rax                 
  000140788ef3: call     qword ptr [rbp + 0xe8]                      
  000140788ef9: mov      esi, dword ptr [rbp + 0x82e0]               
  000140788eff: jmp      0x140788f24                                   ; FUN_140785660 (15299B)
  000140788f01: mov      esi, dword ptr [rbp + 0x82e0]               
  000140788f07: lea      rcx, [rbp + 0xe8]                           
  000140788f0e: mov      qword ptr [rsp + 0x28], rcx                 
  000140788f13: mov      edx, esi                                    
  000140788f15: lea      rcx, [rsp + 0x38]                           
  000140788f1a: mov      qword ptr [rsp + 0x20], rcx                 
  000140788f1f: mov      rcx, r14                                    
  000140788f22: call     rax                                         
  000140788f24: mov      ebx, dword ptr [rbp + 0x82d8]               
  000140788f2a: test     al, al                                      
  000140788f2c: je       0x140788b1d                                 
  000140788f32: mov      rax, qword ptr [r15]                        
  000140788f35: mov      qword ptr [rbp + 0x11c], rax                
  000140788f3c: jmp      0x140788b1d                                   ; FUN_140785660 (15299B)
  000140788f41: mov      ebx, dword ptr [rbp + 0x82d8]               
  000140788f47: jmp      0x140788b10                                   ; FUN_140785660 (15299B)
  000140788f4c: mov      ebx, dword ptr [rbp + 0x82d8]               
  000140788f52: cmp      r15d, ebx                                   
  000140788f55: jne      0x140788b08                                 
  000140788f5b: cmp      r15d, dword ptr [rbp - 0x20]                
  000140788f5f: je       0x140788b08                                 
  000140788f65: add      r12, r12                                    
  000140788f68: movzx    eax, byte ptr [r13 + r12*8 + 0x2001c]       
  000140788f71: movzx    ecx, byte ptr [rax + r14 + 0x2a]            
  000140788f77: cmp      byte ptr [rcx + r14], 0                     
  000140788f7c: je       0x140788b08                                 
  000140788f82: lea      r8, [rbp - 0x78]                            
  000140788f86: mov      edx, r15d                                   
  000140788f89: mov      rcx, r13                                    
  000140788f8c: call     0x1407919f0                                   ; FUN_1407919f0 (385B)
  000140788f91: mov      r8d, dword ptr [rsp + 0x38]                 
  000140788f96: lea      r9, [rbp + 0x70]                            
  000140788f9a: mov      ecx, eax                                    
  000140788f9c: lea      rdx, [rbp + 0x70]                           
  000140788fa0: shr      ecx, 0xc                                    
  000140788fa3: and      eax, 0xfff                                  
  000140788fa8: and      ecx, 0xfff                                  
  000140788fae: shl      eax, 8                                      
  000140788fb1: shl      ecx, 8                                      
  000140788fb4: add      r8d, 0x100                                  
  000140788fbb: mov      dword ptr [rbp + 0x74], ecx                 
  000140788fbe: mov      rcx, r14                                    
  000140788fc1: mov      dword ptr [rbp + 0x70], eax                 
  000140788fc4: call     0x140792170                                   ; FUN_140792170 (304B)
  000140788fc9: mov      rax, qword ptr [rbp + 0x70]                 
  000140788fcd: lea      rcx, [rip + 0x18c3c]                          ; 0x1407a1c10 FUN_1407a1c10 (size=43)
  000140788fd4: mov      esi, dword ptr [rbp + 0x82e0]               
  000140788fda: mov      qword ptr [rbp + 0x11c], rax                
  000140788fe1: mov      rax, qword ptr [rbp + 0x1a8]                
  000140788fe8: cmp      rax, rcx                                    
  000140788feb: lea      rcx, [rbp + 0x1b8]                          
  000140788ff2: jne      0x140789017                                 
  000140788ff4: lea      rax, [rsp + 0x38]                           
  000140788ff9: mov      r9, rdi                                     
  000140788ffc: mov      qword ptr [rsp + 0x28], rax                 
  000140789001: mov      r8d, esi                                    
  000140789004: lea      rax, [rbp + 0x70]                           
  000140789008: mov      rdx, r14                                    
  00014078900b: mov      qword ptr [rsp + 0x20], rax                 
  000140789010: call     0x14078daa0                                   ; FUN_14078daa0 (83B)
  000140789015: jmp      0x140789034                                   ; FUN_140785660 (15299B)
  000140789017: mov      qword ptr [rsp + 0x28], rcx                 
  00014078901c: lea      r9, [rbp + 0x70]                            
  000140789020: lea      rcx, [rsp + 0x38]                           
  000140789025: mov      r8, rdi                                     
  000140789028: mov      qword ptr [rsp + 0x20], rcx                 
  00014078902d: mov      edx, esi                                    
  00014078902f: mov      rcx, r14                                    
  000140789032: call     rax                                         
  000140789034: test     al, al                                      
  000140789036: je       0x1407890ab                                 
  000140789038: mov      rax, qword ptr [rbp + 0xd8]                 
  00014078903f: lea      r12, [rip + 0x18a8a]                          ; 0x1407a1ad0 .text+0x7a1ad0
  000140789046: lea      r9, [rbp + 0x70]                            
  00014078904a: mov      r8, rdi                                     
  00014078904d: mov      edx, esi                                    
  00014078904f: cmp      rax, r12                                    
  000140789052: jne      0x140789069                                 
  000140789054: lea      rax, [rsp + 0x38]                           
  000140789059: mov      rcx, r14                                    
  00014078905c: mov      qword ptr [rsp + 0x20], rax                 
  000140789061: call     qword ptr [rbp + 0xe8]                      
  000140789067: jmp      0x140789084                                   ; FUN_140785660 (15299B)
  000140789069: lea      rcx, [rbp + 0xe8]                           
  000140789070: mov      qword ptr [rsp + 0x28], rcx                 
  000140789075: lea      rcx, [rsp + 0x38]                           
  00014078907a: mov      qword ptr [rsp + 0x20], rcx                 
  00014078907f: mov      rcx, r14                                    
  000140789082: call     rax                                         
  000140789084: mov      esi, dword ptr [rbp + 0x82e0]               
  00014078908a: mov      edi, dword ptr [rsp + 0x4c]                 
  00014078908e: mov      r15, qword ptr [rbp - 0x18]                 
  000140789092: test     al, al                                      
  000140789094: je       0x140788b1d                                 
  00014078909a: mov      rax, qword ptr [rbp + 0x70]                 
  00014078909e: mov      qword ptr [rbp + 0x60], rax                 
  0001407890a2: mov      qword ptr [rbp + 0x68], rax                 
  0001407890a6: jmp      0x140788b1d                                   ; FUN_140785660 (15299B)
  0001407890ab: mov      rax, qword ptr [rip + 0x3b1f2de]              ; 0x1442a8390 DAT_1442a8390 (.bss)
  0001407890b2: mov      rcx, qword ptr [rbp + 0x90]                 
  0001407890b9: test     byte ptr [rcx + rax + 4], 1                 
  0001407890be: je       0x140788b08                                 
  0001407890c4: mov      rax, qword ptr [rax + rcx*8 + 0x24]         
  0001407890c9: lea      r15, [rdi + 8]                              
  0001407890cd: mov      rbx, qword ptr [rbp + 0x70]                 
  0001407890d1: lea      r9, [rbp + 0x82f4]                          
  0001407890d8: mov      qword ptr [rbp + 0x11c], rbx                
  0001407890df: lea      r8, [rbp + 0x82f0]                          
  0001407890e6: mov      edx, dword ptr [rdi + 0x14]                 
  0001407890e9: mov      rcx, r15                                    
  0001407890ec: mov      qword ptr [rbp + 0x82f0], rax               
  0001407890f3: call     0x1407917c0                                   ; FUN_1407917c0 (199B)
  0001407890f8: mov      esi, dword ptr [rbp + 0x82e0]               
  0001407890fe: lea      r12, [rip + 0x189cb]                          ; 0x1407a1ad0 .text+0x7a1ad0
  000140789105: mov      edi, dword ptr [rsp + 0x4c]                 
  000140789109: test     al, al                                      
  00014078910b: je       0x140789115                                 
  00014078910d: mov      qword ptr [rbp + 0x60], rbx                 
  000140789111: mov      qword ptr [rbp + 0x68], rbx                 
  000140789115: mov      ebx, dword ptr [rbp + 0x82d8]               
  00014078911b: jmp      0x140788b1d                                   ; FUN_140785660 (15299B)
  000140789120: lea      rcx, [rbp + 0xe8]                           
  000140789127: mov      edx, esi                                    
  000140789129: mov      qword ptr [rsp + 0x28], rcx                 
  00014078912e: lea      rcx, [rsp + 0x38]                           
  000140789133: mov      qword ptr [rsp + 0x20], rcx                 
  000140789138: mov      rcx, qword ptr [rbp + 0x82e8]               
  00014078913f: call     rax                                         
  000140789141: test     al, al                                      
  000140789143: je       0x140789158                                 
  000140789145: mov      rax, qword ptr [r15]                        
  000140789148: mov      qword ptr [rbp + 0x124], rax                
  00014078914f: jmp      0x140789158                                   ; FUN_140785660 (15299B)
  000140789151: mov      qword ptr [rbp + 0x124], rdx                
  000140789158: mov      bl, 1                                       
  00014078915a: mov      rax, qword ptr [rbp + 0x1b0]                
  000140789161: lea      rdi, [rip - 0x21f518]                         ; 0x140569c50 .text+0x569c50
  000140789168: cmp      rax, rdi                                    
  00014078916b: je       0x14078917b                                 
  00014078916d: xor      r8d, r8d                                    
  000140789170: lea      rcx, [rbp + 0x1b8]                          
  000140789177: xor      edx, edx                                    
  000140789179: call     rax                                         
  00014078917b: mov      rax, qword ptr [rbp + 0xe0]                 
  000140789182: cmp      rax, rdi                                    
  000140789185: je       0x140789195                                 
  000140789187: xor      r8d, r8d                                    
  00014078918a: lea      rcx, [rbp + 0xe8]                           
  000140789191: xor      edx, edx                                    
  000140789193: call     rax                                         
  000140789195: mov      r12, qword ptr [rbp + 0x90]                 
  00014078919c: movups   xmm0, xmmword ptr [rbp + 0x60]              
  0001407891a0: mov      rdx, qword ptr [rip + 0x3b1f1e9]              ; 0x1442a8390 DAT_1442a8390 (.bss)
  0001407891a7: mov      rax, r12                                    
  0001407891aa: movaps   xmm6, xmmword ptr [rsp + 0x8370]            
  0001407891b2: add      rax, rax                                    
  0001407891b5: mov      r13, qword ptr [rsp + 0x8388]               
  0001407891bd: mov      rcx, r12                                    
  0001407891c0: shl      rcx, 6                                      
  0001407891c4: movups   xmmword ptr [rdx + rax*8 + 0x124], xmm0     
  0001407891cc: movzx    eax, bl                                     
  0001407891cf: movups   xmm0, xmmword ptr [rbp + 0x100]             
  0001407891d6: movups   xmmword ptr [rcx + rdx + 0x2b28], xmm0      
  0001407891de: movups   xmm1, xmmword ptr [rbp + 0x110]             
  0001407891e5: movups   xmmword ptr [rcx + rdx + 0x2b38], xmm1      
  0001407891ed: movups   xmm0, xmmword ptr [rbp + 0x120]             
  0001407891f4: movups   xmmword ptr [rcx + rdx + 0x2b48], xmm0      
  0001407891fc: movups   xmm1, xmmword ptr [rbp + 0x130]             
  000140789203: movups   xmmword ptr [rcx + rdx + 0x2b58], xmm1      
  00014078920b: or       byte ptr [rdx + r12 + 4], 0xa               
  000140789211: add      rsp, 0x8390                                 
  000140789218: pop      r15                                         
  00014078921a: pop      r14                                         
  00014078921c: pop      r12                                         
  00014078921e: pop      rdi                                         
  00014078921f: pop      rsi                                         
  000140789220: pop      rbx                                         
  000140789221: pop      rbp                                         
  000140789222: ret                                                  
