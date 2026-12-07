
=== FUN_1408ef8f0 @ 0x1408ef8f0 [0x1408ef8f0..0x1408efb6b, total=635B, showing=635B] ===
  0001408ef8f0: mov      qword ptr [rsp + 0x10], rbx                 
  0001408ef8f5: mov      qword ptr [rsp + 0x18], rsi                 
  0001408ef8fa: mov      qword ptr [rsp + 0x20], rdi                 
  0001408ef8ff: push     rbp                                         
  0001408ef900: lea      rbp, [rsp - 0x57]                           
  0001408ef905: sub      rsp, 0xd0                                   
  0001408ef90c: mov      rdx, qword ptr [rcx + 8]                    
  0001408ef910: mov      rbx, rcx                                    
  0001408ef913: mov      r8, rdx                                     
  0001408ef916: shr      rdx, 0x3b                                   
  0001408ef91a: shl      r8, 5                                       
  0001408ef91e: mov      rax, qword ptr [r8 + 0x18]                  
  0001408ef922: mov      r9, qword ptr [rax + rdx*8]                 
  0001408ef926: mov      ecx, dword ptr [r9 + 0x10]                  
  0001408ef92a: mov      eax, ecx                                    
  0001408ef92c: shr      eax, 3                                      
  0001408ef92f: test     al, 1                                       
  0001408ef931: je       0x1408ef93b                                 
  0001408ef933: or       dword ptr [rbx + 0x48], 1                   
  0001408ef937: mov      ecx, dword ptr [r9 + 0x10]                  
  0001408ef93b: mov      eax, ecx                                    
  0001408ef93d: shr      eax, 7                                      
  0001408ef940: test     al, 1                                       
  0001408ef942: je       0x1408ef94d                                 
  0001408ef944: or       dword ptr [rbx + 0x48], 4                   
  0001408ef948: movzx    ecx, byte ptr [r9 + 0x10]                   
  0001408ef94d: test     cl, 1                                       
  0001408ef950: je       0x1408ef95c                                 
  0001408ef952: inc      byte ptr [rbx + 0x4d]                       
  0001408ef955: or       dword ptr [rbx + 0x48], 0x1000              
  0001408ef95c: cmp      qword ptr [r8 + 0xc0], 0                    
  0001408ef964: jne      0x1408ef970                                 
  0001408ef966: cmp      qword ptr [r8 + 0xc8], 0                    
  0001408ef96e: je       0x1408ef974                                 
  0001408ef970: or       dword ptr [rbx + 0x48], 2                   
  0001408ef974: mov      rax, qword ptr [rbx + 0x10]                 
  0001408ef978: lea      rcx, [rbp - 0x59]                           
  0001408ef97c: movzx    esi, byte ptr [rax + 0x44]                  
  0001408ef980: call     0x1404fe6c0                                   ; FUN_1404fe6c0 (142B)
  0001408ef985: mov      rax, qword ptr [rbx + 8]                    
  0001408ef989: xorps    xmm0, xmm0                                  
  0001408ef98c: mov      qword ptr [rbp + 0x1f], 0                   
  0001408ef994: mov      rcx, rax                                    
  0001408ef997: movdqa   xmmword ptr [rbp + 0x27], xmm0              
  0001408ef99c: mov      qword ptr [rbp + 0x37], 0                   
  0001408ef9a4: mov      word ptr [rbp + 0x3f], 0x1010               
  0001408ef9aa: mov      byte ptr [rbp + 0x41], 0x3f                 
  0001408ef9ae: movdqa   xmmword ptr [rbp + 0x47], xmm0              
  0001408ef9b3: shl      rax, 5                                      
  0001408ef9b7: shr      rcx, 0x3b                                   
  0001408ef9bb: mov      rax, qword ptr [rax + 0x18]                 
  0001408ef9bf: mov      rdi, qword ptr [rax + rcx*8]                
  0001408ef9c3: movups   xmm0, xmmword ptr [rdi + 0x70]              
  0001408ef9c7: movaps   xmmword ptr [rbp - 0x59], xmm0              
  0001408ef9cb: mov      eax, dword ptr [rdi + 0x80]                 
  0001408ef9d1: mov      dword ptr [rbp - 0x49], eax                 
  0001408ef9d4: movsd    xmm0, qword ptr [rdi + 0x84]                
  0001408ef9dc: movsd    qword ptr [rbp - 0x45], xmm0                
  0001408ef9e1: mov      eax, dword ptr [rdi + 0x8c]                 
  0001408ef9e7: mov      dword ptr [rbp - 0x3d], eax                 
  0001408ef9ea: movsd    xmm0, qword ptr [rdi + 0x90]                
  0001408ef9f2: movsd    qword ptr [rbp - 0x39], xmm0                
  0001408ef9f7: mov      eax, dword ptr [rdi + 0x98]                 
  0001408ef9fd: mov      dword ptr [rbp - 0x31], eax                 
  0001408efa00: mov      eax, dword ptr [rdi + 0xa0]                 
  0001408efa06: mov      dword ptr [rbp - 0x29], eax                 
  0001408efa09: mov      eax, dword ptr [rdi + 0xa4]                 
  0001408efa0f: mov      dword ptr [rbp - 0x25], eax                 
  0001408efa12: mov      eax, dword ptr [rdi + 0xa8]                 
  0001408efa18: mov      dword ptr [rbp - 0x21], eax                 
  0001408efa1b: mov      eax, dword ptr [rdi + 0xac]                 
  0001408efa21: mov      dword ptr [rbp - 0x1d], eax                 
  0001408efa24: mov      rcx, qword ptr [rdi + 0xb0]                 
  0001408efa2b: test     rcx, rcx                                    
  0001408efa2e: je       0x1408efa36                                 
  0001408efa30: mov      rax, qword ptr [rcx]                        
  0001408efa33: call     qword ptr [rax + 0x10]                      
  0001408efa36: mov      rcx, qword ptr [rbp - 0x19]                 
  0001408efa3a: test     rcx, rcx                                    
  0001408efa3d: je       0x1408efa45                                 
  0001408efa3f: mov      rax, qword ptr [rcx]                        
  0001408efa42: call     qword ptr [rax + 0x18]                      
  0001408efa45: mov      rax, qword ptr [rdi + 0xb0]                 
  0001408efa4c: mov      qword ptr [rbp - 0x19], rax                 
  0001408efa50: mov      eax, dword ptr [rdi + 0xb8]                 
  0001408efa56: mov      dword ptr [rbp - 0x11], eax                 
  0001408efa59: mov      eax, dword ptr [rdi + 0xbc]                 
  0001408efa5f: mov      dword ptr [rbp - 0xd], eax                  
  0001408efa62: mov      eax, dword ptr [rdi + 0xc0]                 
  0001408efa68: mov      dword ptr [rbp - 9], eax                    
  0001408efa6b: mov      eax, dword ptr [rdi + 0xc4]                 
  0001408efa71: mov      dword ptr [rbp - 5], eax                    
  0001408efa74: mov      eax, dword ptr [rdi + 0xc8]                 
  0001408efa7a: mov      dword ptr [rbp - 1], eax                    
  0001408efa7d: mov      rcx, qword ptr [rdi + 0xd0]                 
  0001408efa84: test     rcx, rcx                                    
  0001408efa87: je       0x1408efa8f                                 
  0001408efa89: mov      rax, qword ptr [rcx]                        
  0001408efa8c: call     qword ptr [rax + 0x10]                      
  0001408efa8f: mov      rcx, qword ptr [rbp + 7]                    
  0001408efa93: test     rcx, rcx                                    
  0001408efa96: je       0x1408efa9e                                 
  0001408efa98: mov      rax, qword ptr [rcx]                        
  0001408efa9b: call     qword ptr [rax + 0x18]                      
  0001408efa9e: mov      rax, qword ptr [rdi + 0xd0]                 
  0001408efaa5: mov      rdx, qword ptr [rbx + 0x10]                 
  0001408efaa9: mov      qword ptr [rbp + 7], rax                    
  0001408efaad: mov      eax, dword ptr [rdi + 0xd8]                 
  0001408efab3: mov      dword ptr [rbp + 0xf], eax                  
  0001408efab6: mov      eax, dword ptr [rdi + 0xdc]                 
  0001408efabc: mov      dword ptr [rbp + 0x13], eax                 
  0001408efabf: mov      eax, dword ptr [rdi + 0xe0]                 
  0001408efac5: mov      dword ptr [rbp + 0x17], eax                 
  0001408efac8: mov      eax, dword ptr [rdi + 0xe4]                 
  0001408eface: mov      dword ptr [rbp + 0x1b], eax                 
  0001408efad1: mov      rcx, qword ptr [rdx + 0x68]                 
  0001408efad5: and      rcx, 0xfffffffffffffffc                     
  0001408efad9: jne      0x1408efadf                                 
  0001408efadb: xor      eax, eax                                    
  0001408efadd: jmp      0x1408efb13                                 
  0001408efadf: movzx    eax, byte ptr [rcx + 0x30]                  
  0001408efae3: cmp      al, byte ptr [rcx + 0x33]                   
  0001408efae6: jb       0x1408efaec                                 
  0001408efae8: xor      eax, eax                                    
  0001408efaea: jmp      0x1408efb13                                 
  0001408efaec: lea      rcx, [rcx + rax*8]                          
  0001408efaf0: mov      eax, dword ptr [rcx + 0x38]                 
  0001408efaf3: not      eax                                         
  0001408efaf5: add      eax, dword ptr [rip + 0x35bd809]              ; 0x143ead304 DAT_143ead304 (.bss)
  0001408efafb: mov      dword ptr [rbp + 0x67], eax                 
  0001408efafe: mov      eax, dword ptr [rcx + 0x3c]                 
  0001408efb01: sub      eax, dword ptr [rip + 0x35bbd19]              ; 0x143eab820 DAT_143eab820 (.bss)
  0001408efb07: sub      eax, 0x316af845                             
  0001408efb0c: mov      dword ptr [rbp + 0x6b], eax                 
  0001408efb0f: mov      rax, qword ptr [rbp + 0x67]                 
  0001408efb13: lea      rcx, [rbp - 0x59]                           
  0001408efb17: mov      qword ptr [rbp + 0x1f], rax                 
  0001408efb1b: mov      qword ptr [rbp + 0x2f], rdx                 
  0001408efb1f: mov      byte ptr [rbp + 0x3f], sil                  
  0001408efb23: mov      byte ptr [rbp + 0x40], sil                  
  0001408efb27: call     0x140768ec0                                   ; FUN_140768ec0 (1775B)
  0001408efb2c: mov      rcx, qword ptr [rbp + 7]                    
  0001408efb30: test     rcx, rcx                                    
  0001408efb33: je       0x1408efb43                                 
  0001408efb35: mov      rax, qword ptr [rcx]                        
  0001408efb38: call     qword ptr [rax + 0x18]                      
  0001408efb3b: mov      qword ptr [rbp + 7], 0                      
  0001408efb43: mov      rcx, qword ptr [rbp - 0x19]                 
  0001408efb47: test     rcx, rcx                                    
  0001408efb4a: je       0x1408efb52                                 
  0001408efb4c: mov      rax, qword ptr [rcx]                        
  0001408efb4f: call     qword ptr [rax + 0x18]                      
  0001408efb52: lea      r11, [rsp + 0xd0]                           
  0001408efb5a: mov      rbx, qword ptr [r11 + 0x18]                 
  0001408efb5e: mov      rsi, qword ptr [r11 + 0x20]                 
  0001408efb62: mov      rdi, qword ptr [r11 + 0x28]                 
  0001408efb66: mov      rsp, r11                                    
  0001408efb69: pop      rbp                                         
  0001408efb6a: ret                                                  

