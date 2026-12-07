
=== FUN_140819733 @ 0x140819733 [0x140819733..0x140819ff2, total=2239B, showing=2239B] ===
  000140819733: mov      qword ptr [rsp + 0x190], rdi                
  00014081973b: lea      rdx, [rip - 0x819742]                         ; 0x140000000 
  000140819742: mov      qword ptr [rsp + 0x168], r12                
  00014081974a: mov      qword ptr [rsp + 0x160], r13                
  000140819752: movzx    r13d, byte ptr [rbp + 0xc0]                 
  00014081975a: mov      qword ptr [rsp + 0x158], r14                
  000140819762: mov      qword ptr [rsp + 0x150], r15                
  00014081976a: mov      edi, dword ptr [rdx + r13*4 + 0x40469e0]    
  000140819772: not      edi                                         
  000140819774: test     r10b, r10b                                  
  000140819777: je       0x1408199f0                                 
  00014081977d: test     cl, cl                                      
  00014081977f: jne      0x140819c60                                 
  000140819785: mov      rbx, qword ptr [rbp + 0xa0]                 
  00014081978c: lea      rcx, [rsp + 0x70]                           
  000140819791: mov      rdx, rsi                                    
  000140819794: mov      qword ptr [rsp + 0x30], 0xffffffffffffffe1  
  00014081979d: mov      r8d, dword ptr [rbx]                        
  0001408197a0: call     0x1405934a0                                   ; FUN_1405934a0 (205B)
  0001408197a5: mov      r12, qword ptr [rbp + 0xe0]                 
  0001408197ac: movzx    edx, r13b                                   
  0001408197b0: mov      rcx, r12                                    
  0001408197b3: call     0x14054f640                                 
  0001408197b8: and      eax, edi                                    
  0001408197ba: lea      rcx, [rsp + 0x70]                           
  0001408197bf: mov      dword ptr [rbp - 0x68], eax                 
  0001408197c2: call     0x1405941e0                                   ; FUN_1405941e0 (112B)
  0001408197c7: test     al, al                                      
  0001408197c9: je       0x1408199e6                                 
  0001408197cf: mov      r14d, dword ptr [rbp + 0xc8]                
  0001408197d6: mov      r15, qword ptr [rbp + 0xb0]                 
  0001408197dd: nop      dword ptr [rax]                             
  0001408197e0: lea      rcx, [rsp + 0x70]                           
  0001408197e5: call     0x140594db0                                 
  0001408197ea: mov      rdi, rax                                    
  0001408197ed: test     rax, rax                                    
  0001408197f0: je       0x1408199cd                                 
  0001408197f6: mov      ecx, dword ptr [rax + 0x1f0]                
  0001408197fc: and      ecx, r14d                                   
  0001408197ff: cmp      ecx, r14d                                   
  000140819802: je       0x1408199cd                                 
  000140819808: mov      edx, dword ptr [rbx]                        
  00014081980a: xor      r9d, r9d                                    
  00014081980d: mov      r8, rsi                                     
  000140819810: mov      rcx, rax                                    
  000140819813: call     0x14057a9d0                                   ; FUN_14057a9d0 (41B)
  000140819818: test     al, al                                      
  00014081981a: je       0x1408199cd                                 
  000140819820: cmp      dword ptr [r15], 0x8000                     
  000140819827: je       0x14081998b                                 
  00014081982d: xor      eax, eax                                    
  00014081982f: lea      rdx, [rdi + 0x110]                          
  000140819836: mov      qword ptr [rbp + 0xa8], rax                 
  00014081983d: mov      eax, dword ptr [rip + 0x3775c5d]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140819843: cmp      eax, 0xf                                    
  000140819846: ja       0x140819950                                 
  00014081984c: lea      r8, [rip - 0x819853]                          ; 0x140000000 
  000140819853: mov      ecx, dword ptr [r8 + rax*4 + 0x81a000]      
  00014081985b: add      rcx, r8                                     
  00014081985e: jmp      rcx                                         
  000140819860: lea      rcx, [rbp + 0xa8]                           
  000140819867: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140819950: mov      rax, qword ptr [rbp + 0x98]                 
  000140819957: mov      ecx, dword ptr [rbp + 0xa8]                 
  00014081995d: mov      edx, dword ptr [rsi + 4]                    
  000140819960: sub      ecx, dword ptr [rsi]                        
  000140819962: sub      edx, dword ptr [rbp + 0xac]                 
  000140819968: mov      ebx, dword ptr [rax]                        
  00014081996a: call     0x1401d6cd0                                   ; FUN_1401d6cd0 (863B)
  00014081996f: sub      eax, ebx                                    
  000140819971: dec      eax                                         
  000140819973: shl      eax, 0x11                                   
  000140819976: sar      eax, 0x11                                   
  000140819979: inc      eax                                         
  00014081997b: shl      eax, 0x11                                   
  00014081997e: sar      eax, 0x10                                   
  000140819981: cdq                                                  
  000140819982: xor      eax, edx                                    
  000140819984: sub      eax, edx                                    
  000140819986: cmp      eax, dword ptr [r15]                        
  000140819989: jg       0x1408199cd                                 
  00014081998b: lea      rax, [rip + 0x3389792]                        ; 0x143ba3124 DAT_143ba3124 (.data, init=0x3f8000000000000f)
  000140819992: movzx    r9d, r13b                                   
  000140819996: mov      qword ptr [rsp + 0x28], rax                 
  00014081999b: xor      r8d, r8d                                    
  00014081999e: lea      rax, [rsp + 0x30]                           
  0001408199a3: mov      rdx, rdi                                    
  0001408199a6: mov      rcx, r12                                    
  0001408199a9: mov      qword ptr [rsp + 0x20], rax                 
  0001408199ae: call     0x14054f2b0                                   ; FUN_14054f2b0 (428B)
  0001408199b3: test     al, al                                      
  0001408199b5: je       0x1408199cd                                 
  0001408199b7: test     byte ptr [rdi + 0x3d], 8                    
  0001408199bb: jne      0x1408199cd                                 
  0001408199bd: test     byte ptr [rdi + 0x121], 4                   
  0001408199c4: jne      0x1408199cd                                 
  0001408199c6: or       dword ptr [rdi + 0x1f0], r14d               
  0001408199cd: lea      rcx, [rsp + 0x70]                           
  0001408199d2: call     0x1405941e0                                   ; FUN_1405941e0 (112B)
  0001408199d7: mov      rbx, qword ptr [rbp + 0xa0]                 
  0001408199de: test     al, al                                      
  0001408199e0: jne      0x1408197e0                                 
  0001408199e6: lea      rcx, [rsp + 0x70]                           
  0001408199eb: jmp      0x140819fc5                                 
  0001408199f0: test     cl, cl                                      
  0001408199f2: je       0x140819c60                                 
  0001408199f8: mov      rbx, qword ptr [rbp + 0xa8]                 
  0001408199ff: lea      rcx, [rsp + 0x70]                           
  000140819a04: mov      rdx, rsi                                    
  000140819a07: mov      qword ptr [rsp + 0x30], 0xffffffffffffffe1  
  000140819a10: mov      r8d, dword ptr [rbx]                        
  000140819a13: call     0x1405934a0                                   ; FUN_1405934a0 (205B)
  000140819a18: mov      r12, qword ptr [rbp + 0xe8]                 
  000140819a1f: movzx    edx, r13b                                   
  000140819a23: mov      rcx, r12                                    
  000140819a26: call     0x14054f640                                 
  000140819a2b: and      eax, edi                                    
  000140819a2d: lea      rcx, [rsp + 0x70]                           
  000140819a32: mov      dword ptr [rbp - 0x68], eax                 
  000140819a35: call     0x1405941e0                                   ; FUN_1405941e0 (112B)
  000140819a3a: test     al, al                                      
  000140819a3c: je       0x1408199e6                                 
  000140819a3e: mov      r14d, dword ptr [rbp + 0xc8]                
  000140819a45: mov      r15, qword ptr [rbp + 0xb8]                 
  000140819a4c: nop      dword ptr [rax]                             
  000140819a50: lea      rcx, [rsp + 0x70]                           
  000140819a55: call     0x140594db0                                 
  000140819a5a: mov      rdi, rax                                    
  000140819a5d: test     rax, rax                                    
  000140819a60: je       0x140819c3d                                 
  000140819a66: mov      ecx, dword ptr [rax + 0x1f8]                
  000140819a6c: and      ecx, r14d                                   
  000140819a6f: cmp      ecx, r14d                                   
  000140819a72: je       0x140819c3d                                 
  000140819a78: mov      edx, dword ptr [rbx]                        
  000140819a7a: xor      r9d, r9d                                    
  000140819a7d: mov      r8, rsi                                     
  000140819a80: mov      rcx, rax                                    
  000140819a83: call     0x14057a9d0                                   ; FUN_14057a9d0 (41B)
  000140819a88: test     al, al                                      
  000140819a8a: je       0x140819c3d                                 
  000140819a90: cmp      dword ptr [r15], 0x8000                     
  000140819a97: je       0x140819bfb                                 
  000140819a9d: xor      eax, eax                                    
  000140819a9f: lea      rdx, [rdi + 0x110]                          
  000140819aa6: mov      qword ptr [rbp + 0xa0], rax                 
  000140819aad: mov      eax, dword ptr [rip + 0x37759ed]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140819ab3: cmp      eax, 0xf                                    
  000140819ab6: ja       0x140819bc0                                 
  000140819abc: lea      r8, [rip - 0x819ac3]                          ; 0x140000000 
  000140819ac3: mov      ecx, dword ptr [r8 + rax*4 + 0x81a040]      
  000140819acb: add      rcx, r8                                     
  000140819ace: jmp      rcx                                         
  000140819ad0: lea      rcx, [rbp + 0xa0]                           
  000140819ad7: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140819bc0: mov      rax, qword ptr [rbp + 0x98]                 
  000140819bc7: mov      ecx, dword ptr [rbp + 0xa0]                 
  000140819bcd: mov      edx, dword ptr [rsi + 4]                    
  000140819bd0: sub      ecx, dword ptr [rsi]                        
  000140819bd2: sub      edx, dword ptr [rbp + 0xa4]                 
  000140819bd8: mov      ebx, dword ptr [rax]                        
  000140819bda: call     0x1401d6cd0                                   ; FUN_1401d6cd0 (863B)
  000140819bdf: sub      eax, ebx                                    
  000140819be1: dec      eax                                         
  000140819be3: shl      eax, 0x11                                   
  000140819be6: sar      eax, 0x11                                   
  000140819be9: inc      eax                                         
  000140819beb: shl      eax, 0x11                                   
  000140819bee: sar      eax, 0x10                                   
  000140819bf1: cdq                                                  
  000140819bf2: xor      eax, edx                                    
  000140819bf4: sub      eax, edx                                    
  000140819bf6: cmp      eax, dword ptr [r15]                        
  000140819bf9: jg       0x140819c3d                                 
  000140819bfb: lea      rax, [rip + 0x3389522]                        ; 0x143ba3124 DAT_143ba3124 (.data, init=0x3f8000000000000f)
  000140819c02: movzx    r9d, r13b                                   
  000140819c06: mov      qword ptr [rsp + 0x28], rax                 
  000140819c0b: xor      r8d, r8d                                    
  000140819c0e: lea      rax, [rsp + 0x30]                           
  000140819c13: mov      rdx, rdi                                    
  000140819c16: mov      rcx, r12                                    
  000140819c19: mov      qword ptr [rsp + 0x20], rax                 
  000140819c1e: call     0x14054f2b0                                   ; FUN_14054f2b0 (428B)
  000140819c23: test     al, al                                      
  000140819c25: je       0x140819c3d                                 
  000140819c27: test     byte ptr [rdi + 0x3d], 0x20                 
  000140819c2b: jne      0x140819c3d                                 
  000140819c2d: test     byte ptr [rdi + 0x121], 8                   
  000140819c34: jne      0x140819c3d                                 
  000140819c36: or       dword ptr [rdi + 0x1f8], r14d               
  000140819c3d: lea      rcx, [rsp + 0x70]                           
  000140819c42: call     0x1405941e0                                   ; FUN_1405941e0 (112B)
  000140819c47: mov      rbx, qword ptr [rbp + 0xa8]                 
  000140819c4e: test     al, al                                      
  000140819c50: jne      0x140819a50                                 
  000140819c56: lea      rcx, [rsp + 0x70]                           
  000140819c5b: jmp      0x140819fc5                                 
  000140819c60: mov      r14, qword ptr [rbp + 0xe0]                 
  000140819c67: movabs   rcx, 0x3fffffffffffffe1                     
  000140819c71: mov      r15, qword ptr [rbp + 0xe8]                 
  000140819c78: mov      rdx, rsi                                    
  000140819c7b: mov      rax, qword ptr [r14]                        
  000140819c7e: and      rax, qword ptr [r15]                        
  000140819c81: and      rax, rcx                                    
  000140819c84: movabs   rcx, 0x3fffffffffffffff                     
  000140819c8e: mov      qword ptr [rsp + 0x38], rax                 
  000140819c93: mov      rax, qword ptr [r14 + 8]                    
  000140819c97: and      rax, qword ptr [r15 + 8]                    
  000140819c9b: and      rax, rcx                                    
  000140819c9e: lea      rcx, [rbp - 0x30]                           
  000140819ca2: cmp      ebx, r11d                                   
  000140819ca5: mov      qword ptr [rsp + 0x40], rax                 
  000140819caa: cmovl    ebx, r11d                                   
  000140819cae: mov      r8d, ebx                                    
  000140819cb1: call     0x1405934a0                                   ; FUN_1405934a0 (205B)
  000140819cb6: movups   xmm0, xmmword ptr [rsp + 0x38]              
  000140819cbb: and      dword ptr [rbp - 4], 0x7fffffff             
  000140819cc2: lea      rcx, [rbp - 0x30]                           
  000140819cc6: and      dword ptr [rbp], 0x7fffffff                 
  000140819ccd: movups   xmmword ptr [rbp + 0x38], xmm0              
  000140819cd1: mov      dword ptr [rbp + 0x30], ebx                 
  000140819cd4: mov      byte ptr [rbp + 0x34], 0x10                 
  000140819cd8: call     0x1405956f0                                 
  000140819cdd: movzx    edx, r13b                                   
  000140819ce1: lea      rcx, [rsp + 0x38]                           
  000140819ce6: call     0x14054f640                                 
  000140819ceb: mov      rcx, qword ptr [r14 + 8]                    
  000140819cef: and      eax, edi                                    
  000140819cf1: or       rcx, qword ptr [r14]                        
  000140819cf4: mov      dword ptr [rbp - 8], eax                    
  000140819cf7: mov      rax, qword ptr [rsp + 0x38]                 
  000140819cfc: or       rax, qword ptr [rsp + 0x40]                 
  000140819d01: not      rax                                         
  000140819d04: and      rcx, rax                                    
  000140819d07: mov      qword ptr [rsp + 0x58], rcx                 
  000140819d0c: mov      qword ptr [rsp + 0x60], rcx                 
  000140819d11: mov      rcx, qword ptr [r15]                        
  000140819d14: or       rcx, qword ptr [r15 + 8]                    
  000140819d18: and      rcx, rax                                    
  000140819d1b: mov      qword ptr [rsp + 0x48], rcx                 
  000140819d20: mov      qword ptr [rsp + 0x50], rcx                 
  000140819d25: lea      rcx, [rbp - 0x30]                           
  000140819d29: call     0x1405953d0                                   ; FUN_1405953d0 (422B)
  000140819d2e: test     al, al                                      
  000140819d30: je       0x140819fc1                                 
  000140819d36: mov      r12, qword ptr [rbp + 0xb8]                 
  000140819d3d: lea      r15, [rip + 0x33893e0]                        ; 0x143ba3124 DAT_143ba3124 (.data, init=0x3f8000000000000f)
  000140819d44: lea      rcx, [rbp - 0x30]                           
  000140819d48: call     0x140594db0                                 
  000140819d4d: mov      ebx, dword ptr [rax]                        
  000140819d4f: lea      eax, [rbx - 1]                              
  000140819d52: cmp      eax, -3                                     
  000140819d55: ja       0x140819fb0                                 
  000140819d5b: mov      edx, ebx                                    
  000140819d5d: shr      edx, 0x12                                   
  000140819d60: cmp      edx, dword ptr [rip + 0x37790de]              ; 0x143f92e44 DAT_143f92e44 (.bss)
  000140819d66: jae      0x140819fb0                                 
  000140819d6c: lea      rcx, [rip + 0x37790cd]                        ; 0x143f92e40 DAT_143f92e40 (.bss)
  000140819d73: call     0x14054ba00                                   ; FUN_14054ba00 (556B)
  000140819d78: xor      edi, edi                                    
  000140819d7a: cmp      ebx, dword ptr [rax]                        
  000140819d7c: cmove    rdi, rax                                    
  000140819d80: test     rdi, rdi                                    
  000140819d83: je       0x140819fb0                                 
  000140819d89: mov      r14, qword ptr [rbp + 0xb0]                 
  000140819d90: cmp      dword ptr [r14], 0x8000                     
  000140819d97: jne      0x140819daf                                 
  000140819d99: cmp      dword ptr [r12], 0x8000                     
  000140819da1: jne      0x140819daf                                 
  000140819da3: mov      r14b, 1                                     
  000140819da6: movzx    ebx, r14b                                   
  000140819daa: jmp      0x140819eef                                 
  000140819daf: mov      eax, dword ptr [rip + 0x37756eb]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  000140819db5: lea      rdx, [rdi + 0x110]                          
  000140819dbc: mov      qword ptr [rsp + 0x30], 0                   
  000140819dc5: cmp      eax, 0xf                                    
  000140819dc8: ja       0x140819eaf                                 
  000140819dce: lea      r8, [rip - 0x819dd5]                          ; 0x140000000 
  000140819dd5: mov      ecx, dword ptr [r8 + rax*4 + 0x81a080]      
  000140819ddd: add      rcx, r8                                     
  000140819de0: jmp      rcx                                         
  000140819de2: lea      rcx, [rsp + 0x30]                           
  000140819de7: ... [16-way coord transform switch -> 0x1401ade70] ...
  000140819eaf: mov      rax, qword ptr [rbp + 0x98]                 
  000140819eb6: mov      ecx, dword ptr [rsp + 0x30]                 
  000140819eba: mov      edx, dword ptr [rsi + 4]                    
  000140819ebd: sub      ecx, dword ptr [rsi]                        
  000140819ebf: sub      edx, dword ptr [rsp + 0x34]                 
  000140819ec3: mov      ebx, dword ptr [rax]                        
  000140819ec5: call     0x1401d6cd0                                   ; FUN_1401d6cd0 (863B)
  000140819eca: sub      eax, ebx                                    
  000140819ecc: dec      eax                                         
  000140819ece: shl      eax, 0x11                                   
  000140819ed1: sar      eax, 0x11                                   
  000140819ed4: inc      eax                                         
  000140819ed6: shl      eax, 0x11                                   
  000140819ed9: sar      eax, 0x10                                   
  000140819edc: cdq                                                  
  000140819edd: xor      eax, edx                                    
  000140819edf: sub      eax, edx                                    
  000140819ee1: cmp      eax, dword ptr [r14]                        
  000140819ee4: setle    r14b                                        
  000140819ee8: cmp      eax, dword ptr [r12]                        
  000140819eec: setle    bl                                          
  000140819eef: mov      rax, qword ptr [rbp + 0xa8]                 
  000140819ef6: xor      r9d, r9d                                    
  000140819ef9: mov      r8, rsi                                     
  000140819efc: mov      rcx, rdi                                    
  000140819eff: mov      edx, dword ptr [rax]                        
  000140819f01: call     0x14057a9d0                                   ; FUN_14057a9d0 (41B)
  000140819f06: test     al, al                                      
  000140819f08: je       0x140819f43                                 
  000140819f0a: test     bl, bl                                      
  000140819f0c: je       0x140819f43                                 
  000140819f0e: cmp      qword ptr [rsp + 0x48], 0                   
  000140819f14: je       0x140819f3f                                 
  000140819f16: mov      rcx, qword ptr [rbp + 0xe8]                 
  000140819f1d: lea      rax, [rsp + 0x50]                           
  000140819f22: mov      qword ptr [rsp + 0x28], r15                 
  000140819f27: movzx    r9d, r13b                                   
  000140819f2b: xor      r8d, r8d                                    
  000140819f2e: mov      qword ptr [rsp + 0x20], rax                 
  000140819f33: mov      rdx, rdi                                    
  000140819f36: call     0x14054f2b0                                   ; FUN_14054f2b0 (428B)
  000140819f3b: test     al, al                                      
  000140819f3d: je       0x140819f43                                 
  000140819f3f: mov      bl, 1                                       
  000140819f41: jmp      0x140819f45                                 
  000140819f43: xor      ebx, ebx                                    
  000140819f45: mov      rax, qword ptr [rbp + 0xa0]                 
  000140819f4c: xor      r9d, r9d                                    
  000140819f4f: mov      r8, rsi                                     
  000140819f52: mov      rcx, rdi                                    
  000140819f55: mov      edx, dword ptr [rax]                        
  000140819f57: call     0x14057a9d0                                   ; FUN_14057a9d0 (41B)
  000140819f5c: test     al, al                                      
  000140819f5e: je       0x140819f9b                                 
  000140819f60: test     r14b, r14b                                  
  000140819f63: je       0x140819f9b                                 
  000140819f65: cmp      qword ptr [rsp + 0x58], 0                   
  000140819f6b: je       0x140819f96                                 
  000140819f6d: mov      rcx, qword ptr [rbp + 0xe0]                 
  000140819f74: lea      rax, [rsp + 0x60]                           
  000140819f79: mov      qword ptr [rsp + 0x28], r15                 
  000140819f7e: movzx    r9d, r13b                                   
  000140819f82: xor      r8d, r8d                                    
  000140819f85: mov      qword ptr [rsp + 0x20], rax                 
  000140819f8a: mov      rdx, rdi                                    
  000140819f8d: call     0x14054f2b0                                   ; FUN_14054f2b0 (428B)
  000140819f92: test     al, al                                      
  000140819f94: je       0x140819f9b                                 
  000140819f96: mov      r8b, 1                                      
  000140819f99: jmp      0x140819f9e                                 
  000140819f9b: xor      r8d, r8d                                    
  000140819f9e: mov      edx, dword ptr [rbp + 0xc8]                 
  000140819fa4: movzx    r9d, bl                                     
  000140819fa8: mov      rcx, rdi                                    
  000140819fab: call     0x140588000                                 
  000140819fb0: lea      rcx, [rbp - 0x30]                           
  000140819fb4: call     0x1405953d0                                   ; FUN_1405953d0 (422B)
  000140819fb9: test     al, al                                      
  000140819fbb: jne      0x140819d44                                 
  000140819fc1: lea      rcx, [rbp - 0x30]                           
  000140819fc5: call     0x1405937f0                                   ; FUN_1405937f0 (80B)
  000140819fca: mov      r14, qword ptr [rsp + 0x158]                
  000140819fd2: mov      r13, qword ptr [rsp + 0x160]                
  000140819fda: mov      r12, qword ptr [rsp + 0x168]                
  000140819fe2: mov      rdi, qword ptr [rsp + 0x190]                
  000140819fea: mov      r15, qword ptr [rsp + 0x150]                

