
=== FUN_1408f0c70 @ 0x1408f0c70 [0x1408f0c70..0x1408f0c9b, total=43B, showing=43B] ===
  0001408f0c70: push     rbx                                         
  0001408f0c72: sub      rsp, 0x20                                   
  0001408f0c76: lea      rbx, [rcx + 0x54]                           
  0001408f0c7a: mov      rcx, rbx                                    
  0001408f0c7d: call     0x1405c33b0                                 
  0001408f0c82: test     rax, rax                                    
  0001408f0c85: je       0x1408f0c8f                                 
  0001408f0c87: mov      rcx, rax                                    
  0001408f0c8a: call     0x1405c3430                                   ; FUN_1405c3430 (21B)
  0001408f0c8f: mov      dword ptr [rbx], 0                          
  0001408f0c95: add      rsp, 0x20                                   
  0001408f0c99: pop      rbx                                         
  0001408f0c9a: ret                                                  