=== FUN_1408f3410 @ 0x1408f3410 [0x1408f3410..0x1408f374d, total=829B, showing=829B] ===
  0001408f3410: mov      qword ptr [rsp + 8], rbx                    
  0001408f3415: mov      qword ptr [rsp + 0x10], rbp                 
  0001408f341a: push     rsi                                         
  0001408f341b: push     rdi                                         
  0001408f341c: push     r12                                         
  0001408f341e: push     r14                                         
  0001408f3420: push     r15                                         
  0001408f3422: sub      rsp, 0x30                                   
  0001408f3426: mov      rbp, r8                                     
  0001408f3429: mov      r14, rdx                                    
  0001408f342c: mov      rsi, rcx                                    
  0001408f342f: call     0x1408ef760                                   ; FUN_1408ef760 (136B)
  0001408f3434: test     al, al                                      
  0001408f3436: je       0x1408f36a9                                 
  0001408f343c: mov      rax, qword ptr [rsi + 8]                    
  0001408f3440: lea      rcx, [rsp + 0x20]                           
  0001408f3445: mov      edx, 1                                      
  0001408f344a: mov      qword ptr [rsp + 0x20], rax                 
  0001408f344f: call     0x1423873c0                                 
  0001408f3454: mov      rcx, qword ptr [rsp + 0x20]                 
  0001408f3459: test     al, al                                      
  0001408f345b: movabs   r12, 0x8000000000000000                     
  0001408f3465: cmove    rcx, r12                                    
  0001408f3469: mov      qword ptr [rsp + 0x20], rcx                 
  0001408f346e: mov      r8, rcx                                     
  0001408f3471: shl      r8, 5                                       
  0001408f3475: shr      rcx, 0x3b                                   
  0001408f3479: mov      rax, qword ptr [r8 + 0x18]                  
  0001408f347d: mov      rdx, qword ptr [rax + rcx*8]                
  0001408f3481: mov      ebx, dword ptr [rdx + 0x10]                 
  0001408f3484: mov      eax, ebx                                    
  0001408f3486: shr      eax, 2                                      
  0001408f3489: test     al, 1                                       
  0001408f348b: jne      0x1408f34ab                                 
  0001408f348d: cmp      qword ptr [r8 + 0x1a8], 0                   
  0001408f3495: jne      0x1408f34ab                                 
  0001408f3497: xor      r8d, r8d                                    
  0001408f349a: lea      rdx, [rsp + 0x78]                           
  0001408f349f: mov      rcx, rsi                                    
  0001408f34a2: call     0x1408f07f0                                   ; FUN_1408f07f0 (375B)
  0001408f34a7: mov      edi, dword ptr [rax]                        
  0001408f34a9: jmp      0x1408f34ad                                 
  0001408f34ab: xor      edi, edi                                    
  0001408f34ad: shr      ebx, 3                                      
  0001408f34b0: not      bl                                          
  0001408f34b2: test     bl, 1                                       
  0001408f34b5: jne      0x1408f36a9                                 
  0001408f34bb: mov      edx, dword ptr [r14]                        
  0001408f34be: mov      eax, edx                                    
  0001408f34c0: mov      ecx, dword ptr [rsi + 0x48]                 
  0001408f34c3: and      eax, 0xfffffffe                             
  0001408f34c6: shr      ecx, 0x16                                   
  0001408f34c9: or       edx, 1                                      
  0001408f34cc: and      cl, 1                                       
  0001408f34cf: cmove    edx, eax                                    
  0001408f34d2: mov      dword ptr [r14], edx                        
  0001408f34d5: mov      rax, qword ptr [rsi + 0x10]                 
  0001408f34d9: mov      rcx, qword ptr [rax + 0x28]                 
  0001408f34dd: shr      rcx, 0x2d                                   
  0001408f34e1: test     cl, 1                                       
  0001408f34e4: je       0x1408f34f5                                 
  0001408f34e6: mov      dword ptr [r14 + 4], 3                      
  0001408f34ee: mov      al, 1                                       
  0001408f34f0: jmp      0x1408f36ab                                 
  0001408f34f5: mov      eax, dword ptr [rsi + 0x48]                 
  0001408f34f8: shr      eax, 4                                      
  0001408f34fb: test     al, 1                                       
  0001408f34fd: je       0x1408f3659                                 
  0001408f3503: lea      rcx, [rsi + 0x20]                           
  0001408f3507: xor      r8d, r8d                                    
  0001408f350a: lea      rdx, [rbp + 0x50]                           
  0001408f350e: call     0x14054d2c0                                   ; FUN_14054d2c0 (85B)
  0001408f3513: test     al, al                                      
  0001408f3515: je       0x1408f3659                                 
  0001408f351b: mov      eax, dword ptr [rsi + 0x48]                 
  0001408f351e: shr      eax, 7                                      
  0001408f3521: test     al, 1                                       
  0001408f3523: je       0x1408f3659                                 
  0001408f3529: mov      r8d, dword ptr [r14]                        
  0001408f352c: mov      rax, qword ptr [rsp + 0x20]                 
  0001408f3531: mov      rdx, rax                                    
  0001408f3534: shl      rax, 5                                      
  0001408f3538: shr      rdx, 0x3b                                   
  0001408f353c: mov      rcx, qword ptr [rax + 0x18]                 
  0001408f3540: mov      rax, qword ptr [rcx + rdx*8]                
  0001408f3544: mov      ecx, dword ptr [rax + 0x110]                
  0001408f354a: mov      eax, r8d                                    
  0001408f354d: and      eax, 0xfffffffd                             
  0001408f3550: shr      ecx, 5                                      
  0001408f3553: or       r8d, 2                                      
  0001408f3557: and      cl, 1                                       
  0001408f355a: cmove    r8d, eax                                    
  0001408f355e: mov      dword ptr [r14], r8d                        
  0001408f3561: mov      ecx, dword ptr [rsi + 0x48]                 
  0001408f3564: mov      eax, ecx                                    
  0001408f3566: shr      eax, 0x10                                   
  0001408f3569: test     al, 1                                       
  0001408f356b: je       0x1408f3577                                 
  0001408f356d: mov      dword ptr [r14 + 4], 1                      
  0001408f3575: jmp      0x1408f35a1                                 
  0001408f3577: shr      ecx, 0x12                                   
  0001408f357a: test     cl, 1                                       
  0001408f357d: je       0x1408f3599                                 
  0001408f357f: mov      rax, qword ptr [rsi + 0x10]                 
  0001408f3583: cmp      byte ptr [rax + 0x48], 0                    
  0001408f3587: jg       0x1408f3599                                 
  0001408f3589: test     byte ptr [rax + 0x34], 4                    
  0001408f358d: jne      0x1408f3599                                 
  0001408f358f: mov      dword ptr [r14 + 4], 2                      
  0001408f3597: jmp      0x1408f35a1                                 
  0001408f3599: mov      dword ptr [r14 + 4], 3                      
  0001408f35a1: lea      rdx, [rsp + 0x78]                           
  0001408f35a6: mov      dword ptr [r14 + 8], edi                    
  0001408f35aa: lea      rcx, [rsp + 0x20]                           
  0001408f35af: call     0x142387400                                   ; FUN_142387400 (59B)
  0001408f35b4: mov      rcx, qword ptr [rax]                        
  0001408f35b7: mov      qword ptr [r14 + 0x18], rcx                 
  0001408f35bb: mov      rcx, rsi                                    
  0001408f35be: mov      rax, qword ptr [rsi]                        
  0001408f35c1: call     qword ptr [rax + 0x88]                      
  0001408f35c7: mov      r8d, dword ptr [r14]                        
  0001408f35ca: mov      ecx, r8d                                    
  0001408f35cd: or       ecx, 8                                      
  0001408f35d0: and      r8d, 0xfffffff7                             
  0001408f35d4: test     al, al                                      
  0001408f35d6: cmovne   r8d, ecx                                    
  0001408f35da: mov      dword ptr [r14], r8d                        
  0001408f35dd: cmp      dword ptr [r14 + 4], 2                      
  0001408f35e2: jne      0x1408f3719                                 
  0001408f35e8: mov      rax, qword ptr [rsi + 8]                    
  0001408f35ec: lea      rcx, [rsp + 0x78]                           
  0001408f35f1: mov      edx, 1                                      
  0001408f35f6: mov      qword ptr [rsp + 0x78], rax                 
  0001408f35fb: call     0x1423873c0                                 
  0001408f3600: mov      rcx, qword ptr [rsp + 0x78]                 
  0001408f3605: test     al, al                                      
  0001408f3607: cmove    rcx, r12                                    
  0001408f360b: mov      qword ptr [rsp + 0x78], rcx                 
  0001408f3610: mov      rdx, rcx                                    
  0001408f3613: shl      rcx, 5                                      
  0001408f3617: shr      rdx, 0x3b                                   
  0001408f361b: mov      rax, qword ptr [rcx + 0x18]                 
  0001408f361f: mov      rcx, qword ptr [rax + rdx*8]                
  0001408f3623: mov      eax, dword ptr [rcx + 0x110]                
  0001408f3629: shr      eax, 6                                      
  0001408f362c: not      al                                          
  0001408f362e: test     al, 1                                       
  0001408f3630: je       0x1408f3719                                 
  0001408f3636: lea      rdx, [rsp + 0x78]                           
  0001408f363b: mov      rcx, rsi                                    
  0001408f363e: call     0x1408eef70                                 
  0001408f3643: cmp      dword ptr [rax], 0                          
  0001408f3646: jle      0x1408f3719                                 
  0001408f364c: mov      eax, 0x8000                                 
  0001408f3651: mov      dword ptr [r14 + 0x10], eax                 
  0001408f3655: mov      al, 1                                       
  0001408f3657: jmp      0x1408f36ab                                 
  0001408f3659: movzx    ecx, byte ptr [rbp + 0x1d]                  
  0001408f365d: test     cl, 4                                       
  0001408f3660: jne      0x1408f36a9                                 
  0001408f3662: movzx    eax, byte ptr [rbp + 0x70]                  
  0001408f3666: shr      al, 5                                       
  0001408f3669: test     al, 1                                       
  0001408f366b: je       0x1408f3683                                 
  0001408f366d: test     cl, 0x20                                    
  0001408f3670: jne      0x1408f3683                                 
  0001408f3672: mov      rcx, qword ptr [rsi + 0x10]                 
  0001408f3676: lea      rdx, [rbp + 0x50]                           
  0001408f367a: call     0x1408a4010                                   ; FUN_1408a4010 (10B)
  0001408f367f: test     al, al                                      
  0001408f3681: jne      0x1408f36a9                                 
  0001408f3683: cmp      byte ptr [rbp + 0x20], 0                    
  0001408f3687: mov      ebx, 0xc                                    
  0001408f368c: movzx    ecx, byte ptr [rbp + 0x80]                  
  0001408f3693: mov      eax, 4                                      
  0001408f3698: cmovbe   ebx, eax                                    
  0001408f369b: test     ecx, ecx                                    
  0001408f369d: je       0x1408f36e4                                 
  0001408f369f: sub      ecx, 1                                      
  0001408f36a2: je       0x1408f36c2                                 
  0001408f36a4: cmp      ecx, 1                                      
  0001408f36a7: je       0x1408f36e4                                 
  0001408f36a9: xor      al, al                                      
  0001408f36ab: mov      rbx, qword ptr [rsp + 0x60]                 
  0001408f36b0: mov      rbp, qword ptr [rsp + 0x68]                 
  0001408f36b5: add      rsp, 0x30                                   
  0001408f36b9: pop      r15                                         
  0001408f36bb: pop      r14                                         
  0001408f36bd: pop      r12                                         
  0001408f36bf: pop      rdi                                         
  0001408f36c0: pop      rsi                                         
  0001408f36c1: ret                                                  
  0001408f36c2: lea      rdx, [rsp + 0x78]                           
  0001408f36c7: lea      rcx, [rbp + 0x50]                           
  0001408f36cb: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  0001408f36d0: mov      r8d, ebx                                    
  0001408f36d3: mov      rdx, rax                                    
  0001408f36d6: mov      rcx, rsi                                    
  0001408f36d9: call     0x1408f05d0                                   ; FUN_1408f05d0 (180B)
  0001408f36de: test     al, al                                      
  0001408f36e0: jne      0x1408f36f7                                 
  0001408f36e2: jmp      0x1408f36a9                                 
  0001408f36e4: mov      r8d, ebx                                    
  0001408f36e7: lea      rdx, [rbp + 0x50]                           
  0001408f36eb: mov      rcx, rsi                                    
  0001408f36ee: call     0x1408f0490                                   ; FUN_1408f0490 (306B)
  0001408f36f3: test     al, al                                      
  0001408f36f5: je       0x1408f36a9                                 
  0001408f36f7: lea      rdx, [rsp + 0x78]                           
  0001408f36fc: mov      dword ptr [r14 + 4], 1                      
  0001408f3704: lea      rcx, [rsp + 0x20]                           
  0001408f3709: mov      dword ptr [r14 + 8], edi                    
  0001408f370d: call     0x142387400                                   ; FUN_142387400 (59B)
  0001408f3712: mov      rcx, qword ptr [rax]                        
  0001408f3715: mov      qword ptr [r14 + 0x18], rcx                 
  0001408f3719: lea      rdx, [rsp + 0x78]                           
  0001408f371e: mov      rcx, rsi                                    
  0001408f3721: call     0x1408f1370                                 
  0001408f3726: mov      rcx, qword ptr [rsi + 8]                    
  0001408f372a: shl      rcx, 5                                      
  0001408f372e: mov      eax, dword ptr [rax]                        
  0001408f3730: mov      edx, dword ptr [rcx + 0x14c]                
  0001408f3736: add      edx, eax                                    
  0001408f3738: mov      eax, 0x8000                                 
  0001408f373d: cmp      edx, eax                                    
  0001408f373f: cmovl    eax, edx                                    
  0001408f3742: mov      dword ptr [r14 + 0x10], eax                 
  0001408f3746: mov      al, 1                                       
  0001408f3748: jmp      0x1408f36ab                                 