=== FUN_14073ffff @ 0x14073ffff [0x14073ffff..0x1407402c1, total=706B, showing=706B] ===
  00014073ffff: mov      qword ptr [rsp + 0x70], rbp                 
  000140740004: mov      qword ptr [rsp + 0x40], r15                 
  000140740009: nop      dword ptr [rax]                             
  000140740010: mov      rax, qword ptr [rsi + 0x20]                 
  000140740014: test     rax, rax                                    
  000140740017: je       0x1407402b7                                 
  00014074001d: mov      rdi, qword ptr [rax]                        
  000140740020: and      rdi, 0xfffffffffffffffe                     
  000140740024: lea      rdi, [rdi - 8]                              
  000140740028: cmove    rdi, r13                                    
  00014074002c: test     rdi, rdi                                    
  00014074002f: je       0x1407402b7                                 
  000140740035: mov      rbx, rsi                                    
  000140740038: test     r14b, r14b                                  
  00014074003b: je       0x1407400c8                                 
  000140740041: mov      rax, qword ptr [rdi]                        
  000140740044: lea      rdx, [rsp + 0x20]                           
  000140740049: mov      rcx, rdi                                    
  00014074004c: call     qword ptr [rax + 0xd8]                      
  000140740052: cmp      dword ptr [rax], r13d                       
  000140740055: je       0x1407400c8                                 
  000140740057: mov      rdx, qword ptr [rsi + 0x20]                 
  00014074005b: test     rdx, rdx                                    
  00014074005e: je       0x140740081                                 
  000140740060: mov      rcx, qword ptr [rdx]                        
  000140740063: and      rcx, 0xfffffffffffffffe                     
  000140740067: je       0x140740081                                 
  000140740069: test     byte ptr [rcx], 1                           
  00014074006c: je       0x140740074                                 
  00014074006e: mov      qword ptr [rsi + 0x20], r13                 
  000140740072: jmp      0x14074007e                                 
  000140740074: mov      rax, qword ptr [rcx]                        
  000140740077: or       rax, 1                                      
  00014074007b: mov      qword ptr [rdx], rax                        
  00014074007e: mov      qword ptr [rcx], r13                        
  000140740081: mov      rcx, rdi                                    
  000140740084: call     0x14059bf10                                   ; FUN_14059bf10 (45B)
  000140740089: mov      rax, qword ptr [rip + 0x3c2a558]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740090: add      rdi, 8                                      
  000140740094: mov      rdx, rdi                                    
  000140740097: or       rdx, 1                                      
  00014074009b: test     rax, rax                                    
  00014074009e: je       0x1407400b9                                 
  0001407400a0: mov      rcx, qword ptr [rax]                        
  0001407400a3: and      rcx, 0xfffffffffffffffe                     
  0001407400a7: mov      qword ptr [rdi], rcx                        
  0001407400aa: mov      rax, qword ptr [rip + 0x3c2a537]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  0001407400b1: mov      qword ptr [rax], rdx                        
  0001407400b4: jmp      0x1407402a7                                 
  0001407400b9: mov      qword ptr [rip + 0x3c2a528], rdi              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  0001407400c0: mov      qword ptr [rdi], rdx                        
  0001407400c3: jmp      0x1407402a7                                 
  0001407400c8: mov      rax, qword ptr [rsi + 0x198]                
  0001407400cf: test     rax, rax                                    
  0001407400d2: je       0x1407400db                                 
  0001407400d4: and      dword ptr [rax + 8], 0xfffeffff             
  0001407400db: mov      rcx, rdi                                    
  0001407400de: call     0x14059c100                                 
  0001407400e3: mov      rbp, rdi                                    
  0001407400e6: cmp      byte ptr [rdi + 0x20], r13b                 
  0001407400ea: ja       0x140740208                                 
  0001407400f0: mov      rax, qword ptr [rdi]                        
  0001407400f3: mov      rcx, rdi                                    
  0001407400f6: call     qword ptr [rax + 0x48]                      
  0001407400f9: cmp      eax, 1                                      
  0001407400fc: jle      0x140740208                                 
  000140740102: test     r12b, r12b                                  
  000140740105: jne      0x140740208                                 
  00014074010b: mov      rdx, rdi                                    
  00014074010e: mov      rcx, rsi                                    
  000140740111: call     0x14073e680                                   ; FUN_14073e680 (31B)
  000140740116: mov      r15, rax                                    
  000140740119: test     rax, rax                                    
  00014074011c: je       0x140740208                                 
  000140740122: mov      rdx, qword ptr [rdi]                        
  000140740125: mov      rcx, rdi                                    
  000140740128: mov      r12b, 1                                     
  00014074012b: call     qword ptr [rdx + 0xd0]                      
  000140740131: cmp      al, r12b                                    
  000140740134: jne      0x1407401a6                                 
  000140740136: mov      rdx, qword ptr [rsi + 0x20]                 
  00014074013a: test     rdx, rdx                                    
  00014074013d: je       0x140740160                                 
  00014074013f: mov      rcx, qword ptr [rdx]                        
  000140740142: and      rcx, 0xfffffffffffffffe                     
  000140740146: je       0x140740160                                 
  000140740148: test     byte ptr [rcx], r12b                        
  00014074014b: je       0x140740153                                 
  00014074014d: mov      qword ptr [rsi + 0x20], r13                 
  000140740151: jmp      0x14074015d                                 
  000140740153: mov      rax, qword ptr [rcx]                        
  000140740156: or       rax, 1                                      
  00014074015a: mov      qword ptr [rdx], rax                        
  00014074015d: mov      qword ptr [rcx], r13                        
  000140740160: test     r14b, r14b                                  
  000140740163: je       0x14074016d                                 
  000140740165: mov      rcx, rdi                                    
  000140740168: call     0x14059bf10                                   ; FUN_14059bf10 (45B)
  00014074016d: mov      rax, qword ptr [rip + 0x3c2a474]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740174: add      rdi, 8                                      
  000140740178: mov      rdx, rdi                                    
  00014074017b: or       rdx, 1                                      
  00014074017f: test     rax, rax                                    
  000140740182: je       0x14074019a                                 
  000140740184: mov      rcx, qword ptr [rax]                        
  000140740187: and      rcx, 0xfffffffffffffffe                     
  00014074018b: mov      qword ptr [rdi], rcx                        
  00014074018e: mov      rax, qword ptr [rip + 0x3c2a453]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740195: mov      qword ptr [rax], rdx                        
  000140740198: jmp      0x1407401b7                                 
  00014074019a: mov      qword ptr [rip + 0x3c2a447], rdi              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  0001407401a1: mov      qword ptr [rdi], rdx                        
  0001407401a4: jmp      0x1407401b7                                 
  0001407401a6: test     r14b, r14b                                  
  0001407401a9: jne      0x1407401b7                                 
  0001407401ab: or       byte ptr [rdi + 0x1c], 2                    
  0001407401af: mov      rcx, rdi                                    
  0001407401b2: call     0x14059c170                                   ; FUN_14059c170 (37B)
  0001407401b7: mov      rax, qword ptr [rsi + 0x20]                 
  0001407401bb: lea      rcx, [r15 + 8]                              
  0001407401bf: mov      rdx, rcx                                    
  0001407401c2: or       rdx, 1                                      
  0001407401c6: test     rax, rax                                    
  0001407401c9: je       0x1407401de                                 
  0001407401cb: mov      rax, qword ptr [rax]                        
  0001407401ce: and      rax, 0xfffffffffffffffe                     
  0001407401d2: mov      qword ptr [rcx], rax                        
  0001407401d5: mov      rax, qword ptr [rsi + 0x20]                 
  0001407401d9: mov      qword ptr [rax], rdx                        
  0001407401dc: jmp      0x1407401e5                                 
  0001407401de: mov      qword ptr [rsi + 0x20], rcx                 
  0001407401e2: mov      qword ptr [rcx], rdx                        
  0001407401e5: test     byte ptr [rcx], r12b                        
  0001407401e8: jne      0x1407401fd                                 
  0001407401ea: mov      rax, qword ptr [rcx]                        
  0001407401ed: test     rax, rax                                    
  0001407401f0: lea      rcx, [rax - 8]                              
  0001407401f4: cmove    rcx, r13                                    
  0001407401f8: test     rcx, rcx                                    
  0001407401fb: jne      0x140740205                                 
  0001407401fd: mov      rcx, rsi                                    
  000140740200: call     0x1407410f0                                   ; FUN_1407410f0 (504B)
  000140740205: mov      rbp, r15                                    
  000140740208: mov      rcx, rbp                                    
  00014074020b: call     0x14059c000                                   ; FUN_14059c000 (63B)
  000140740210: test     al, al                                      
  000140740212: je       0x1407402b7                                 
  000140740218: mov      rcx, qword ptr [rsi + 0x20]                 
  00014074021c: test     rcx, rcx                                    
  00014074021f: je       0x14074022a                                 
  000140740221: mov      rdx, qword ptr [rcx]                        
  000140740224: and      rdx, 0xfffffffffffffffe                     
  000140740228: jmp      0x14074022d                                 
  00014074022a: mov      rdx, r13                                    
  00014074022d: test     rdx, rdx                                    
  000140740230: lea      rax, [rdx - 8]                              
  000140740234: cmove    rax, r13                                    
  000140740238: cmp      rbp, rax                                    
  00014074023b: jne      0x1407402a4                                 
  00014074023d: test     rcx, rcx                                    
  000140740240: je       0x140740263                                 
  000140740242: mov      rdx, qword ptr [rcx]                        
  000140740245: and      rdx, 0xfffffffffffffffe                     
  000140740249: je       0x140740263                                 
  00014074024b: test     byte ptr [rdx], 1                           
  00014074024e: je       0x140740256                                 
  000140740250: mov      qword ptr [rsi + 0x20], r13                 
  000140740254: jmp      0x140740260                                 
  000140740256: mov      rax, qword ptr [rdx]                        
  000140740259: or       rax, 1                                      
  00014074025d: mov      qword ptr [rcx], rax                        
  000140740260: mov      qword ptr [rdx], r13                        
  000140740263: mov      rcx, rbp                                    
  000140740266: call     0x14059bf40                                   ; FUN_14059bf40 (62B)
  00014074026b: mov      rax, qword ptr [rip + 0x3c2a376]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740272: add      rbp, 8                                      
  000140740276: mov      rdx, rbp                                    
  000140740279: or       rdx, 1                                      
  00014074027d: test     rax, rax                                    
  000140740280: je       0x140740299                                 
  000140740282: mov      rcx, qword ptr [rax]                        
  000140740285: and      rcx, 0xfffffffffffffffe                     
  000140740289: mov      qword ptr [rbp], rcx                        
  00014074028d: mov      rax, qword ptr [rip + 0x3c2a354]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740294: mov      qword ptr [rax], rdx                        
  000140740297: jmp      0x1407402a4                                 
  000140740299: mov      qword ptr [rip + 0x3c2a348], rbp              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  0001407402a0: mov      qword ptr [rbp], rdx                        
  0001407402a4: mov      r14b, 1                                     
  0001407402a7: mov      rcx, rsi                                    
  0001407402aa: call     0x1407404f0                                 
  0001407402af: test     al, al                                      
  0001407402b1: je       0x140740010                                 
  0001407402b7: mov      rbp, qword ptr [rsp + 0x70]                 
  0001407402bc: mov      r15, qword ptr [rsp + 0x40]                 