=== FUN_1408f4510 @ 0x1408f4510 [0x1408f4510..0x1408f4682, total=370B, showing=370B] ===
  0001408f4510: mov      qword ptr [rsp + 0x10], rsi                 
  0001408f4515: push     rbp                                         
  0001408f4516: push     rdi                                         
  0001408f4517: push     r14                                         
  0001408f4519: mov      rbp, rsp                                    
  0001408f451c: sub      rsp, 0x70                                   
  0001408f4520: mov      r14d, r8d                                   
  0001408f4523: mov      rsi, rdx                                    
  0001408f4526: mov      rdi, rcx                                    
  0001408f4529: call     0x1408efe20                                 
  0001408f452e: test     al, al                                      
  0001408f4530: jne      0x1408f4543                                 
  0001408f4532: mov      rsi, qword ptr [rsp + 0x98]                 
  0001408f453a: add      rsp, 0x70                                   
  0001408f453e: pop      r14                                         
  0001408f4540: pop      rdi                                         
  0001408f4541: pop      rbp                                         
  0001408f4542: ret                                                  
  0001408f4543: mov      rax, qword ptr [rdi + 8]                    
  0001408f4547: lea      rcx, [rbp - 0x50]                           
  0001408f454b: mov      edx, 1                                      
  0001408f4550: mov      qword ptr [rbp - 0x50], rax                 
  0001408f4554: mov      qword ptr [rsp + 0x90], rbx                 
  0001408f455c: call     0x1423873c0                                 
  0001408f4561: mov      rcx, qword ptr [rbp - 0x50]                 
  0001408f4565: test     al, al                                      
  0001408f4567: movabs   rdx, 0x8000000000000000                     
  0001408f4571: cmove    rcx, rdx                                    
  0001408f4575: mov      qword ptr [rbp - 0x50], rcx                 
  0001408f4579: shl      rcx, 5                                      
  0001408f457d: cmp      qword ptr [rcx + 0x1a8], 0                  
  0001408f4585: je       0x1408f4667                                 
  0001408f458b: mov      rbx, qword ptr [rdi + 0x10]                 
  0001408f458f: lea      rcx, [rbp - 0x20]                           
  0001408f4593: mov      dword ptr [rbp - 0x30], 0                   
  0001408f459a: mov      qword ptr [rbp - 0x28], rdx                 
  0001408f459e: call     0x14054bfe0                                   ; FUN_14054bfe0 (512B)
  0001408f45a3: mov      eax, 0xf                                    
  0001408f45a8: mov      byte ptr [rbp - 0x11], 0                    
  0001408f45ac: mov      word ptr [rbp - 0x10], ax                   
  0001408f45b0: lea      rdx, [rsi + 8]                              
  0001408f45b4: mov      rax, qword ptr [rsi]                        
  0001408f45b7: lea      rcx, [rbp - 0x40]                           
  0001408f45bb: mov      r8d, 0xc                                    
  0001408f45c1: mov      qword ptr [rbp - 0x48], rax                 
  0001408f45c5: mov      byte ptr [rbp - 0xd], 0                     
  0001408f45c9: call     0x14012fb50                                 
  0001408f45ce: movzx    eax, word ptr [rbp - 0x10]                  
  0001408f45d2: mov      ecx, 0xffaf                                 
  0001408f45d7: movzx    r8d, word ptr [rsi + 0x14]                  
  0001408f45dc: and      ax, cx                                      
  0001408f45df: movzx    edx, byte ptr [rsi + 0x16]                  
  0001408f45e3: mov      ecx, 0xa0                                   
  0001408f45e8: or       ax, cx                                      
  0001408f45eb: mov      word ptr [rbp - 0x34], r8w                  
  0001408f45f0: mov      word ptr [rbp - 0x10], ax                   
  0001408f45f4: mov      rcx, rbx                                    
  0001408f45f7: mov      rax, qword ptr [rbp - 0x48]                 
  0001408f45fb: mov      qword ptr [rbp - 0x28], rax                 
  0001408f45ff: mov      eax, dword ptr [rbp - 0x40]                 
  0001408f4602: mov      dword ptr [rbp - 0x20], eax                 
  0001408f4605: mov      eax, dword ptr [rbp - 0x3c]                 
  0001408f4608: mov      dword ptr [rbp - 0x1c], eax                 
  0001408f460b: mov      eax, dword ptr [rbp - 0x38]                 
  0001408f460e: mov      byte ptr [rbp - 0x32], dl                   
  0001408f4611: mov      word ptr [rbp - 0x14], r8w                  
  0001408f4616: xor      r8d, r8d                                    
  0001408f4619: mov      byte ptr [rbp - 0x12], dl                   
  0001408f461c: lea      rdx, [rbp - 0x30]                           
  0001408f4620: mov      dword ptr [rbp - 0x18], eax                 
  0001408f4623: mov      byte ptr [rbp - 0x31], 0                    
  0001408f4627: mov      byte ptr [rbp - 0xe], 0                     
  0001408f462b: mov      dword ptr [rbp - 0x30], 0                   
  0001408f4632: call     0x140733650                                   ; FUN_140733650 (1100B)
  0001408f4637: mov      ebx, eax                                    
  0001408f4639: lea      rdx, [rbp + 0x38]                           
  0001408f463d: mov      r8d, r14d                                   
  0001408f4640: shl      ebx, 0xc                                    
  0001408f4643: mov      rcx, rdi                                    
  0001408f4646: call     0x1408f07f0                                   ; FUN_1408f07f0 (375B)
  0001408f464b: test     ebx, ebx                                    
  0001408f464d: js       0x1408f4663                                 
  0001408f464f: movsxd   rax, dword ptr [rbp + 0x38]                 
  0001408f4653: lea      rcx, [rax + rax*2]                          
  0001408f4657: shl      rcx, 0xb                                    
  0001408f465b: sar      rcx, 0xc                                    
  0001408f465f: cmp      ebx, ecx                                    
  0001408f4661: jle      0x1408f4667                                 
  0001408f4663: xor      al, al                                      
  0001408f4665: jmp      0x1408f4669                                 
  0001408f4667: mov      al, 1                                       
  0001408f4669: mov      rbx, qword ptr [rsp + 0x90]                 
  0001408f4671: mov      rsi, qword ptr [rsp + 0x98]                 
  0001408f4679: add      rsp, 0x70                                   
  0001408f467d: pop      r14                                         
  0001408f467f: pop      rdi                                         
  0001408f4680: pop      rbp                                         
  0001408f4681: ret                                                  

=== FUN_1408f4b10 @ 0x1408f4b10 [0x1408f4b10..0x1408f4d72, total=610B, showing=610B] ===
  0001408f4b10: mov      qword ptr [rsp + 0x10], rbx                 
  0001408f4b15: push     rbp                                         
  0001408f4b16: push     rsi                                         
  0001408f4b17: push     rdi                                         
  0001408f4b18: mov      rbp, rsp                                    
  0001408f4b1b: sub      rsp, 0x50                                   
  0001408f4b1f: movzx    ebx, r8b                                    
  0001408f4b23: movzx    esi, dl                                     
  0001408f4b26: mov      rdi, rcx                                    
  0001408f4b29: call     0x1408f0cb0                                   ; FUN_1408f0cb0 (23B)
  0001408f4b2e: test     bl, bl                                      
  0001408f4b30: je       0x1408f4b95                                 
  0001408f4b32: cmp      dword ptr [rdi + 0x98], 0                   
  0001408f4b39: lea      rbx, [rip + 0x32a90cc]                        ; 0x143b9dc0c DAT_143b9dc0c (.data, init=0x1000)
  0001408f4b40: jle      0x1408f4b67                                 
  0001408f4b42: mov      rax, qword ptr [rdi + 0x10]                 
  0001408f4b46: mov      rcx, rbx                                    
  0001408f4b49: test     byte ptr [rax + 0x34], 1                    
  0001408f4b4d: jne      0x1408f4b56                                 
  0001408f4b4f: lea      rcx, [rax + 0x208]                          
  0001408f4b56: lea      rdx, [rbp + 0x30]                           
  0001408f4b5a: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  0001408f4b5f: mov      eax, dword ptr [rax]                        
  0001408f4b61: sub      dword ptr [rdi + 0x98], eax                 
  0001408f4b67: cmp      dword ptr [rdi + 0xa4], 0                   
  0001408f4b6e: jle      0x1408f4b95                                 
  0001408f4b70: mov      rax, qword ptr [rdi + 0x10]                 
  0001408f4b74: test     byte ptr [rax + 0x34], 1                    
  0001408f4b78: jne      0x1408f4b81                                 
  0001408f4b7a: lea      rbx, [rax + 0x208]                          
  0001408f4b81: lea      rdx, [rbp + 0x30]                           
  0001408f4b85: mov      rcx, rbx                                    
  0001408f4b88: call     0x14059dae0                                   ; FUN_14059dae0 (68B)
  0001408f4b8d: mov      eax, dword ptr [rax]                        
  0001408f4b8f: sub      dword ptr [rdi + 0xa4], eax                 
  0001408f4b95: mov      eax, dword ptr [rdi + 0xa4]                 
  0001408f4b9b: test     eax, eax                                    
  0001408f4b9d: jle      0x1408f4bab                                 
  0001408f4b9f: cmp      eax, dword ptr [rdi + 0xa0]                 
  0001408f4ba5: jg       0x1408f4bab                                 
  0001408f4ba7: mov      dl, 1                                       
  0001408f4ba9: jmp      0x1408f4bad                                 
  0001408f4bab: xor      dl, dl                                      
  0001408f4bad: mov      ecx, dword ptr [rdi + 0x48]                 
  0001408f4bb0: mov      eax, ecx                                    
  0001408f4bb2: bts      ecx, 0x16                                   
  0001408f4bb6: btr      eax, 0x16                                   
  0001408f4bba: test     dl, dl                                      
  0001408f4bbc: cmove    ecx, eax                                    
  0001408f4bbf: mov      dword ptr [rdi + 0x48], ecx                 
  0001408f4bc2: mov      rax, qword ptr [rdi + 0x10]                 
  0001408f4bc6: mov      rcx, qword ptr [rax + 0x28]                 
  0001408f4bca: shr      rcx, 0x2d                                   
  0001408f4bce: test     cl, 1                                       
  0001408f4bd1: jne      0x1408f4d65                                 
  0001408f4bd7: movzx    ecx, byte ptr [rdi + 0x4c]                  
  0001408f4bdb: test     ecx, ecx                                    
  0001408f4bdd: je       0x1408f4d35                                 
  0001408f4be3: sub      ecx, 1                                      
  0001408f4be6: je       0x1408f4c2e                                 
  0001408f4be8: sub      ecx, 1                                      
  0001408f4beb: je       0x1408f4c1d                                 
  0001408f4bed: sub      ecx, 1                                      
  0001408f4bf0: je       0x1408f4c0c                                 
  0001408f4bf2: cmp      ecx, 1                                      
  0001408f4bf5: jne      0x1408f4d46                                 
  0001408f4bfb: movzx    edx, sil                                    
  0001408f4bff: mov      rcx, rdi                                    
  0001408f4c02: call     0x1408f4820                                   ; FUN_1408f4820 (191B)
  0001408f4c07: jmp      0x1408f4d41                                 
  0001408f4c0c: movzx    edx, sil                                    
  0001408f4c10: mov      rcx, rdi                                    
  0001408f4c13: call     0x1408f31a0                                   ; FUN_1408f31a0 (418B)
  0001408f4c18: jmp      0x1408f4d41                                 
  0001408f4c1d: movzx    edx, sil                                    
  0001408f4c21: mov      rcx, rdi                                    
  0001408f4c24: call     0x1408f30c0                                   ; FUN_1408f30c0 (199B)
  0001408f4c29: jmp      0x1408f4d41                                 
  0001408f4c2e: movabs   rax, 0x8000000000000000                     
  0001408f4c38: lea      rcx, [rbp - 0x20]                           
  0001408f4c3c: xor      ebx, ebx                                    
  0001408f4c3e: mov      qword ptr [rbp - 0x28], rax                 
  0001408f4c42: mov      dword ptr [rbp - 0x30], ebx                 
  0001408f4c45: call     0x14054bfe0                                   ; FUN_14054bfe0 (512B)
  0001408f4c4a: mov      eax, dword ptr [rdi + 0x48]                 
  0001408f4c4d: shr      eax, 0xf                                    
  0001408f4c50: not      al                                          
  0001408f4c52: mov      word ptr [rbp - 0x14], bx                   
  0001408f4c56: mov      word ptr [rbp - 0xe], bx                    
  0001408f4c5a: lea      rbx, [rdi + 0x20]                           
  0001408f4c5e: mov      dword ptr [rbp - 0x12], 0xf0010             
  0001408f4c65: test     al, 1                                       
  0001408f4c67: je       0x1408f4c7c                                 
  0001408f4c69: mov      r8d, 0x11                                   
  0001408f4c6f: mov      rdx, rbx                                    
  0001408f4c72: mov      rcx, rdi                                    
  0001408f4c75: call     0x1408f0490                                   ; FUN_1408f0490 (306B)
  0001408f4c7a: jmp      0x1408f4c99                                 
  0001408f4c7c: lea      rdx, [rbp + 0x20]                           
  0001408f4c80: mov      rcx, rbx                                    
  0001408f4c83: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  0001408f4c88: mov      r8d, 0x10                                   
  0001408f4c8e: mov      rdx, rax                                    
  0001408f4c91: mov      rcx, rdi                                    
  0001408f4c94: call     0x1408f05d0                                   ; FUN_1408f05d0 (180B)
  0001408f4c99: test     al, al                                      
  0001408f4c9b: je       0x1408f4d11                                 
  0001408f4c9d: lea      rax, [rbp - 0x30]                           
  0001408f4ca1: cmp      rbx, rax                                    
  0001408f4ca4: je       0x1408f4ce3                                 
  0001408f4ca6: mov      eax, dword ptr [rbx]                        
  0001408f4ca8: mov      dword ptr [rbp - 0x30], eax                 
  0001408f4cab: mov      rax, qword ptr [rbx + 8]                    
  0001408f4caf: mov      qword ptr [rbp - 0x28], rax                 
  0001408f4cb3: mov      eax, dword ptr [rbx + 0x10]                 
  0001408f4cb6: mov      dword ptr [rbp - 0x20], eax                 
  0001408f4cb9: mov      eax, dword ptr [rbx + 0x14]                 
  0001408f4cbc: mov      dword ptr [rbp - 0x1c], eax                 
  0001408f4cbf: mov      eax, dword ptr [rbx + 0x18]                 
  0001408f4cc2: mov      dword ptr [rbp - 0x18], eax                 
  0001408f4cc5: movzx    eax, word ptr [rbx + 0x1c]                  
  0001408f4cc9: mov      word ptr [rbp - 0x14], ax                   
  0001408f4ccd: movzx    eax, byte ptr [rbx + 0x1e]                  
  0001408f4cd1: mov      byte ptr [rbp - 0x12], al                   
  0001408f4cd4: movzx    eax, word ptr [rbx + 0x20]                  
  0001408f4cd8: mov      word ptr [rbp - 0x10], ax                   
  0001408f4cdc: movzx    eax, byte ptr [rbx + 0x22]                  
  0001408f4ce0: mov      byte ptr [rbp - 0xe], al                    
  0001408f4ce3: mov      eax, dword ptr [rdi + 0x48]                 
  0001408f4ce6: shr      eax, 0xf                                    
  0001408f4ce9: test     al, 1                                       
  0001408f4ceb: je       0x1408f4d23                                 
  0001408f4ced: mov      r8d, 1                                      
  0001408f4cf3: lea      rdx, [rbp - 0x30]                           
  0001408f4cf7: mov      rcx, rdi                                    
  0001408f4cfa: call     0x1408eeb10                                   ; FUN_1408eeb10 (41B)
  0001408f4cff: lea      r8, [rbp - 0x30]                            
  0001408f4d03: movzx    edx, sil                                    
  0001408f4d07: mov      rcx, rdi                                    
  0001408f4d0a: call     0x1408f49a0                                   ; FUN_1408f49a0 (111B)
  0001408f4d0f: jmp      0x1408f4d41                                 
  0001408f4d11: mov      rax, qword ptr [rdi]                        
  0001408f4d14: mov      rcx, rdi                                    
  0001408f4d17: call     qword ptr [rax + 0xe8]                      
  0001408f4d1d: cmp      byte ptr [rdi + 0x4c], 1                    
  0001408f4d21: jne      0x1408f4d46                                 
  0001408f4d23: lea      r8, [rbp - 0x30]                            
  0001408f4d27: movzx    edx, sil                                    
  0001408f4d2b: mov      rcx, rdi                                    
  0001408f4d2e: call     0x1408f49a0                                   ; FUN_1408f49a0 (111B)
  0001408f4d33: jmp      0x1408f4d41                                 
  0001408f4d35: movzx    edx, sil                                    
  0001408f4d39: mov      rcx, rdi                                    
  0001408f4d3c: call     0x1408f3820                                   ; FUN_1408f3820 (2459B)
  0001408f4d41: cmp      eax, 1                                      
  0001408f4d44: je       0x1408f4d65                                 
  0001408f4d46: mov      rax, qword ptr [rdi]                        
  0001408f4d49: mov      rcx, rdi                                    
  0001408f4d4c: call     qword ptr [rax + 0x90]                      
  0001408f4d52: test     al, al                                      
  0001408f4d54: jne      0x1408f4d65                                 
  0001408f4d56: mov      rcx, rdi                                    
  0001408f4d59: call     0x1408f4900                                   ; FUN_1408f4900 (22B)
  0001408f4d5e: and      dword ptr [rdi + 0x48], 0xfeffffff          
  0001408f4d65: mov      rbx, qword ptr [rsp + 0x78]                 
  0001408f4d6a: add      rsp, 0x50                                   
  0001408f4d6e: pop      rdi                                         
  0001408f4d6f: pop      rsi                                         
  0001408f4d70: pop      rbp                                         
  0001408f4d71: ret                                                  