=== FUN_140740575 @ 0x140740575 [0x140740575..0x14074092b, total=950B, showing=950B] ===
  000140740575: mov      qword ptr [rax - 0x10], rdi                 
  000140740579: mov      rdi, rcx                                    
  00014074057c: mov      qword ptr [rax - 0x20], r14                 
  000140740580: mov      qword ptr [rax - 0x28], r15                 
  000140740584: mov      rax, qword ptr [rcx + 0x20]                 
  000140740588: test     rax, rax                                    
  00014074058b: je       0x140740596                                 
  00014074058d: mov      rax, qword ptr [rax]                        
  000140740590: and      rax, 0xfffffffffffffffe                     
  000140740594: jmp      0x140740599                                 
  000140740596: mov      rax, r13                                    
  000140740599: mov      qword ptr [rsp + 0xc0], rbx                 
  0001407405a1: lea      r14, [rax - 8]                              
  0001407405a5: test     rax, rax                                    
  0001407405a8: mov      qword ptr [rsp + 0xc8], rbp                 
  0001407405b0: mov      ecx, 8                                      
  0001407405b5: mov      qword ptr [rsp + 0xd0], rsi                 
  0001407405bd: cmove    r14, r13                                    
  0001407405c1: mov      qword ptr [rsp + 0xa0], r12                 
  0001407405c9: lea      r15d, [rcx + 8]                             
  0001407405cd: cmp      byte ptr [rdi + 0x4a], r13b                 
  0001407405d1: jle      0x1407405e1                                 
  0001407405d3: mov      r12d, r13d                                  
  0001407405d6: test     r14, r14                                    
  0001407405d9: je       0x140740780                                 
  0001407405df: jmp      0x1407405f6                                 
  0001407405e1: test     r14, r14                                    
  0001407405e4: je       0x140740766                                 
  0001407405ea: mov      rax, qword ptr [r14]                        
  0001407405ed: mov      rcx, r14                                    
  0001407405f0: call     qword ptr [rax + 0x48]                      
  0001407405f3: mov      r12d, eax                                   
  0001407405f6: test     byte ptr [rdi + 0x35], 0x20                 
  0001407405fa: je       0x14074060e                                 
  0001407405fc: xor      r8d, r8d                                    
  0001407405ff: mov      dl, 1                                       
  000140740601: mov      rcx, rdi                                    
  000140740604: call     0x14073f7e0                                   ; FUN_14073f7e0 (21B)
  000140740609: jmp      0x140740752                                 
  00014074060e: movzx    eax, byte ptr [r14 + 0x1c]                  
  000140740613: shr      al, 5                                       
  000140740616: not      al                                          
  000140740618: test     al, 1                                       
  00014074061a: je       0x140740632                                 
  00014074061c: mov      rax, qword ptr [r14 + 0x38]                 
  000140740620: cmp      byte ptr [rax + 0x59], r13b                 
  000140740624: jle      0x140740632                                 
  000140740626: mov      dl, 1                                       
  000140740628: mov      rcx, rdi                                    
  00014074062b: call     0x14073f320                                   ; FUN_14073f320 (25B)
  000140740630: jmp      0x14074063a                                 
  000140740632: mov      rcx, rdi                                    
  000140740635: call     0x140741330                                   ; FUN_140741330 (21B)
  00014074063a: mov      rsi, qword ptr [rdi + 0x20]                 
  00014074063e: test     rsi, rsi                                    
  000140740641: je       0x140740752                                 
  000140740647: mov      rsi, qword ptr [rsi]                        
  00014074064a: and      rsi, 0xfffffffffffffffe                     
  00014074064e: je       0x140740752                                 
  000140740654: test     byte ptr [rsi], 1                           
  000140740657: jne      0x140740752                                 
  00014074065d: mov      rbx, qword ptr [rsi]                        
  000140740660: test     rbx, rbx                                    
  000140740663: je       0x140740752                                 
  000140740669: nop      dword ptr [rax]                             
  000140740670: movzx    eax, byte ptr [rbx + 0x14]                  
  000140740674: lea      rbp, [rbx - 8]                              
  000140740678: shr      al, 5                                       
  00014074067b: not      al                                          
  00014074067d: test     al, 1                                       
  00014074067f: je       0x140740726                                 
  000140740685: mov      rax, qword ptr [rbp + 0x38]                 
  000140740689: cmp      byte ptr [rax + 0x59], r13b                 
  00014074068d: jle      0x140740726                                 
  000140740693: test     rsi, rsi                                    
  000140740696: jne      0x1407406d2                                 
  000140740698: mov      rdx, qword ptr [rdi + 0x20]                 
  00014074069c: test     rdx, rdx                                    
  00014074069f: je       0x1407406c9                                 
  0001407406a1: mov      rcx, qword ptr [rdx]                        
  0001407406a4: and      rcx, 0xfffffffffffffffe                     
  0001407406a8: je       0x1407406c9                                 
  0001407406aa: test     byte ptr [rcx], 1                           
  0001407406ad: je       0x1407406bc                                 
  0001407406af: mov      qword ptr [rdi + 0x20], r13                 
  0001407406b3: lea      rbx, [rsi - 1]                              
  0001407406b7: mov      qword ptr [rcx], r13                        
  0001407406ba: jmp      0x1407406e7                                 
  0001407406bc: mov      rax, qword ptr [rcx]                        
  0001407406bf: or       rax, 1                                      
  0001407406c3: mov      qword ptr [rdx], rax                        
  0001407406c6: mov      qword ptr [rcx], r13                        
  0001407406c9: mov      rbx, 0xffffffffffffffff                     
  0001407406d0: jmp      0x1407406e7                                 
  0001407406d2: test     byte ptr [rbx], 1                           
  0001407406d5: je       0x1407406db                                 
  0001407406d7: mov      qword ptr [rdi + 0x20], rsi                 
  0001407406db: mov      rax, qword ptr [rbx]                        
  0001407406de: mov      qword ptr [rsi], rax                        
  0001407406e1: mov      qword ptr [rbx], r13                        
  0001407406e4: mov      rbx, rsi                                    
  0001407406e7: mov      rcx, rbp                                    
  0001407406ea: call     0x14059bf10                                   ; FUN_14059bf10 (45B)
  0001407406ef: mov      rax, qword ptr [rip + 0x3c29ef2]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  0001407406f6: lea      rdx, [rbp + 8]                              
  0001407406fa: mov      r8, rdx                                     
  0001407406fd: or       r8, 1                                       
  000140740701: test     rax, rax                                    
  000140740704: je       0x14074071c                                 
  000140740706: mov      rcx, qword ptr [rax]                        
  000140740709: and      rcx, 0xfffffffffffffffe                     
  00014074070d: mov      qword ptr [rdx], rcx                        
  000140740710: mov      rax, qword ptr [rip + 0x3c29ed1]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740717: mov      qword ptr [rax], r8                         
  00014074071a: jmp      0x140740726                                 
  00014074071c: mov      qword ptr [rip + 0x3c29ec5], rdx              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  000140740723: mov      qword ptr [rdx], r8                         
  000140740726: cmp      rbx, -1                                     
  00014074072a: je       0x140740739                                 
  00014074072c: test     byte ptr [rbx], 1                           
  00014074072f: mov      rsi, rbx                                    
  000140740732: jne      0x140740752                                 
  000140740734: mov      rbx, qword ptr [rbx]                        
  000140740737: jmp      0x140740749                                 
  000140740739: mov      rbx, qword ptr [rdi + 0x20]                 
  00014074073d: test     rbx, rbx                                    
  000140740740: je       0x14074075c                                 
  000140740742: mov      rbx, qword ptr [rbx]                        
  000140740745: and      rbx, 0xfffffffffffffffe                     
  000140740749: test     rbx, rbx                                    
  00014074074c: jne      0x140740670                                 
  000140740752: cmp      qword ptr [rdi + 0x20], r13                 
  000140740756: jne      0x140740846                                 
  00014074075c: mov      rcx, rdi                                    
  00014074075f: call     0x140720f00                                   ; FUN_140720f00 (287B)
  000140740764: jmp      0x140740780                                 
  000140740766: test     byte ptr [rdi + 0x32], 0x20                 
  00014074076a: mov      rax, r15                                    
  00014074076d: cmove    rax, rcx                                    
  000140740771: mov      rax, qword ptr [rax + rdi]                  
  000140740775: shl      rax, 5                                      
  000140740779: mov      r12d, dword ptr [rax + 0x110]               
  000140740780: cmp      qword ptr [rdi + 0x20], r13                 
  000140740784: jne      0x140740846                                 
  00014074078a: movzx    eax, byte ptr [rdi + 0x32]                  
  00014074078e: and      eax, 1                                      
  000140740791: mov      rax, qword ptr [rdi + rax*8 + 8]            
  000140740796: mov      rcx, rax                                    
  000140740799: shl      rax, 5                                      
  00014074079d: shr      rcx, 0x3b                                   
  0001407407a1: mov      rax, qword ptr [rax + 0x18]                 
  0001407407a5: mov      rbx, qword ptr [rax + rcx*8]                
  0001407407a9: add      rbx, 0x2e8                                  
  0001407407b0: cmp      qword ptr [rbx], r13                        
  0001407407b3: je       0x14074083c                                 
  0001407407b9: mov      rcx, rbx                                    
  0001407407bc: call     0x1401fcc00                                   ; FUN_1401fcc00 (51B)
  0001407407c1: test     rax, rax                                    
  0001407407c4: je       0x14074083c                                 
  0001407407c6: mov      rcx, rbx                                    
  0001407407c9: call     0x1401f55b0                                   ; FUN_1401f55b0 (66B)
  0001407407ce: mov      ecx, eax                                    
  0001407407d0: call     0x1405a75a0                                 
  0001407407d5: mov      rbp, rax                                    
  0001407407d8: test     rax, rax                                    
  0001407407db: je       0x14074083c                                 
  0001407407dd: mov      rcx, rbx                                    
  0001407407e0: call     0x140573460                                   ; FUN_140573460 (47B)
  0001407407e5: movzx    edx, al                                     
  0001407407e8: mov      rcx, rbp                                    
  0001407407eb: movzx    esi, al                                     
  0001407407ee: call     0x1407833b0                                 
  0001407407f3: cmp      al, 1                                       
  0001407407f5: jne      0x14074083c                                 
  0001407407f7: mov      rcx, rbx                                    
  0001407407fa: call     0x1401f55b0                                   ; FUN_1401f55b0 (66B)
  0001407407ff: cmp      eax, 0x21                                   
  000140740802: jne      0x140740809                                 
  000140740804: test     sil, sil                                    
  000140740807: je       0x14074083c                                 
  000140740809: movzx    r9d, byte ptr [rdi + 0x44]                  
  00014074080e: lea      rcx, [rsp + 0x20]                           
  000140740813: movzx    r8d, sil                                    
  000140740817: mov      rdx, rbx                                    
  00014074081a: call     0x14238e700                                   ; FUN_14238e700 (181B)
  00014074081f: lea      rdx, [rsp + 0x20]                           
  000140740824: mov      rcx, rdi                                    
  000140740827: call     0x140782d90                                   ; FUN_140782d90 (18B)
  00014074082c: mov      rcx, qword ptr [rsp + 0x78]                 
  000140740831: test     rcx, rcx                                    
  000140740834: je       0x14074083c                                 
  000140740836: mov      rax, qword ptr [rcx]                        
  000140740839: call     qword ptr [rax + 0x18]                      
  00014074083c: cmp      qword ptr [rdi + 0x20], r13                 
  000140740840: jne      0x1407408f2                                 
  000140740846: test     r14, r14                                    
  000140740849: je       0x1407408f2                                 
  00014074084f: mov      rax, qword ptr [rdi + 0x68]                 
  000140740853: and      rax, 0xfffffffffffffffc                     
  000140740857: je       0x1407408f2                                 
  00014074085d: mov      ecx, dword ptr [rax + 0x20]                 
  000140740860: call     0x1401cc1c0                                 
  000140740865: test     eax, eax                                    
  000140740867: je       0x1407408f2                                 
  00014074086d: mov      rax, qword ptr [rdi + 0x20]                 
  000140740871: test     rax, rax                                    
  000140740874: je       0x14074087f                                 
  000140740876: mov      rax, qword ptr [rax]                        
  000140740879: and      rax, 0xfffffffffffffffe                     
  00014074087d: jmp      0x140740882                                 
  00014074087f: mov      rax, r13                                    
  000140740882: test     rax, rax                                    
  000140740885: lea      rbx, [rax - 8]                              
  000140740889: cmove    rbx, r13                                    
  00014074088d: cmp      byte ptr [rdi + 0x4a], r13b                 
  000140740891: jle      0x14074089d                                 
  000140740893: mov      eax, r13d                                   
  000140740896: test     rbx, rbx                                    
  000140740899: jne      0x1407408cd                                 
  00014074089b: jmp      0x1407408c8                                 
  00014074089d: test     rbx, rbx                                    
  0001407408a0: je       0x1407408ad                                 
  0001407408a2: mov      rax, qword ptr [rbx]                        
  0001407408a5: mov      rcx, rbx                                    
  0001407408a8: call     qword ptr [rax + 0x48]                      
  0001407408ab: jmp      0x1407408cd                                 
  0001407408ad: test     byte ptr [rdi + 0x32], 0x20                 
  0001407408b1: mov      eax, 8                                      
  0001407408b6: cmove    r15, rax                                    
  0001407408ba: mov      rax, qword ptr [r15 + rdi]                  
  0001407408be: shl      rax, 5                                      
  0001407408c2: mov      eax, dword ptr [rax + 0x110]                
  0001407408c8: cmp      eax, 1                                      
  0001407408cb: jg       0x1407408d7                                 
  0001407408cd: cmp      rbx, r14                                    
  0001407408d0: jne      0x1407408f2                                 
  0001407408d2: cmp      eax, r12d                                   
  0001407408d5: jle      0x1407408f2                                 
  0001407408d7: mov      rdx, rbx                                    
  0001407408da: mov      rcx, rdi                                    
  0001407408dd: call     0x14073e680                                   ; FUN_14073e680 (31B)
  0001407408e2: test     rax, rax                                    
  0001407408e5: je       0x1407408f2                                 
  0001407408e7: mov      rdx, rax                                    
  0001407408ea: mov      rcx, rdi                                    
  0001407408ed: call     0x14073e810                                   ; FUN_14073e810 (27B)
  0001407408f2: add      dword ptr [rip + 0x3c29ce7], -1               ; 0x14436a5e0 DAT_14436a5e0 (.bss)
  0001407408f9: mov      r15, qword ptr [rsp + 0x90]                 
  000140740901: mov      r14, qword ptr [rsp + 0x98]                 
  000140740909: mov      r12, qword ptr [rsp + 0xa0]                 
  000140740911: mov      rdi, qword ptr [rsp + 0xa8]                 
  000140740919: mov      rsi, qword ptr [rsp + 0xd0]                 
  000140740921: mov      rbp, qword ptr [rsp + 0xc8]                 
  000140740929: jne      0x14074096e                                 