=== FUN_1408f4d80 @ 0x1408f4d80 [0x1408f4d80..0x1408f4ecf, total=335B, showing=335B] ===
  0001408f4d80: mov      qword ptr [rsp + 8], rbx                    
  0001408f4d85: push     rdi                                         
  0001408f4d86: sub      rsp, 0x20                                   
  0001408f4d8a: mov      rdi, rdx                                    
  0001408f4d8d: mov      rbx, rcx                                    
  0001408f4d90: call     0x1408e9eb0                                   ; FUN_1408e9eb0 (1412B)
  0001408f4d95: mov      r9d, dword ptr [rbx + 0x98]                 
  0001408f4d9c: lea      r10, [rip + 0x21c480d]                        ; 0x142ab95b0 .rdata 0x142ab95b0 (u32=0x0, f32=0, f64=2.3367e+265)
  0001408f4da3: mov      eax, dword ptr [rdi]                        
  0001408f4da5: xor      r9, rax                                     
  0001408f4da8: mov      rax, r9                                     
  0001408f4dab: shr      rax, 0x10                                   
  0001408f4daf: movzx    r8d, al                                     
  0001408f4db3: mov      rax, r9                                     
  0001408f4db6: shr      rax, 8                                      
  0001408f4dba: movzx    ecx, al                                     
  0001408f4dbd: mov      rax, r9                                     
  0001408f4dc0: shr      rax, 0x18                                   
  0001408f4dc4: mov      edx, dword ptr [r10 + r8*4 + 0x400]         
  0001408f4dcc: xor      edx, dword ptr [r10 + rcx*4 + 0x800]        
  0001408f4dd4: xor      edx, dword ptr [r10 + rax*4]                
  0001408f4dd8: movzx    eax, r9b                                    
  0001408f4ddc: xor      edx, dword ptr [r10 + rax*4 + 0xc00]        
  0001408f4de4: mov      eax, edx                                    
  0001408f4de6: mov      dword ptr [rdi], eax                        
  0001408f4de8: mov      r9d, dword ptr [rbx + 0xa0]                 
  0001408f4def: xor      r9, rax                                     
  0001408f4df2: mov      rax, r9                                     
  0001408f4df5: shr      rax, 0x10                                   
  0001408f4df9: movzx    edx, al                                     
  0001408f4dfc: mov      rax, r9                                     
  0001408f4dff: shr      rax, 8                                      
  0001408f4e03: movzx    ecx, al                                     
  0001408f4e06: mov      rax, r9                                     
  0001408f4e09: shr      rax, 0x18                                   
  0001408f4e0d: mov      r8d, dword ptr [r10 + rdx*4 + 0x400]        
  0001408f4e15: xor      r8d, dword ptr [r10 + rcx*4 + 0x800]        
  0001408f4e1d: xor      r8d, dword ptr [r10 + rax*4]                
  0001408f4e21: movzx    eax, r9b                                    
  0001408f4e25: xor      r8d, dword ptr [r10 + rax*4 + 0xc00]        
  0001408f4e2d: mov      eax, r8d                                    
  0001408f4e30: mov      dword ptr [rdi], eax                        
  0001408f4e32: mov      r9d, dword ptr [rbx + 0xa4]                 
  0001408f4e39: xor      r9, rax                                     
  0001408f4e3c: mov      rax, r9                                     
  0001408f4e3f: shr      rax, 0x10                                   
  0001408f4e43: movzx    edx, al                                     
  0001408f4e46: mov      rax, r9                                     
  0001408f4e49: shr      rax, 8                                      
  0001408f4e4d: movzx    ecx, al                                     
  0001408f4e50: mov      rax, r9                                     
  0001408f4e53: shr      rax, 0x18                                   
  0001408f4e57: mov      r8d, dword ptr [r10 + rdx*4 + 0x400]        
  0001408f4e5f: xor      r8d, dword ptr [r10 + rcx*4 + 0x800]        
  0001408f4e67: xor      r8d, dword ptr [r10 + rax*4]                
  0001408f4e6b: movzx    eax, r9b                                    
  0001408f4e6f: xor      r8d, dword ptr [r10 + rax*4 + 0xc00]        
  0001408f4e77: mov      eax, r8d                                    
  0001408f4e7a: mov      dword ptr [rdi], eax                        
  0001408f4e7c: mov      r9d, dword ptr [rbx + 0x9c]                 
  0001408f4e83: mov      rbx, qword ptr [rsp + 0x30]                 
  0001408f4e88: xor      r9, rax                                     
  0001408f4e8b: mov      rax, r9                                     
  0001408f4e8e: shr      rax, 0x10                                   
  0001408f4e92: movzx    edx, al                                     
  0001408f4e95: mov      rax, r9                                     
  0001408f4e98: shr      rax, 8                                      
  0001408f4e9c: movzx    ecx, al                                     
  0001408f4e9f: mov      rax, r9                                     
  0001408f4ea2: shr      rax, 0x18                                   
  0001408f4ea6: mov      r8d, dword ptr [r10 + rdx*4 + 0x400]        
  0001408f4eae: xor      r8d, dword ptr [r10 + rcx*4 + 0x800]        
  0001408f4eb6: xor      r8d, dword ptr [r10 + rax*4]                
  0001408f4eba: movzx    eax, r9b                                    
  0001408f4ebe: xor      r8d, dword ptr [r10 + rax*4 + 0xc00]        
  0001408f4ec6: mov      dword ptr [rdi], r8d                        
  0001408f4ec9: add      rsp, 0x20                                   
  0001408f4ecd: pop      rdi                                         
  0001408f4ece: ret                                                  

=== FUN_1408f3020 @ 0x1408f3020 [0x1408f3020..0x1408f30be, total=158B, showing=158B] ===
  0001408f3020: push     rbx                                         
  0001408f3022: sub      rsp, 0x20                                   
  0001408f3026: mov      rbx, rcx                                    
  0001408f3029: call     0x1408f0c70                                   ; FUN_1408f0c70 (43B)
  0001408f302e: mov      rax, qword ptr [rbx]                        
  0001408f3031: mov      rcx, rbx                                    
  0001408f3034: call     qword ptr [rax + 0x90]                      
  0001408f303a: test     al, al                                      
  0001408f303c: jne      0x1408f304b                                 
  0001408f303e: and      dword ptr [rbx + 0x48], 0xff7fffff          
  0001408f3045: add      rsp, 0x20                                   
  0001408f3049: pop      rbx                                         
  0001408f304a: ret                                                  
  0001408f304b: mov      ecx, dword ptr [rbx + 0x48]                 
  0001408f304e: mov      eax, ecx                                    
  0001408f3050: shr      eax, 0x16                                   
  0001408f3053: test     al, 1                                       
  0001408f3055: je       0x1408f3064                                 
  0001408f3057: bts      ecx, 0x17                                   
  0001408f305b: mov      dword ptr [rbx + 0x48], ecx                 
  0001408f305e: add      rsp, 0x20                                   
  0001408f3062: pop      rbx                                         
  0001408f3063: ret                                                  
  0001408f3064: and      ecx, 0xff7affff                             
  0001408f306a: mov      dword ptr [rbx + 0x48], ecx                 
  0001408f306d: movzx    edx, byte ptr [rbx + 0x4c]                  
  0001408f3071: test     edx, edx                                    
  0001408f3073: je       0x1408f30a8                                 
  0001408f3075: sub      edx, 1                                      
  0001408f3078: je       0x1408f308f                                 
  0001408f307a: sub      edx, 1                                      
  0001408f307d: je       0x1408f309a                                 
  0001408f307f: sub      edx, 1                                      
  0001408f3082: je       0x1408f309a                                 
  0001408f3084: cmp      edx, 1                                      
  0001408f3087: je       0x1408f309a                                 
  0001408f3089: add      rsp, 0x20                                   
  0001408f308d: pop      rbx                                         
  0001408f308e: ret                                                  
  0001408f308f: mov      rcx, rbx                                    
  0001408f3092: call     0x1408eeac0                                 
  0001408f3097: mov      ecx, dword ptr [rbx + 0x48]                 
  0001408f309a: mov      dword ptr [rbx + 0x98], 0                   
  0001408f30a4: mov      byte ptr [rbx + 0x4c], 0                    
  0001408f30a8: and      ecx, 0xfeff3fef                             
  0001408f30ae: mov      dword ptr [rbx + 0x48], ecx                 
  0001408f30b1: mov      rcx, rbx                                    
  0001408f30b4: add      rsp, 0x20                                   
  0001408f30b8: pop      rbx                                         
  0001408f30b9: jmp      0x1408f4900                                   ; FUN_1408f4900 (22B)