=== FUN_140741576 @ 0x140741576 [0x140741576..0x1407418ea, total=884B, showing=884B] ===
  000140741576: mov      qword ptr [rsp + 0x20], r15                 
  00014074157b: jne      0x1407417cf                                 
  000140741581: mov      rax, qword ptr [rsi + 0x20]                 
  000140741585: test     rax, rax                                    
  000140741588: je       0x1407417cf                                 
  00014074158e: mov      r15, qword ptr [rax]                        
  000140741591: and      r15, 0xfffffffffffffffe                     
  000140741595: lea      r15, [r15 - 8]                              
  000140741599: cmove    r15, r12                                    
  00014074159d: test     r15, r15                                    
  0001407415a0: je       0x1407417cf                                 
  0001407415a6: mov      rax, qword ptr [r15]                        
  0001407415a9: mov      rcx, r15                                    
  0001407415ac: call     qword ptr [rax]                             
  0001407415ae: cmp      eax, 0x16                                   
  0001407415b1: jne      0x1407415ba                                 
  0001407415b3: test     byte ptr [r15 + 0x1d], 0x10                 
  0001407415b8: jne      0x1407415f9                                 
  0001407415ba: test     byte ptr [r15 + 8], 1                       
  0001407415bf: jne      0x1407417cf                                 
  0001407415c5: mov      rax, qword ptr [r15 + 8]                    
  0001407415c9: test     rax, rax                                    
  0001407415cc: lea      r15, [rax - 8]                              
  0001407415d0: cmove    r15, r12                                    
  0001407415d4: test     r15, r15                                    
  0001407415d7: je       0x1407417cf                                 
  0001407415dd: mov      rax, qword ptr [r15]                        
  0001407415e0: mov      rcx, r15                                    
  0001407415e3: call     qword ptr [rax]                             
  0001407415e5: cmp      eax, 0x16                                   
  0001407415e8: jne      0x1407417cf                                 
  0001407415ee: test     byte ptr [r15 + 0x1d], 0x10                 
  0001407415f3: je       0x1407417cf                                 
  0001407415f9: mov      rcx, qword ptr [rsi + 0x20]                 
  0001407415fd: test     rcx, rcx                                    
  000140741600: je       0x14074161a                                 
  000140741602: mov      rax, qword ptr [rcx]                        
  000140741605: and      rax, 0xfffffffffffffffe                     
  000140741609: lea      rax, [rax - 8]                              
  00014074160d: cmove    rax, r12                                    
  000140741611: cmp      r15, rax                                    
  000140741614: je       0x1407417cf                                 
  00014074161a: lea      rcx, [r15 + 0x50]                           
  00014074161e: lea      rdx, [rbp + 0x30]                           
  000140741622: call     0x14054ce40                                   ; FUN_14054ce40 (476B)
  000140741627: lea      rdx, [rbp + 0x20]                           
  00014074162b: mov      rcx, rsi                                    
  00014074162e: call     0x14057c630                                   ; FUN_14057c630 (239B)
  000140741633: mov      ebx, dword ptr [rax]                        
  000140741635: movzx    eax, byte ptr [rsi + 0x32]                  
  000140741639: add      ebx, ebx                                    
  00014074163b: and      eax, 1                                      
  00014074163e: mov      rax, qword ptr [rsi + rax*8 + 8]            
  000140741643: mov      rcx, rax                                    
  000140741646: shl      rax, 5                                      
  00014074164a: shr      rcx, 0x3b                                   
  00014074164e: mov      rax, qword ptr [rax + 0x18]                 
  000140741652: mov      rcx, qword ptr [rax + rcx*8]                
  000140741656: mov      eax, dword ptr [rcx + 0x404]                
  00014074165c: test     eax, eax                                    
  00014074165e: jns      0x140741672                                 
  000140741660: call     0x14055b270                                 
  000140741665: mov      rcx, qword ptr [rax]                        
  000140741668: shl      rcx, 5                                      
  00014074166c: mov      eax, dword ptr [rcx + 0x9c]                 
  000140741672: add      ebx, eax                                    
  000140741674: mov      qword ptr [rbp + 0x28], r12                 
  000140741678: mov      eax, dword ptr [rip + 0x384de22]              ; 0x143f8f4a0 DAT_143f8f4a0 (.bss)
  00014074167e: lea      rdx, [rsi + 0x110]                          
  000140741685: cmp      eax, 0xf                                    
  000140741688: ja       0x14074175c                                 
  00014074168e: lea      r8, [rip - 0x741695]                          ; 0x140000000 
  000140741695: mov      ecx, dword ptr [r8 + rax*4 + 0x741950]      
  00014074169d: add      rcx, r8                                     
  0001407416a0: jmp      rcx                                         
  0001407416a2: lea      rcx, [rbp + 0x28]                           
  0001407416a6: ... [16-way coord transform switch -> 0x1401ade70] ...
  00014074175c: mov      eax, dword ptr [rbp + 0x2c]                 
  00014074175f: sub      eax, dword ptr [rbp + 0x34]                 
  000140741762: movsxd   rcx, eax                                    
  000140741765: mov      eax, dword ptr [rbp + 0x28]                 
  000140741768: sub      eax, dword ptr [rbp + 0x30]                 
  00014074176b: movsxd   rdx, eax                                    
  00014074176e: imul     rdx, rdx                                    
  000140741772: imul     rcx, rcx                                    
  000140741776: movsxd   rax, ebx                                    
  000140741779: imul     rax, rax                                    
  00014074177d: add      rdx, rcx                                    
  000140741780: cmp      rdx, rax                                    
  000140741783: jbe      0x1407417cf                                 
  000140741785: or       byte ptr [r15 + 0x1d], 0x20                 
  00014074178a: mov      rdx, qword ptr [rsi + 0x20]                 
  00014074178e: test     rdx, rdx                                    
  000140741791: je       0x1407417c2                                 
  000140741793: mov      rcx, qword ptr [rdx]                        
  000140741796: and      rcx, 0xfffffffffffffffe                     
  00014074179a: je       0x1407417c2                                 
  00014074179c: test     byte ptr [rcx], 1                           
  00014074179f: je       0x1407417b5                                 
  0001407417a1: mov      qword ptr [rsi + 0x20], r12                 
  0001407417a5: mov      qword ptr [rcx], r12                        
  0001407417a8: mov      rcx, r14                                    
  0001407417ab: call     0x14059bf10                                   ; FUN_14059bf10 (45B)
  0001407417b0: jmp      0x140741887                                 
  0001407417b5: mov      rax, qword ptr [rcx]                        
  0001407417b8: or       rax, 1                                      
  0001407417bc: mov      qword ptr [rdx], rax                        
  0001407417bf: mov      qword ptr [rcx], r12                        
  0001407417c2: mov      rcx, r14                                    
  0001407417c5: call     0x14059bf10                                   ; FUN_14059bf10 (45B)
  0001407417ca: jmp      0x140741887                                 
  0001407417cf: mov      rax, qword ptr [r14]                        
  0001407417d2: mov      rcx, r14                                    
  0001407417d5: call     qword ptr [rax + 0xf8]                      
  0001407417db: test     al, al                                      
  0001407417dd: jne      0x140741841                                 
  0001407417df: test     byte ptr [r14 + 0x1c], 8                    
  0001407417e4: je       0x1407418e5                                 
  0001407417ea: cmp      byte ptr [rsi + 0x4d], r12b                 
  0001407417ee: jg       0x1407418e5                                 
  0001407417f4: cmp      byte ptr [rsi + 0x4c], r12b                 
  0001407417f8: jg       0x1407418e5                                 
  0001407417fe: test     byte ptr [rsi + 0x34], 1                    
  000140741802: jne      0x1407418e5                                 
  000140741808: mov      rax, qword ptr [r14]                        
  00014074180b: mov      rcx, r14                                    
  00014074180e: call     qword ptr [rax + 0x60]                      
  000140741811: test     al, al                                      
  000140741813: jne      0x1407418e5                                 
  000140741819: mov      rdx, qword ptr [rsi + 0x20]                 
  00014074181d: test     rdx, rdx                                    
  000140741820: je       0x1407417c2                                 
  000140741822: mov      rcx, qword ptr [rdx]                        
  000140741825: and      rcx, 0xfffffffffffffffe                     
  000140741829: je       0x1407417c2                                 
  00014074182b: test     byte ptr [rcx], 1                           
  00014074182e: je       0x1407417b5                                 
  000140741830: mov      qword ptr [rsi + 0x20], r12                 
  000140741834: mov      qword ptr [rcx], r12                        
  000140741837: mov      rcx, r14                                    
  00014074183a: call     0x14059bf10                                   ; FUN_14059bf10 (45B)
  00014074183f: jmp      0x140741887                                 
  000140741841: mov      rdx, qword ptr [rsi + 0x20]                 
  000140741845: test     rdx, rdx                                    
  000140741848: je       0x1407418be                                 
  00014074184a: mov      rax, qword ptr [rdx]                        
  00014074184d: and      rax, 0xfffffffffffffffe                     
  000140741851: lea      rax, [rax - 8]                              
  000140741855: cmove    rax, r12                                    
  000140741859: cmp      r14, rax                                    
  00014074185c: jne      0x1407418be                                 
  00014074185e: mov      rcx, qword ptr [rdx]                        
  000140741861: and      rcx, 0xfffffffffffffffe                     
  000140741865: je       0x14074187f                                 
  000140741867: test     byte ptr [rcx], 1                           
  00014074186a: je       0x140741872                                 
  00014074186c: mov      qword ptr [rsi + 0x20], r12                 
  000140741870: jmp      0x14074187c                                 
  000140741872: mov      rax, qword ptr [rcx]                        
  000140741875: or       rax, 1                                      
  000140741879: mov      qword ptr [rdx], rax                        
  00014074187c: mov      qword ptr [rcx], r12                        
  00014074187f: mov      rcx, r14                                    
  000140741882: call     0x14059bf40                                   ; FUN_14059bf40 (62B)
  000140741887: mov      rax, qword ptr [rip + 0x3c28d5a]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  00014074188e: add      r14, 8                                      
  000140741892: mov      rdx, r14                                    
  000140741895: or       rdx, 1                                      
  000140741899: test     rax, rax                                    
  00014074189c: je       0x1407418b4                                 
  00014074189e: mov      rcx, qword ptr [rax]                        
  0001407418a1: and      rcx, 0xfffffffffffffffe                     
  0001407418a5: mov      qword ptr [r14], rcx                        
  0001407418a8: mov      rax, qword ptr [rip + 0x3c28d39]              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  0001407418af: mov      qword ptr [rax], rdx                        
  0001407418b2: jmp      0x1407418be                                 
  0001407418b4: mov      qword ptr [rip + 0x3c28d2d], r14              ; 0x14436a5e8 DAT_14436a5e8 (.bss)
  0001407418bb: mov      qword ptr [r14], rdx                        
  0001407418be: mov      rcx, qword ptr [rsi + 0x20]                 
  0001407418c2: test     rcx, rcx                                    
  0001407418c5: je       0x1407418e5                                 
  0001407418c7: mov      rax, qword ptr [rcx]                        
  0001407418ca: and      rax, 0xfffffffffffffffe                     
  0001407418ce: lea      rax, [rax - 8]                              
  0001407418d2: cmove    rax, r12                                    
  0001407418d6: test     rax, rax                                    
  0001407418d9: je       0x1407418e5                                 
  0001407418db: mov      dl, 1                                       
  0001407418dd: mov      rcx, rsi                                    
  0001407418e0: call     0x14073ffc0                                   ; FUN_14073ffc0 (14B)
  0001407418e5: mov      r15, qword ptr [rsp + 0x20]                 