=== FUN_1408f3370 @ 0x1408f3370 [0x1408f3370..0x1408f3400, total=144B, showing=144B] ===
  0001408f3370: push     rbx                                         
  0001408f3372: sub      rsp, 0x20                                   
  0001408f3376: cmp      byte ptr [rcx + 0x4c], 0                    
  0001408f337a: mov      rbx, rcx                                    
  0001408f337d: mov      eax, dword ptr [rcx + 0x48]                 
  0001408f3380: jne      0x1408f3394                                 
  0001408f3382: and      eax, 0xfeff3fef                             
  0001408f3387: mov      dword ptr [rcx + 0x48], eax                 
  0001408f338a: add      rsp, 0x20                                   
  0001408f338e: pop      rbx                                         
  0001408f338f: jmp      0x1408f4900                                   ; FUN_1408f4900 (22B)
  0001408f3394: bts      eax, 0x18                                   
  0001408f3398: mov      edx, 1                                      
  0001408f339d: mov      dword ptr [rcx + 0x48], eax                 
  0001408f33a0: mov      rax, qword ptr [rcx + 8]                    
  0001408f33a4: lea      rcx, [rsp + 0x30]                           
  0001408f33a9: mov      qword ptr [rsp + 0x30], rax                 
  0001408f33ae: call     0x1423873c0                                 
  0001408f33b3: mov      rcx, qword ptr [rsp + 0x30]                 
  0001408f33b8: test     al, al                                      
  0001408f33ba: movabs   rdx, 0x8000000000000000                     
  0001408f33c4: cmove    rcx, rdx                                    
  0001408f33c8: mov      qword ptr [rsp + 0x30], rcx                 
  0001408f33cd: mov      rdx, rcx                                    
  0001408f33d0: shl      rcx, 5                                      
  0001408f33d4: shr      rdx, 0x3b                                   
  0001408f33d8: mov      rax, qword ptr [rcx + 0x18]                 
  0001408f33dc: mov      rcx, qword ptr [rax + rdx*8]                
  0001408f33e0: mov      eax, dword ptr [rcx + 0x110]                
  0001408f33e6: shr      eax, 2                                      
  0001408f33e9: test     al, 1                                       
  0001408f33eb: je       0x1408f33fa                                 
  0001408f33ed: mov      rcx, rbx                                    
  0001408f33f0: add      rsp, 0x20                                   
  0001408f33f4: pop      rbx                                         
  0001408f33f5: jmp      0x1408f0c70                                   ; FUN_1408f0c70 (43B)
  0001408f33fa: add      rsp, 0x20                                   
  0001408f33fe: pop      rbx                                         
  0001408f33ff: ret                                                  
