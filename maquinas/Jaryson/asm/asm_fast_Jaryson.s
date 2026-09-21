
matmul_fast:     file format elf64-x86-64


Disassembly of section .init:

0000000000001000 <_init>:
    1000:	f3 0f 1e fa          	endbr64
    1004:	48 83 ec 08          	sub    rsp,0x8
    1008:	48 8b 05 d9 3f 00 00 	mov    rax,QWORD PTR [rip+0x3fd9]        # 4fe8 <__gmon_start__>
    100f:	48 85 c0             	test   rax,rax
    1012:	74 02                	je     1016 <_init+0x16>
    1014:	ff d0                	call   rax
    1016:	48 83 c4 08          	add    rsp,0x8
    101a:	c3                   	ret

Disassembly of section .plt:

0000000000001020 <.plt>:
    1020:	ff 35 52 3f 00 00    	push   QWORD PTR [rip+0x3f52]        # 4f78 <_GLOBAL_OFFSET_TABLE_+0x8>
    1026:	ff 25 54 3f 00 00    	jmp    QWORD PTR [rip+0x3f54]        # 4f80 <_GLOBAL_OFFSET_TABLE_+0x10>
    102c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    1030:	f3 0f 1e fa          	endbr64
    1034:	68 00 00 00 00       	push   0x0
    1039:	e9 e2 ff ff ff       	jmp    1020 <_init+0x20>
    103e:	66 90                	xchg   ax,ax
    1040:	f3 0f 1e fa          	endbr64
    1044:	68 01 00 00 00       	push   0x1
    1049:	e9 d2 ff ff ff       	jmp    1020 <_init+0x20>
    104e:	66 90                	xchg   ax,ax
    1050:	f3 0f 1e fa          	endbr64
    1054:	68 02 00 00 00       	push   0x2
    1059:	e9 c2 ff ff ff       	jmp    1020 <_init+0x20>
    105e:	66 90                	xchg   ax,ax
    1060:	f3 0f 1e fa          	endbr64
    1064:	68 03 00 00 00       	push   0x3
    1069:	e9 b2 ff ff ff       	jmp    1020 <_init+0x20>
    106e:	66 90                	xchg   ax,ax
    1070:	f3 0f 1e fa          	endbr64
    1074:	68 04 00 00 00       	push   0x4
    1079:	e9 a2 ff ff ff       	jmp    1020 <_init+0x20>
    107e:	66 90                	xchg   ax,ax
    1080:	f3 0f 1e fa          	endbr64
    1084:	68 05 00 00 00       	push   0x5
    1089:	e9 92 ff ff ff       	jmp    1020 <_init+0x20>
    108e:	66 90                	xchg   ax,ax
    1090:	f3 0f 1e fa          	endbr64
    1094:	68 06 00 00 00       	push   0x6
    1099:	e9 82 ff ff ff       	jmp    1020 <_init+0x20>
    109e:	66 90                	xchg   ax,ax
    10a0:	f3 0f 1e fa          	endbr64
    10a4:	68 07 00 00 00       	push   0x7
    10a9:	e9 72 ff ff ff       	jmp    1020 <_init+0x20>
    10ae:	66 90                	xchg   ax,ax
    10b0:	f3 0f 1e fa          	endbr64
    10b4:	68 08 00 00 00       	push   0x8
    10b9:	e9 62 ff ff ff       	jmp    1020 <_init+0x20>
    10be:	66 90                	xchg   ax,ax
    10c0:	f3 0f 1e fa          	endbr64
    10c4:	68 09 00 00 00       	push   0x9
    10c9:	e9 52 ff ff ff       	jmp    1020 <_init+0x20>
    10ce:	66 90                	xchg   ax,ax

Disassembly of section .plt.got:

00000000000010d0 <__cxa_finalize@plt>:
    10d0:	f3 0f 1e fa          	endbr64
    10d4:	ff 25 1e 3f 00 00    	jmp    QWORD PTR [rip+0x3f1e]        # 4ff8 <__cxa_finalize@GLIBC_2.2.5>
    10da:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .plt.sec:

00000000000010e0 <free@plt>:
    10e0:	f3 0f 1e fa          	endbr64
    10e4:	ff 25 9e 3e 00 00    	jmp    QWORD PTR [rip+0x3e9e]        # 4f88 <free@GLIBC_2.2.5>
    10ea:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000010f0 <fread@plt>:
    10f0:	f3 0f 1e fa          	endbr64
    10f4:	ff 25 96 3e 00 00    	jmp    QWORD PTR [rip+0x3e96]        # 4f90 <fread@GLIBC_2.2.5>
    10fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001100 <clock_gettime@plt>:
    1100:	f3 0f 1e fa          	endbr64
    1104:	ff 25 8e 3e 00 00    	jmp    QWORD PTR [rip+0x3e8e]        # 4f98 <clock_gettime@GLIBC_2.17>
    110a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001110 <fclose@plt>:
    1110:	f3 0f 1e fa          	endbr64
    1114:	ff 25 86 3e 00 00    	jmp    QWORD PTR [rip+0x3e86]        # 4fa0 <fclose@GLIBC_2.2.5>
    111a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001120 <__stack_chk_fail@plt>:
    1120:	f3 0f 1e fa          	endbr64
    1124:	ff 25 7e 3e 00 00    	jmp    QWORD PTR [rip+0x3e7e]        # 4fa8 <__stack_chk_fail@GLIBC_2.4>
    112a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001130 <__printf_chk@plt>:
    1130:	f3 0f 1e fa          	endbr64
    1134:	ff 25 76 3e 00 00    	jmp    QWORD PTR [rip+0x3e76]        # 4fb0 <__printf_chk@GLIBC_2.3.4>
    113a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001140 <fopen@plt>:
    1140:	f3 0f 1e fa          	endbr64
    1144:	ff 25 6e 3e 00 00    	jmp    QWORD PTR [rip+0x3e6e]        # 4fb8 <fopen@GLIBC_2.2.5>
    114a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001150 <fwrite@plt>:
    1150:	f3 0f 1e fa          	endbr64
    1154:	ff 25 66 3e 00 00    	jmp    QWORD PTR [rip+0x3e66]        # 4fc0 <fwrite@GLIBC_2.2.5>
    115a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001160 <__fprintf_chk@plt>:
    1160:	f3 0f 1e fa          	endbr64
    1164:	ff 25 5e 3e 00 00    	jmp    QWORD PTR [rip+0x3e5e]        # 4fc8 <__fprintf_chk@GLIBC_2.3.4>
    116a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001170 <posix_memalign@plt>:
    1170:	f3 0f 1e fa          	endbr64
    1174:	ff 25 56 3e 00 00    	jmp    QWORD PTR [rip+0x3e56]        # 4fd0 <posix_memalign@GLIBC_2.2.5>
    117a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .text:

0000000000001180 <main>:
    1180:	f3 0f 1e fa          	endbr64
    1184:	4c 8d 54 24 08       	lea    r10,[rsp+0x8]
    1189:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
    118d:	41 ff 72 f8          	push   QWORD PTR [r10-0x8]
    1191:	55                   	push   rbp
    1192:	48 89 e5             	mov    rbp,rsp
    1195:	41 57                	push   r15
    1197:	41 56                	push   r14
    1199:	41 55                	push   r13
    119b:	41 54                	push   r12
    119d:	41 52                	push   r10
    119f:	53                   	push   rbx
    11a0:	48 89 f3             	mov    rbx,rsi
    11a3:	48 81 ec 20 01 00 00 	sub    rsp,0x120
    11aa:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    11b1:	00 00 
    11b3:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
    11b7:	31 c0                	xor    eax,eax
    11b9:	83 ff 04             	cmp    edi,0x4
    11bc:	74 4a                	je     1208 <main+0x88>
    11be:	48 8b 0e             	mov    rcx,QWORD PTR [rsi]
    11c1:	48 8b 3d 58 3e 00 00 	mov    rdi,QWORD PTR [rip+0x3e58]        # 5020 <stderr@GLIBC_2.2.5>
    11c8:	48 8d 15 39 1e 00 00 	lea    rdx,[rip+0x1e39]        # 3008 <_IO_stdin_used+0x8>
    11cf:	be 02 00 00 00       	mov    esi,0x2
    11d4:	e8 87 ff ff ff       	call   1160 <__fprintf_chk@plt>
    11d9:	bb 01 00 00 00       	mov    ebx,0x1
    11de:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    11e2:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    11e9:	00 00 
    11eb:	0f 85 64 0a 00 00    	jne    1c55 <main+0xad5>
    11f1:	48 8d 65 d0          	lea    rsp,[rbp-0x30]
    11f5:	89 d8                	mov    eax,ebx
    11f7:	5b                   	pop    rbx
    11f8:	41 58                	pop    r8
    11fa:	41 5c                	pop    r12
    11fc:	41 5d                	pop    r13
    11fe:	41 5e                	pop    r14
    1200:	41 5f                	pop    r15
    1202:	5d                   	pop    rbp
    1203:	49 8d 60 f8          	lea    rsp,[r8-0x8]
    1207:	c3                   	ret
    1208:	48 8d 75 b0          	lea    rsi,[rbp-0x50]
    120c:	bf 01 00 00 00       	mov    edi,0x1
    1211:	48 89 b5 10 ff ff ff 	mov    QWORD PTR [rbp-0xf0],rsi
    1218:	e8 e3 fe ff ff       	call   1100 <clock_gettime@plt>
    121d:	48 8b 45 b0          	mov    rax,QWORD PTR [rbp-0x50]
    1221:	48 8b 55 b8          	mov    rdx,QWORD PTR [rbp-0x48]
    1225:	48 8d b5 70 ff ff ff 	lea    rsi,[rbp-0x90]
    122c:	48 8b 7b 08          	mov    rdi,QWORD PTR [rbx+0x8]
    1230:	48 89 b5 08 ff ff ff 	mov    QWORD PTR [rbp-0xf8],rsi
    1237:	48 89 85 00 ff ff ff 	mov    QWORD PTR [rbp-0x100],rax
    123e:	48 89 95 f8 fe ff ff 	mov    QWORD PTR [rbp-0x108],rdx
    1245:	e8 06 0c 00 00       	call   1e50 <matrix_load_bin>
    124a:	85 c0                	test   eax,eax
    124c:	75 8b                	jne    11d9 <main+0x59>
    124e:	48 8b 7b 10          	mov    rdi,QWORD PTR [rbx+0x10]
    1252:	48 8d 75 90          	lea    rsi,[rbp-0x70]
    1256:	48 89 b5 e0 fe ff ff 	mov    QWORD PTR [rbp-0x120],rsi
    125d:	e8 ee 0b 00 00       	call   1e50 <matrix_load_bin>
    1262:	85 c0                	test   eax,eax
    1264:	0f 85 8b 00 00 00    	jne    12f5 <main+0x175>
    126a:	48 8b b5 10 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf0]
    1271:	bf 01 00 00 00       	mov    edi,0x1
    1276:	e8 85 fe ff ff       	call   1100 <clock_gettime@plt>
    127b:	4c 8b a5 78 ff ff ff 	mov    r12,QWORD PTR [rbp-0x88]
    1282:	4c 8b 4d 90          	mov    r9,QWORD PTR [rbp-0x70]
    1286:	48 8b 4d b0          	mov    rcx,QWORD PTR [rbp-0x50]
    128a:	48 8b 7d b8          	mov    rdi,QWORD PTR [rbp-0x48]
    128e:	4c 8b 9d 70 ff ff ff 	mov    r11,QWORD PTR [rbp-0x90]
    1295:	4d 39 e1             	cmp    r9,r12
    1298:	4c 8b 45 98          	mov    r8,QWORD PTR [rbp-0x68]
    129c:	48 89 8d d8 fe ff ff 	mov    QWORD PTR [rbp-0x128],rcx
    12a3:	48 89 bd d0 fe ff ff 	mov    QWORD PTR [rbp-0x130],rdi
    12aa:	4c 89 9d 38 ff ff ff 	mov    QWORD PTR [rbp-0xc8],r11
    12b1:	74 53                	je     1306 <main+0x186>
    12b3:	52                   	push   rdx
    12b4:	48 8b 3d 65 3d 00 00 	mov    rdi,QWORD PTR [rip+0x3d65]        # 5020 <stderr@GLIBC_2.2.5>
    12bb:	4c 89 d9             	mov    rcx,r11
    12be:	be 02 00 00 00       	mov    esi,0x2
    12c3:	41 50                	push   r8
    12c5:	48 8d 15 74 1d 00 00 	lea    rdx,[rip+0x1d74]        # 3040 <_IO_stdin_used+0x40>
    12cc:	4d 89 e0             	mov    r8,r12
    12cf:	31 c0                	xor    eax,eax
    12d1:	e8 8a fe ff ff       	call   1160 <__fprintf_chk@plt>
    12d6:	48 8b bd 08 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf8]
    12dd:	e8 0e 0b 00 00       	call   1df0 <matrix_free>
    12e2:	48 8b bd e0 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x120]
    12e9:	e8 02 0b 00 00       	call   1df0 <matrix_free>
    12ee:	59                   	pop    rcx
    12ef:	5e                   	pop    rsi
    12f0:	e9 e4 fe ff ff       	jmp    11d9 <main+0x59>
    12f5:	48 8b bd 08 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf8]
    12fc:	e8 ef 0a 00 00       	call   1df0 <matrix_free>
    1301:	e9 d3 fe ff ff       	jmp    11d9 <main+0x59>
    1306:	c5 fa 7e b5 38 ff ff 	vmovq  xmm6,QWORD PTR [rbp-0xc8]
    130d:	ff 
    130e:	4c 89 c6             	mov    rsi,r8
    1311:	4c 89 a5 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],r12
    1318:	4c 89 85 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],r8
    131f:	c4 c1 f9 7e f7       	vmovq  r15,xmm6
    1324:	c4 c3 c9 22 c0 01    	vpinsrq xmm0,xmm6,r8,0x1
    132a:	4c 89 ff             	mov    rdi,r15
    132d:	c5 f9 7f 45 b0       	vmovdqa XMMWORD PTR [rbp-0x50],xmm0
    1332:	e8 39 0a 00 00       	call   1d70 <matrix_alloc_aligned>
    1337:	4c 8b 85 58 ff ff ff 	mov    r8,QWORD PTR [rbp-0xa8]
    133e:	48 85 c0             	test   rax,rax
    1341:	48 89 45 c0          	mov    QWORD PTR [rbp-0x40],rax
    1345:	49 89 c4             	mov    r12,rax
    1348:	0f 84 c9 08 00 00    	je     1c17 <main+0xa97>
    134e:	4d 89 fd             	mov    r13,r15
    1351:	45 31 db             	xor    r11d,r11d
    1354:	4c 8b bd 50 ff ff ff 	mov    r15,QWORD PTR [rbp-0xb0]
    135b:	4d 0f af e8          	imul   r13,r8
    135f:	eb 2b                	jmp    138c <main+0x20c>
    1361:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
    1368:	00 00 
    136a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1371:	00 00 00 00 
    1375:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    137c:	00 00 00 00 
    1380:	43 c7 04 9c 00 00 00 	mov    DWORD PTR [r12+r11*4],0x0
    1387:	00 
    1388:	49 83 c3 01          	add    r11,0x1
    138c:	4d 39 dd             	cmp    r13,r11
    138f:	75 ef                	jne    1380 <main+0x200>
    1391:	4c 8b 4d 80          	mov    r9,QWORD PTR [rbp-0x80]
    1395:	bf 01 00 00 00       	mov    edi,0x1
    139a:	48 8d b5 60 ff ff ff 	lea    rsi,[rbp-0xa0]
    13a1:	4c 89 bd 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],r15
    13a8:	4c 89 85 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],r8
    13af:	4c 8b 6d a0          	mov    r13,QWORD PTR [rbp-0x60]
    13b3:	4c 89 8d f0 fe ff ff 	mov    QWORD PTR [rbp-0x110],r9
    13ba:	48 89 b5 c8 fe ff ff 	mov    QWORD PTR [rbp-0x138],rsi
    13c1:	e8 3a fd ff ff       	call   1100 <clock_gettime@plt>
    13c6:	4c 8b 85 58 ff ff ff 	mov    r8,QWORD PTR [rbp-0xa8]
    13cd:	45 31 db             	xor    r11d,r11d
    13d0:	4c 8b 95 60 ff ff ff 	mov    r10,QWORD PTR [rbp-0xa0]
    13d7:	48 c7 c1 fc ff ff ff 	mov    rcx,0xfffffffffffffffc
    13de:	48 8b 85 68 ff ff ff 	mov    rax,QWORD PTR [rbp-0x98]
    13e5:	45 31 c9             	xor    r9d,r9d
    13e8:	4c 89 a5 18 ff ff ff 	mov    QWORD PTR [rbp-0xe8],r12
    13ef:	49 8d 50 ff          	lea    rdx,[r8-0x1]
    13f3:	4c 89 c6             	mov    rsi,r8
    13f6:	4c 29 e9             	sub    rcx,r13
    13f9:	4c 89 95 c0 fe ff ff 	mov    QWORD PTR [rbp-0x140],r10
    1400:	48 c1 ee 03          	shr    rsi,0x3
    1404:	48 89 95 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],rdx
    140b:	4e 8d 3c 85 00 00 00 	lea    r15,[r8*4+0x0]
    1412:	00 
    1413:	48 89 8d e8 fe ff ff 	mov    QWORD PTR [rbp-0x118],rcx
    141a:	48 c1 e6 05          	shl    rsi,0x5
    141e:	48 8b 8d 48 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xb8]
    1425:	48 89 85 b8 fe ff ff 	mov    QWORD PTR [rbp-0x148],rax
    142c:	49 89 f6             	mov    r14,rsi
    142f:	4c 89 e0             	mov    rax,r12
    1432:	48 89 9d b0 fe ff ff 	mov    QWORD PTR [rbp-0x150],rbx
    1439:	31 db                	xor    ebx,ebx
    143b:	4c 3b 8d 38 ff ff ff 	cmp    r9,QWORD PTR [rbp-0xc8]
    1442:	0f 84 4f 05 00 00    	je     1997 <main+0x817>
    1448:	48 85 c9             	test   rcx,rcx
    144b:	4e 8d 24 38          	lea    r12,[rax+r15*1]
    144f:	0f 84 04 05 00 00    	je     1959 <main+0x7d9>
    1455:	4d 85 c0             	test   r8,r8
    1458:	0f 84 64 07 00 00    	je     1bc2 <main+0xa42>
    145e:	48 8b bd f0 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x110]
    1465:	4c 89 ea             	mov    rdx,r13
    1468:	4e 8d 24 38          	lea    r12,[rax+r15*1]
    146c:	4c 8b 95 e8 fe ff ff 	mov    r10,QWORD PTR [rbp-0x118]
    1473:	4c 89 8d 30 ff ff ff 	mov    QWORD PTR [rbp-0xd0],r9
    147a:	48 8d 34 9f          	lea    rsi,[rdi+rbx*4]
    147e:	48 01 cb             	add    rbx,rcx
    1481:	48 89 8d 28 ff ff ff 	mov    QWORD PTR [rbp-0xd8],rcx
    1488:	49 01 c2             	add    r10,rax
    148b:	48 89 9d 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],rbx
    1492:	48 8d 3c 9f          	lea    rdi,[rdi+rbx*4]
    1496:	48 89 bd 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],rdi
    149d:	31 ff                	xor    edi,edi
    149f:	48 83 bd 50 ff ff ff 	cmp    QWORD PTR [rbp-0xb0],0x2
    14a6:	02 
    14a7:	c5 fa 10 0e          	vmovss xmm1,DWORD PTR [rsi]
    14ab:	0f 86 ed 02 00 00    	jbe    179e <main+0x61e>
    14b1:	49 83 fa 18          	cmp    r10,0x18
    14b5:	4c 89 a5 40 ff ff ff 	mov    QWORD PTR [rbp-0xc0],r12
    14bc:	4c 8b a5 18 ff ff ff 	mov    r12,QWORD PTR [rbp-0xe8]
    14c3:	4c 89 b5 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],r14
    14ca:	0f 86 c0 02 00 00    	jbe    1790 <main+0x610>
    14d0:	48 83 bd 50 ff ff ff 	cmp    QWORD PTR [rbp-0xb0],0x6
    14d7:	06 
    14d8:	0f 86 af 04 00 00    	jbe    198d <main+0x80d>
    14de:	4c 8b b5 58 ff ff ff 	mov    r14,QWORD PTR [rbp-0xa8]
    14e5:	45 31 c9             	xor    r9d,r9d
    14e8:	c4 62 7d 18 f9       	vbroadcastss ymm15,xmm1
    14ed:	49 8d 5e e0          	lea    rbx,[r14-0x20]
    14f1:	48 c1 eb 05          	shr    rbx,0x5
    14f5:	48 83 c3 01          	add    rbx,0x1
    14f9:	83 e3 07             	and    ebx,0x7
    14fc:	0f 84 d0 00 00 00    	je     15d2 <main+0x452>
    1502:	48 83 fb 01          	cmp    rbx,0x1
    1506:	0f 84 a3 00 00 00    	je     15af <main+0x42f>
    150c:	48 83 fb 02          	cmp    rbx,0x2
    1510:	0f 84 83 00 00 00    	je     1599 <main+0x419>
    1516:	48 83 fb 03          	cmp    rbx,0x3
    151a:	74 67                	je     1583 <main+0x403>
    151c:	48 83 fb 04          	cmp    rbx,0x4
    1520:	74 4b                	je     156d <main+0x3ed>
    1522:	48 83 fb 05          	cmp    rbx,0x5
    1526:	74 2f                	je     1557 <main+0x3d7>
    1528:	48 83 fb 06          	cmp    rbx,0x6
    152c:	74 13                	je     1541 <main+0x3c1>
    152e:	c5 fc 10 32          	vmovups ymm6,YMMWORD PTR [rdx]
    1532:	c4 e2 05 a8 30       	vfmadd213ps ymm6,ymm15,YMMWORD PTR [rax]
    1537:	41 b9 20 00 00 00    	mov    r9d,0x20
    153d:	c5 fc 11 30          	vmovups YMMWORD PTR [rax],ymm6
    1541:	c4 21 7c 10 04 0a    	vmovups ymm8,YMMWORD PTR [rdx+r9*1]
    1547:	c4 22 05 a8 04 08    	vfmadd213ps ymm8,ymm15,YMMWORD PTR [rax+r9*1]
    154d:	c4 21 7c 11 04 08    	vmovups YMMWORD PTR [rax+r9*1],ymm8
    1553:	49 83 c1 20          	add    r9,0x20
    1557:	c4 a1 7c 10 04 0a    	vmovups ymm0,YMMWORD PTR [rdx+r9*1]
    155d:	c4 a2 05 a8 04 08    	vfmadd213ps ymm0,ymm15,YMMWORD PTR [rax+r9*1]
    1563:	c4 a1 7c 11 04 08    	vmovups YMMWORD PTR [rax+r9*1],ymm0
    1569:	49 83 c1 20          	add    r9,0x20
    156d:	c4 a1 7c 10 14 0a    	vmovups ymm2,YMMWORD PTR [rdx+r9*1]
    1573:	c4 a2 05 a8 14 08    	vfmadd213ps ymm2,ymm15,YMMWORD PTR [rax+r9*1]
    1579:	c4 a1 7c 11 14 08    	vmovups YMMWORD PTR [rax+r9*1],ymm2
    157f:	49 83 c1 20          	add    r9,0x20
    1583:	c4 a1 7c 10 24 0a    	vmovups ymm4,YMMWORD PTR [rdx+r9*1]
    1589:	c4 a2 05 a8 24 08    	vfmadd213ps ymm4,ymm15,YMMWORD PTR [rax+r9*1]
    158f:	c4 a1 7c 11 24 08    	vmovups YMMWORD PTR [rax+r9*1],ymm4
    1595:	49 83 c1 20          	add    r9,0x20
    1599:	c4 a1 7c 10 2c 0a    	vmovups ymm5,YMMWORD PTR [rdx+r9*1]
    159f:	c4 a2 05 a8 2c 08    	vfmadd213ps ymm5,ymm15,YMMWORD PTR [rax+r9*1]
    15a5:	c4 a1 7c 11 2c 08    	vmovups YMMWORD PTR [rax+r9*1],ymm5
    15ab:	49 83 c1 20          	add    r9,0x20
    15af:	c4 21 7c 10 0c 0a    	vmovups ymm9,YMMWORD PTR [rdx+r9*1]
    15b5:	c4 22 05 a8 0c 08    	vfmadd213ps ymm9,ymm15,YMMWORD PTR [rax+r9*1]
    15bb:	c4 21 7c 11 0c 08    	vmovups YMMWORD PTR [rax+r9*1],ymm9
    15c1:	49 83 c1 20          	add    r9,0x20
    15c5:	4c 39 8d 58 ff ff ff 	cmp    QWORD PTR [rbp-0xa8],r9
    15cc:	0f 84 e4 00 00 00    	je     16b6 <main+0x536>
    15d2:	48 8b 8d 58 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xa8]
    15d9:	c4 21 7c 10 14 0a    	vmovups ymm10,YMMWORD PTR [rdx+r9*1]
    15df:	c4 22 05 a8 14 08    	vfmadd213ps ymm10,ymm15,YMMWORD PTR [rax+r9*1]
    15e5:	c4 21 7c 11 14 08    	vmovups YMMWORD PTR [rax+r9*1],ymm10
    15eb:	c4 21 7c 10 5c 0a 20 	vmovups ymm11,YMMWORD PTR [rdx+r9*1+0x20]
    15f2:	c4 42 05 a8 5c 01 20 	vfmadd213ps ymm11,ymm15,YMMWORD PTR [r9+rax*1+0x20]
    15f9:	c4 41 7c 11 5c 01 20 	vmovups YMMWORD PTR [r9+rax*1+0x20],ymm11
    1600:	c4 a1 7c 10 5c 0a 40 	vmovups ymm3,YMMWORD PTR [rdx+r9*1+0x40]
    1607:	c4 c2 05 a8 5c 01 40 	vfmadd213ps ymm3,ymm15,YMMWORD PTR [r9+rax*1+0x40]
    160e:	c4 c1 7c 11 5c 01 40 	vmovups YMMWORD PTR [r9+rax*1+0x40],ymm3
    1615:	c4 a1 7c 10 7c 0a 60 	vmovups ymm7,YMMWORD PTR [rdx+r9*1+0x60]
    161c:	c4 c2 05 a8 7c 01 60 	vfmadd213ps ymm7,ymm15,YMMWORD PTR [r9+rax*1+0x60]
    1623:	c4 c1 7c 11 7c 01 60 	vmovups YMMWORD PTR [r9+rax*1+0x60],ymm7
    162a:	c4 21 7c 10 a4 0a 80 	vmovups ymm12,YMMWORD PTR [rdx+r9*1+0x80]
    1631:	00 00 00 
    1634:	c4 42 05 a8 a4 01 80 	vfmadd213ps ymm12,ymm15,YMMWORD PTR [r9+rax*1+0x80]
    163b:	00 00 00 
    163e:	c4 41 7c 11 a4 01 80 	vmovups YMMWORD PTR [r9+rax*1+0x80],ymm12
    1645:	00 00 00 
    1648:	c4 21 7c 10 ac 0a a0 	vmovups ymm13,YMMWORD PTR [rdx+r9*1+0xa0]
    164f:	00 00 00 
    1652:	c4 42 05 a8 ac 01 a0 	vfmadd213ps ymm13,ymm15,YMMWORD PTR [r9+rax*1+0xa0]
    1659:	00 00 00 
    165c:	c4 41 7c 11 ac 01 a0 	vmovups YMMWORD PTR [r9+rax*1+0xa0],ymm13
    1663:	00 00 00 
    1666:	c4 21 7c 10 b4 0a c0 	vmovups ymm14,YMMWORD PTR [rdx+r9*1+0xc0]
    166d:	00 00 00 
    1670:	c4 42 05 a8 b4 01 c0 	vfmadd213ps ymm14,ymm15,YMMWORD PTR [r9+rax*1+0xc0]
    1677:	00 00 00 
    167a:	c4 41 7c 11 b4 01 c0 	vmovups YMMWORD PTR [r9+rax*1+0xc0],ymm14
    1681:	00 00 00 
    1684:	c4 a1 7c 10 b4 0a e0 	vmovups ymm6,YMMWORD PTR [rdx+r9*1+0xe0]
    168b:	00 00 00 
    168e:	c4 c2 05 a8 b4 01 e0 	vfmadd213ps ymm6,ymm15,YMMWORD PTR [r9+rax*1+0xe0]
    1695:	00 00 00 
    1698:	49 81 c1 00 01 00 00 	add    r9,0x100
    169f:	c4 c1 7c 11 74 01 e0 	vmovups YMMWORD PTR [r9+rax*1-0x20],ymm6
    16a6:	4c 39 c9             	cmp    rcx,r9
    16a9:	0f 85 2a ff ff ff    	jne    15d9 <main+0x459>
    16af:	48 89 8d 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],rcx
    16b6:	41 f6 c0 07          	test   r8b,0x7
    16ba:	0f 84 a8 00 00 00    	je     1768 <main+0x5e8>
    16c0:	4d 89 c1             	mov    r9,r8
    16c3:	4c 89 c1             	mov    rcx,r8
    16c6:	41 83 e1 07          	and    r9d,0x7
    16ca:	48 83 e1 f8          	and    rcx,0xfffffffffffffff8
    16ce:	4d 8d 71 ff          	lea    r14,[r9-0x1]
    16d2:	49 83 fe 02          	cmp    r14,0x2
    16d6:	76 2f                	jbe    1707 <main+0x587>
    16d8:	4a 8d 1c 19          	lea    rbx,[rcx+r11*1]
    16dc:	c4 62 79 18 f9       	vbroadcastss xmm15,xmm1
    16e1:	41 f6 c1 03          	test   r9b,0x3
    16e5:	4d 8d 34 9c          	lea    r14,[r12+rbx*4]
    16e9:	48 8d 1c 0f          	lea    rbx,[rdi+rcx*1]
    16ed:	c4 41 78 10 06       	vmovups xmm8,XMMWORD PTR [r14]
    16f2:	c4 42 39 98 7c 9d 00 	vfmadd132ps xmm15,xmm8,XMMWORD PTR [r13+rbx*4+0x0]
    16f9:	c4 41 78 11 3e       	vmovups XMMWORD PTR [r14],xmm15
    16fe:	74 68                	je     1768 <main+0x5e8>
    1700:	49 83 e1 fc          	and    r9,0xfffffffffffffffc
    1704:	4c 01 c9             	add    rcx,r9
    1707:	4e 8d 0c 19          	lea    r9,[rcx+r11*1]
    170b:	4c 8d 34 0f          	lea    r14,[rdi+rcx*1]
    170f:	c4 81 7a 10 44 b5 00 	vmovss xmm0,DWORD PTR [r13+r14*4+0x0]
    1716:	c4 82 71 a9 04 8c    	vfmadd213ss xmm0,xmm1,DWORD PTR [r12+r9*4]
    171c:	c4 81 7a 11 04 8c    	vmovss DWORD PTR [r12+r9*4],xmm0
    1722:	4c 8d 49 01          	lea    r9,[rcx+0x1]
    1726:	4d 39 c1             	cmp    r9,r8
    1729:	73 3d                	jae    1768 <main+0x5e8>
    172b:	4b 8d 1c 19          	lea    rbx,[r9+r11*1]
    172f:	49 01 f9             	add    r9,rdi
    1732:	48 83 c1 02          	add    rcx,0x2
    1736:	c4 81 7a 10 54 8d 00 	vmovss xmm2,DWORD PTR [r13+r9*4+0x0]
    173d:	c4 c2 71 a9 14 9c    	vfmadd213ss xmm2,xmm1,DWORD PTR [r12+rbx*4]
    1743:	4c 39 c1             	cmp    rcx,r8
    1746:	c4 c1 7a 11 14 9c    	vmovss DWORD PTR [r12+rbx*4],xmm2
    174c:	73 1a                	jae    1768 <main+0x5e8>
    174e:	4e 8d 34 19          	lea    r14,[rcx+r11*1]
    1752:	48 01 f9             	add    rcx,rdi
    1755:	c4 81 7a 10 24 b4    	vmovss xmm4,DWORD PTR [r12+r14*4]
    175b:	c4 c2 59 99 4c 8d 00 	vfmadd132ss xmm1,xmm4,DWORD PTR [r13+rcx*4+0x0]
    1762:	c4 81 7a 11 0c b4    	vmovss DWORD PTR [r12+r14*4],xmm1
    1768:	48 83 c6 04          	add    rsi,0x4
    176c:	48 3b b5 48 ff ff ff 	cmp    rsi,QWORD PTR [rbp-0xb8]
    1773:	0f 84 ef 01 00 00    	je     1968 <main+0x7e8>
    1779:	4d 29 fa             	sub    r10,r15
    177c:	4c 01 fa             	add    rdx,r15
    177f:	4c 01 c7             	add    rdi,r8
    1782:	c5 fa 10 0e          	vmovss xmm1,DWORD PTR [rsi]
    1786:	49 83 fa 18          	cmp    r10,0x18
    178a:	0f 87 40 fd ff ff    	ja     14d0 <main+0x350>
    1790:	4c 8b a5 40 ff ff ff 	mov    r12,QWORD PTR [rbp-0xc0]
    1797:	4c 8b b5 58 ff ff ff 	mov    r14,QWORD PTR [rbp-0xa8]
    179e:	4c 89 e3             	mov    rbx,r12
    17a1:	49 89 d1             	mov    r9,rdx
    17a4:	48 89 c1             	mov    rcx,rax
    17a7:	48 29 c3             	sub    rbx,rax
    17aa:	48 83 eb 04          	sub    rbx,0x4
    17ae:	48 c1 eb 02          	shr    rbx,0x2
    17b2:	48 83 c3 01          	add    rbx,0x1
    17b6:	83 e3 07             	and    ebx,0x7
    17b9:	0f 84 d4 00 00 00    	je     1893 <main+0x713>
    17bf:	48 83 fb 01          	cmp    rbx,0x1
    17c3:	0f 84 aa 00 00 00    	je     1873 <main+0x6f3>
    17c9:	48 83 fb 02          	cmp    rbx,0x2
    17cd:	0f 84 89 00 00 00    	je     185c <main+0x6dc>
    17d3:	48 83 fb 03          	cmp    rbx,0x3
    17d7:	74 6c                	je     1845 <main+0x6c5>
    17d9:	48 83 fb 04          	cmp    rbx,0x4
    17dd:	74 4f                	je     182e <main+0x6ae>
    17df:	48 83 fb 05          	cmp    rbx,0x5
    17e3:	74 32                	je     1817 <main+0x697>
    17e5:	48 83 fb 06          	cmp    rbx,0x6
    17e9:	74 15                	je     1800 <main+0x680>
    17eb:	c5 fa 10 2a          	vmovss xmm5,DWORD PTR [rdx]
    17ef:	c4 e2 71 a9 28       	vfmadd213ss xmm5,xmm1,DWORD PTR [rax]
    17f4:	48 8d 48 04          	lea    rcx,[rax+0x4]
    17f8:	4c 8d 4a 04          	lea    r9,[rdx+0x4]
    17fc:	c5 fa 11 28          	vmovss DWORD PTR [rax],xmm5
    1800:	c4 41 7a 10 09       	vmovss xmm9,DWORD PTR [r9]
    1805:	c4 62 71 a9 09       	vfmadd213ss xmm9,xmm1,DWORD PTR [rcx]
    180a:	49 83 c1 04          	add    r9,0x4
    180e:	48 83 c1 04          	add    rcx,0x4
    1812:	c5 7a 11 49 fc       	vmovss DWORD PTR [rcx-0x4],xmm9
    1817:	c4 41 7a 10 11       	vmovss xmm10,DWORD PTR [r9]
    181c:	c4 62 71 a9 11       	vfmadd213ss xmm10,xmm1,DWORD PTR [rcx]
    1821:	49 83 c1 04          	add    r9,0x4
    1825:	48 83 c1 04          	add    rcx,0x4
    1829:	c5 7a 11 51 fc       	vmovss DWORD PTR [rcx-0x4],xmm10
    182e:	c4 41 7a 10 19       	vmovss xmm11,DWORD PTR [r9]
    1833:	c4 62 71 a9 19       	vfmadd213ss xmm11,xmm1,DWORD PTR [rcx]
    1838:	49 83 c1 04          	add    r9,0x4
    183c:	48 83 c1 04          	add    rcx,0x4
    1840:	c5 7a 11 59 fc       	vmovss DWORD PTR [rcx-0x4],xmm11
    1845:	c4 c1 7a 10 19       	vmovss xmm3,DWORD PTR [r9]
    184a:	c4 e2 71 a9 19       	vfmadd213ss xmm3,xmm1,DWORD PTR [rcx]
    184f:	49 83 c1 04          	add    r9,0x4
    1853:	48 83 c1 04          	add    rcx,0x4
    1857:	c5 fa 11 59 fc       	vmovss DWORD PTR [rcx-0x4],xmm3
    185c:	c4 c1 7a 10 39       	vmovss xmm7,DWORD PTR [r9]
    1861:	c4 e2 71 a9 39       	vfmadd213ss xmm7,xmm1,DWORD PTR [rcx]
    1866:	49 83 c1 04          	add    r9,0x4
    186a:	48 83 c1 04          	add    rcx,0x4
    186e:	c5 fa 11 79 fc       	vmovss DWORD PTR [rcx-0x4],xmm7
    1873:	c4 41 7a 10 21       	vmovss xmm12,DWORD PTR [r9]
    1878:	c4 62 71 a9 21       	vfmadd213ss xmm12,xmm1,DWORD PTR [rcx]
    187d:	48 83 c1 04          	add    rcx,0x4
    1881:	49 83 c1 04          	add    r9,0x4
    1885:	c5 7a 11 61 fc       	vmovss DWORD PTR [rcx-0x4],xmm12
    188a:	4c 39 e1             	cmp    rcx,r12
    188d:	0f 84 97 00 00 00    	je     192a <main+0x7aa>
    1893:	c4 41 7a 10 29       	vmovss xmm13,DWORD PTR [r9]
    1898:	c4 62 71 a9 29       	vfmadd213ss xmm13,xmm1,DWORD PTR [rcx]
    189d:	48 83 c1 20          	add    rcx,0x20
    18a1:	49 83 c1 20          	add    r9,0x20
    18a5:	c5 7a 11 69 e0       	vmovss DWORD PTR [rcx-0x20],xmm13
    18aa:	c4 41 7a 10 71 e4    	vmovss xmm14,DWORD PTR [r9-0x1c]
    18b0:	c4 62 71 a9 71 e4    	vfmadd213ss xmm14,xmm1,DWORD PTR [rcx-0x1c]
    18b6:	c5 7a 11 71 e4       	vmovss DWORD PTR [rcx-0x1c],xmm14
    18bb:	c4 c1 7a 10 71 e8    	vmovss xmm6,DWORD PTR [r9-0x18]
    18c1:	c4 e2 71 a9 71 e8    	vfmadd213ss xmm6,xmm1,DWORD PTR [rcx-0x18]
    18c7:	c5 fa 11 71 e8       	vmovss DWORD PTR [rcx-0x18],xmm6
    18cc:	c4 41 7a 10 79 ec    	vmovss xmm15,DWORD PTR [r9-0x14]
    18d2:	c4 62 71 a9 79 ec    	vfmadd213ss xmm15,xmm1,DWORD PTR [rcx-0x14]
    18d8:	c5 7a 11 79 ec       	vmovss DWORD PTR [rcx-0x14],xmm15
    18dd:	c4 41 7a 10 41 f0    	vmovss xmm8,DWORD PTR [r9-0x10]
    18e3:	c4 62 71 a9 41 f0    	vfmadd213ss xmm8,xmm1,DWORD PTR [rcx-0x10]
    18e9:	c5 7a 11 41 f0       	vmovss DWORD PTR [rcx-0x10],xmm8
    18ee:	c4 c1 7a 10 41 f4    	vmovss xmm0,DWORD PTR [r9-0xc]
    18f4:	c4 e2 71 a9 41 f4    	vfmadd213ss xmm0,xmm1,DWORD PTR [rcx-0xc]
    18fa:	c5 fa 11 41 f4       	vmovss DWORD PTR [rcx-0xc],xmm0
    18ff:	c4 c1 7a 10 51 f8    	vmovss xmm2,DWORD PTR [r9-0x8]
    1905:	c4 e2 71 a9 51 f8    	vfmadd213ss xmm2,xmm1,DWORD PTR [rcx-0x8]
    190b:	c5 fa 11 51 f8       	vmovss DWORD PTR [rcx-0x8],xmm2
    1910:	c4 c1 7a 10 61 fc    	vmovss xmm4,DWORD PTR [r9-0x4]
    1916:	c4 e2 71 a9 61 fc    	vfmadd213ss xmm4,xmm1,DWORD PTR [rcx-0x4]
    191c:	c5 fa 11 61 fc       	vmovss DWORD PTR [rcx-0x4],xmm4
    1921:	4c 39 e1             	cmp    rcx,r12
    1924:	0f 85 69 ff ff ff    	jne    1893 <main+0x713>
    192a:	48 83 c6 04          	add    rsi,0x4
    192e:	4c 01 fa             	add    rdx,r15
    1931:	4c 01 c7             	add    rdi,r8
    1934:	4d 29 fa             	sub    r10,r15
    1937:	48 3b b5 48 ff ff ff 	cmp    rsi,QWORD PTR [rbp-0xb8]
    193e:	0f 85 5b fb ff ff    	jne    149f <main+0x31f>
    1944:	4c 8b 8d 30 ff ff ff 	mov    r9,QWORD PTR [rbp-0xd0]
    194b:	48 8b 8d 28 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xd8]
    1952:	48 8b 9d 20 ff ff ff 	mov    rbx,QWORD PTR [rbp-0xe0]
    1959:	49 83 c1 01          	add    r9,0x1
    195d:	4c 89 e0             	mov    rax,r12
    1960:	4d 01 c3             	add    r11,r8
    1963:	e9 d3 fa ff ff       	jmp    143b <main+0x2bb>
    1968:	4c 8b 8d 30 ff ff ff 	mov    r9,QWORD PTR [rbp-0xd0]
    196f:	48 8b 8d 28 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xd8]
    1976:	48 8b 9d 20 ff ff ff 	mov    rbx,QWORD PTR [rbp-0xe0]
    197d:	4c 8b a5 40 ff ff ff 	mov    r12,QWORD PTR [rbp-0xc0]
    1984:	4c 8b b5 58 ff ff ff 	mov    r14,QWORD PTR [rbp-0xa8]
    198b:	eb cc                	jmp    1959 <main+0x7d9>
    198d:	4d 89 c1             	mov    r9,r8
    1990:	31 c9                	xor    ecx,ecx
    1992:	e9 41 fd ff ff       	jmp    16d8 <main+0x558>
    1997:	4c 89 85 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],r8
    199e:	4c 8b ad c8 fe ff ff 	mov    r13,QWORD PTR [rbp-0x138]
    19a5:	bf 01 00 00 00       	mov    edi,0x1
    19aa:	4c 89 8d 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],r9
    19b1:	48 8b 9d b0 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x150]
    19b8:	48 89 8d 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],rcx
    19bf:	4c 89 ee             	mov    rsi,r13
    19c2:	c5 f8 77             	vzeroupper
    19c5:	e8 36 f7 ff ff       	call   1100 <clock_gettime@plt>
    19ca:	4c 89 ee             	mov    rsi,r13
    19cd:	bf 01 00 00 00       	mov    edi,0x1
    19d2:	4c 8b b5 60 ff ff ff 	mov    r14,QWORD PTR [rbp-0xa0]
    19d9:	4c 8b a5 68 ff ff ff 	mov    r12,QWORD PTR [rbp-0x98]
    19e0:	e8 1b f7 ff ff       	call   1100 <clock_gettime@plt>
    19e5:	48 8b 7b 18          	mov    rdi,QWORD PTR [rbx+0x18]
    19e9:	48 8b b5 10 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf0]
    19f0:	4c 8b ad 60 ff ff ff 	mov    r13,QWORD PTR [rbp-0xa0]
    19f7:	4c 8b bd 68 ff ff ff 	mov    r15,QWORD PTR [rbp-0x98]
    19fe:	e8 6d 06 00 00       	call   2070 <matrix_store_bin>
    1a03:	48 8b bd 58 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xa8]
    1a0a:	4c 8b 9d 50 ff ff ff 	mov    r11,QWORD PTR [rbp-0xb0]
    1a11:	85 c0                	test   eax,eax
    1a13:	4c 8b 85 48 ff ff ff 	mov    r8,QWORD PTR [rbp-0xb8]
    1a1a:	89 c3                	mov    ebx,eax
    1a1c:	0f 85 ac 01 00 00    	jne    1bce <main+0xa4e>
    1a22:	c5 e8 57 d2          	vxorps xmm2,xmm2,xmm2
    1a26:	48 8b b5 c8 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x138]
    1a2d:	48 89 bd 40 ff ff ff 	mov    QWORD PTR [rbp-0xc0],rdi
    1a34:	bf 01 00 00 00       	mov    edi,0x1
    1a39:	c4 c1 eb 2a de       	vcvtsi2sd xmm3,xmm2,r14
    1a3e:	c4 c1 eb 2a cc       	vcvtsi2sd xmm1,xmm2,r12
    1a43:	c4 e2 e1 99 0d 14 18 	vfmadd132sd xmm1,xmm3,QWORD PTR [rip+0x1814]        # 3260 <_IO_stdin_used+0x260>
    1a4a:	00 00 
    1a4c:	4c 89 9d 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],r11
    1a53:	4c 89 85 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],r8
    1a5a:	c5 fb 11 8d 58 ff ff 	vmovsd QWORD PTR [rbp-0xa8],xmm1
    1a61:	ff 
    1a62:	e8 99 f6 ff ff       	call   1100 <clock_gettime@plt>
    1a67:	c5 7b 10 1d f1 17 00 	vmovsd xmm11,QWORD PTR [rip+0x17f1]        # 3260 <_IO_stdin_used+0x260>
    1a6e:	00 
    1a6f:	c5 c0 57 ff          	vxorps xmm7,xmm7,xmm7
    1a73:	c4 e1 c3 2a a5 68 ff 	vcvtsi2sd xmm4,xmm7,QWORD PTR [rbp-0x98]
    1a7a:	ff ff 
    1a7c:	c4 e1 c3 2a ad d0 fe 	vcvtsi2sd xmm5,xmm7,QWORD PTR [rbp-0x130]
    1a83:	ff ff 
    1a85:	c5 5b 58 cd          	vaddsd xmm9,xmm4,xmm5
    1a89:	c4 e1 c3 2a 85 b8 fe 	vcvtsi2sd xmm0,xmm7,QWORD PTR [rbp-0x148]
    1a90:	ff ff 
    1a92:	c4 e1 c3 2a 95 c0 fe 	vcvtsi2sd xmm2,xmm7,QWORD PTR [rbp-0x140]
    1a99:	ff ff 
    1a9b:	c4 c2 e9 99 c3       	vfmadd132sd xmm0,xmm2,xmm11
    1aa0:	c4 41 c3 2a e7       	vcvtsi2sd xmm12,xmm7,r15
    1aa5:	c4 61 c3 2a 85 60 ff 	vcvtsi2sd xmm8,xmm7,QWORD PTR [rbp-0xa0]
    1aac:	ff ff 
    1aae:	c5 fb 10 8d 58 ff ff 	vmovsd xmm1,QWORD PTR [rbp-0xa8]
    1ab5:	ff 
    1ab6:	c4 61 c3 2a 95 d8 fe 	vcvtsi2sd xmm10,xmm7,QWORD PTR [rbp-0x128]
    1abd:	ff ff 
    1abf:	c5 d9 57 e4          	vxorpd xmm4,xmm4,xmm4
    1ac3:	c4 41 c3 2a fd       	vcvtsi2sd xmm15,xmm7,r13
    1ac8:	c4 e1 c3 2a 9d f8 fe 	vcvtsi2sd xmm3,xmm7,QWORD PTR [rbp-0x108]
    1acf:	ff ff 
    1ad1:	c4 42 a9 99 cb       	vfmadd132sd xmm9,xmm10,xmm11
    1ad6:	c4 c2 b9 9d db       	vfnmadd132sd xmm3,xmm8,xmm11
    1adb:	c4 61 c3 2a ad 00 ff 	vcvtsi2sd xmm13,xmm7,QWORD PTR [rbp-0x100]
    1ae2:	ff ff 
    1ae4:	c4 42 91 99 e3       	vfmadd132sd xmm12,xmm13,xmm11
    1ae9:	c5 f3 5c c8          	vsubsd xmm1,xmm1,xmm0
    1aed:	c4 c1 33 5c f7       	vsubsd xmm6,xmm9,xmm15
    1af2:	c4 41 63 5c f4       	vsubsd xmm14,xmm3,xmm12
    1af7:	c5 f9 2f cc          	vcomisd xmm1,xmm4
    1afb:	c5 0b 58 c6          	vaddsd xmm8,xmm14,xmm6
    1aff:	0f 86 f2 00 00 00    	jbe    1bf7 <main+0xa77>
    1b05:	4c 8b 8d 50 ff ff ff 	mov    r9,QWORD PTR [rbp-0xb0]
    1b0c:	4c 8b 95 48 ff ff ff 	mov    r10,QWORD PTR [rbp-0xb8]
    1b13:	48 8b 95 40 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc0]
    1b1a:	4d 85 c9             	test   r9,r9
    1b1d:	c4 41 c3 2a c9       	vcvtsi2sd xmm9,xmm7,r9
    1b22:	79 16                	jns    1b3a <main+0x9ba>
    1b24:	4c 89 c8             	mov    rax,r9
    1b27:	41 83 e1 01          	and    r9d,0x1
    1b2b:	48 d1 e8             	shr    rax,1
    1b2e:	4c 09 c8             	or     rax,r9
    1b31:	c4 e1 c3 2a e8       	vcvtsi2sd xmm5,xmm7,rax
    1b36:	c5 53 58 cd          	vaddsd xmm9,xmm5,xmm5
    1b3a:	4d 85 d2             	test   r10,r10
    1b3d:	c4 41 c3 2a da       	vcvtsi2sd xmm11,xmm7,r10
    1b42:	79 17                	jns    1b5b <main+0x9db>
    1b44:	4c 89 d1             	mov    rcx,r10
    1b47:	41 83 e2 01          	and    r10d,0x1
    1b4b:	48 d1 e9             	shr    rcx,1
    1b4e:	4c 09 d1             	or     rcx,r10
    1b51:	c4 61 c3 2a d1       	vcvtsi2sd xmm10,xmm7,rcx
    1b56:	c4 41 2b 58 da       	vaddsd xmm11,xmm10,xmm10
    1b5b:	c4 c1 33 59 db       	vmulsd xmm3,xmm9,xmm11
    1b60:	48 85 d2             	test   rdx,rdx
    1b63:	0f 88 94 00 00 00    	js     1bfd <main+0xa7d>
    1b69:	c4 61 c3 2a e2       	vcvtsi2sd xmm12,xmm7,rdx
    1b6e:	c5 1b 59 2d f2 16 00 	vmulsd xmm13,xmm12,QWORD PTR [rip+0x16f2]        # 3268 <_IO_stdin_used+0x268>
    1b75:	00 
    1b76:	c4 41 63 59 f5       	vmulsd xmm14,xmm3,xmm13
    1b7b:	c5 8b 5e d1          	vdivsd xmm2,xmm14,xmm1
    1b7f:	c5 79 29 c0          	vmovapd xmm0,xmm8
    1b83:	bf 02 00 00 00       	mov    edi,0x2
    1b88:	b8 03 00 00 00       	mov    eax,0x3
    1b8d:	48 8d 35 24 15 00 00 	lea    rsi,[rip+0x1524]        # 30b8 <_IO_stdin_used+0xb8>
    1b94:	e8 97 f5 ff ff       	call   1130 <__printf_chk@plt>
    1b99:	48 8b bd 08 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf8]
    1ba0:	e8 4b 02 00 00       	call   1df0 <matrix_free>
    1ba5:	48 8b bd e0 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x120]
    1bac:	e8 3f 02 00 00       	call   1df0 <matrix_free>
    1bb1:	48 8b bd 10 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf0]
    1bb8:	e8 33 02 00 00       	call   1df0 <matrix_free>
    1bbd:	e9 1c f6 ff ff       	jmp    11de <main+0x5e>
    1bc2:	4e 8d 24 38          	lea    r12,[rax+r15*1]
    1bc6:	48 01 cb             	add    rbx,rcx
    1bc9:	e9 8b fd ff ff       	jmp    1959 <main+0x7d9>
    1bce:	48 8b bd 08 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf8]
    1bd5:	e8 16 02 00 00       	call   1df0 <matrix_free>
    1bda:	48 8b bd e0 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x120]
    1be1:	e8 0a 02 00 00       	call   1df0 <matrix_free>
    1be6:	48 8b bd 10 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf0]
    1bed:	e8 fe 01 00 00       	call   1df0 <matrix_free>
    1bf2:	e9 e2 f5 ff ff       	jmp    11d9 <main+0x59>
    1bf7:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
    1bfb:	eb 82                	jmp    1b7f <main+0x9ff>
    1bfd:	48 89 d6             	mov    rsi,rdx
    1c00:	83 e2 01             	and    edx,0x1
    1c03:	48 d1 ee             	shr    rsi,1
    1c06:	48 09 d6             	or     rsi,rdx
    1c09:	c4 e1 c3 2a fe       	vcvtsi2sd xmm7,xmm7,rsi
    1c0e:	c5 43 58 e7          	vaddsd xmm12,xmm7,xmm7
    1c12:	e9 57 ff ff ff       	jmp    1b6e <main+0x9ee>
    1c17:	48 8b 8d 38 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xc8]
    1c1e:	48 8b 3d fb 33 00 00 	mov    rdi,QWORD PTR [rip+0x33fb]        # 5020 <stderr@GLIBC_2.2.5>
    1c25:	48 8d 15 5c 14 00 00 	lea    rdx,[rip+0x145c]        # 3088 <_IO_stdin_used+0x88>
    1c2c:	31 c0                	xor    eax,eax
    1c2e:	be 02 00 00 00       	mov    esi,0x2
    1c33:	e8 28 f5 ff ff       	call   1160 <__fprintf_chk@plt>
    1c38:	48 8b bd 08 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf8]
    1c3f:	e8 ac 01 00 00       	call   1df0 <matrix_free>
    1c44:	48 8b bd e0 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x120]
    1c4b:	e8 a0 01 00 00       	call   1df0 <matrix_free>
    1c50:	e9 84 f5 ff ff       	jmp    11d9 <main+0x59>
    1c55:	e8 c6 f4 ff ff       	call   1120 <__stack_chk_fail@plt>
    1c5a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001c60 <set_fast_math>:
    1c60:	f3 0f 1e fa          	endbr64
    1c64:	55                   	push   rbp
    1c65:	48 89 e5             	mov    rbp,rsp
    1c68:	0f ae 5d fc          	stmxcsr DWORD PTR [rbp-0x4]
    1c6c:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
    1c6f:	0d 40 80 00 00       	or     eax,0x8040
    1c74:	89 45 f8             	mov    DWORD PTR [rbp-0x8],eax
    1c77:	0f ae 55 f8          	ldmxcsr DWORD PTR [rbp-0x8]
    1c7b:	5d                   	pop    rbp
    1c7c:	c3                   	ret
    1c7d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000001c80 <_start>:
    1c80:	f3 0f 1e fa          	endbr64
    1c84:	31 ed                	xor    ebp,ebp
    1c86:	49 89 d1             	mov    r9,rdx
    1c89:	5e                   	pop    rsi
    1c8a:	48 89 e2             	mov    rdx,rsp
    1c8d:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    1c91:	50                   	push   rax
    1c92:	54                   	push   rsp
    1c93:	45 31 c0             	xor    r8d,r8d
    1c96:	31 c9                	xor    ecx,ecx
    1c98:	48 8d 3d e1 f4 ff ff 	lea    rdi,[rip+0xfffffffffffff4e1]        # 1180 <main>
    1c9f:	ff 15 33 33 00 00    	call   QWORD PTR [rip+0x3333]        # 4fd8 <__libc_start_main@GLIBC_2.34>
    1ca5:	f4                   	hlt
    1ca6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1cad:	00 00 00 

0000000000001cb0 <deregister_tm_clones>:
    1cb0:	48 8d 3d 59 33 00 00 	lea    rdi,[rip+0x3359]        # 5010 <__TMC_END__>
    1cb7:	48 8d 05 52 33 00 00 	lea    rax,[rip+0x3352]        # 5010 <__TMC_END__>
    1cbe:	48 39 f8             	cmp    rax,rdi
    1cc1:	74 15                	je     1cd8 <deregister_tm_clones+0x28>
    1cc3:	48 8b 05 16 33 00 00 	mov    rax,QWORD PTR [rip+0x3316]        # 4fe0 <_ITM_deregisterTMCloneTable>
    1cca:	48 85 c0             	test   rax,rax
    1ccd:	74 09                	je     1cd8 <deregister_tm_clones+0x28>
    1ccf:	ff e0                	jmp    rax
    1cd1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    1cd8:	c3                   	ret
    1cd9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001ce0 <register_tm_clones>:
    1ce0:	48 8d 3d 29 33 00 00 	lea    rdi,[rip+0x3329]        # 5010 <__TMC_END__>
    1ce7:	48 8d 35 22 33 00 00 	lea    rsi,[rip+0x3322]        # 5010 <__TMC_END__>
    1cee:	48 29 fe             	sub    rsi,rdi
    1cf1:	48 89 f0             	mov    rax,rsi
    1cf4:	48 c1 ee 3f          	shr    rsi,0x3f
    1cf8:	48 c1 f8 03          	sar    rax,0x3
    1cfc:	48 01 c6             	add    rsi,rax
    1cff:	48 d1 fe             	sar    rsi,1
    1d02:	74 14                	je     1d18 <register_tm_clones+0x38>
    1d04:	48 8b 05 e5 32 00 00 	mov    rax,QWORD PTR [rip+0x32e5]        # 4ff0 <_ITM_registerTMCloneTable>
    1d0b:	48 85 c0             	test   rax,rax
    1d0e:	74 08                	je     1d18 <register_tm_clones+0x38>
    1d10:	ff e0                	jmp    rax
    1d12:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1d18:	c3                   	ret
    1d19:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001d20 <__do_global_dtors_aux>:
    1d20:	f3 0f 1e fa          	endbr64
    1d24:	80 3d fd 32 00 00 00 	cmp    BYTE PTR [rip+0x32fd],0x0        # 5028 <completed.0>
    1d2b:	75 2b                	jne    1d58 <__do_global_dtors_aux+0x38>
    1d2d:	55                   	push   rbp
    1d2e:	48 83 3d c2 32 00 00 	cmp    QWORD PTR [rip+0x32c2],0x0        # 4ff8 <__cxa_finalize@GLIBC_2.2.5>
    1d35:	00 
    1d36:	48 89 e5             	mov    rbp,rsp
    1d39:	74 0c                	je     1d47 <__do_global_dtors_aux+0x27>
    1d3b:	48 8b 3d c6 32 00 00 	mov    rdi,QWORD PTR [rip+0x32c6]        # 5008 <__dso_handle>
    1d42:	e8 89 f3 ff ff       	call   10d0 <__cxa_finalize@plt>
    1d47:	e8 64 ff ff ff       	call   1cb0 <deregister_tm_clones>
    1d4c:	c6 05 d5 32 00 00 01 	mov    BYTE PTR [rip+0x32d5],0x1        # 5028 <completed.0>
    1d53:	5d                   	pop    rbp
    1d54:	c3                   	ret
    1d55:	0f 1f 00             	nop    DWORD PTR [rax]
    1d58:	c3                   	ret
    1d59:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001d60 <frame_dummy>:
    1d60:	f3 0f 1e fa          	endbr64
    1d64:	e9 77 ff ff ff       	jmp    1ce0 <register_tm_clones>
    1d69:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001d70 <matrix_alloc_aligned>:
    1d70:	f3 0f 1e fa          	endbr64
    1d74:	48 83 ec 18          	sub    rsp,0x18
    1d78:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1d7f:	00 00 
    1d81:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
    1d86:	31 c0                	xor    eax,eax
    1d88:	48 85 ff             	test   rdi,rdi
    1d8b:	74 43                	je     1dd0 <matrix_alloc_aligned+0x60>
    1d8d:	48 85 f6             	test   rsi,rsi
    1d90:	74 3e                	je     1dd0 <matrix_alloc_aligned+0x60>
    1d92:	48 89 f8             	mov    rax,rdi
    1d95:	48 f7 e6             	mul    rsi
    1d98:	48 89 c7             	mov    rdi,rax
    1d9b:	70 33                	jo     1dd0 <matrix_alloc_aligned+0x60>
    1d9d:	48 c1 e8 3e          	shr    rax,0x3e
    1da1:	75 2d                	jne    1dd0 <matrix_alloc_aligned+0x60>
    1da3:	48 8d 14 bd 00 00 00 	lea    rdx,[rdi*4+0x0]
    1daa:	00 
    1dab:	be 40 00 00 00       	mov    esi,0x40
    1db0:	48 89 e7             	mov    rdi,rsp
    1db3:	48 c7 04 24 00 00 00 	mov    QWORD PTR [rsp],0x0
    1dba:	00 
    1dbb:	e8 b0 f3 ff ff       	call   1170 <posix_memalign@plt>
    1dc0:	85 c0                	test   eax,eax
    1dc2:	75 0c                	jne    1dd0 <matrix_alloc_aligned+0x60>
    1dc4:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
    1dc8:	eb 08                	jmp    1dd2 <matrix_alloc_aligned+0x62>
    1dca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1dd0:	31 c0                	xor    eax,eax
    1dd2:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
    1dd7:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1dde:	00 00 
    1de0:	75 05                	jne    1de7 <matrix_alloc_aligned+0x77>
    1de2:	48 83 c4 18          	add    rsp,0x18
    1de6:	c3                   	ret
    1de7:	e8 34 f3 ff ff       	call   1120 <__stack_chk_fail@plt>
    1dec:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000001df0 <matrix_free>:
    1df0:	f3 0f 1e fa          	endbr64
    1df4:	48 85 ff             	test   rdi,rdi
    1df7:	74 4f                	je     1e48 <matrix_free+0x58>
    1df9:	48 89 f8             	mov    rax,rdi
    1dfc:	48 8b 7f 10          	mov    rdi,QWORD PTR [rdi+0x10]
    1e00:	48 85 ff             	test   rdi,rdi
    1e03:	74 2b                	je     1e30 <matrix_free+0x40>
    1e05:	48 83 ec 18          	sub    rsp,0x18
    1e09:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
    1e0e:	e8 cd f2 ff ff       	call   10e0 <free@plt>
    1e13:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
    1e18:	c5 f1 ef c9          	vpxor  xmm1,xmm1,xmm1
    1e1c:	48 c7 42 10 00 00 00 	mov    QWORD PTR [rdx+0x10],0x0
    1e23:	00 
    1e24:	c5 fa 7f 0a          	vmovdqu XMMWORD PTR [rdx],xmm1
    1e28:	48 83 c4 18          	add    rsp,0x18
    1e2c:	c3                   	ret
    1e2d:	0f 1f 00             	nop    DWORD PTR [rax]
    1e30:	c5 f9 ef c0          	vpxor  xmm0,xmm0,xmm0
    1e34:	48 c7 40 10 00 00 00 	mov    QWORD PTR [rax+0x10],0x0
    1e3b:	00 
    1e3c:	c5 fa 7f 00          	vmovdqu XMMWORD PTR [rax],xmm0
    1e40:	c3                   	ret
    1e41:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    1e48:	c3                   	ret
    1e49:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001e50 <matrix_load_bin>:
    1e50:	f3 0f 1e fa          	endbr64
    1e54:	41 56                	push   r14
    1e56:	49 89 fe             	mov    r14,rdi
    1e59:	41 55                	push   r13
    1e5b:	41 54                	push   r12
    1e5d:	55                   	push   rbp
    1e5e:	53                   	push   rbx
    1e5f:	48 83 ec 30          	sub    rsp,0x30
    1e63:	64 4c 8b 24 25 28 00 	mov    r12,QWORD PTR fs:0x28
    1e6a:	00 00 
    1e6c:	4c 89 64 24 28       	mov    QWORD PTR [rsp+0x28],r12
    1e71:	49 89 f4             	mov    r12,rsi
    1e74:	48 8d 35 f5 13 00 00 	lea    rsi,[rip+0x13f5]        # 3270 <_IO_stdin_used+0x270>
    1e7b:	e8 c0 f2 ff ff       	call   1140 <fopen@plt>
    1e80:	48 85 c0             	test   rax,rax
    1e83:	0f 84 b3 01 00 00    	je     203c <matrix_load_bin+0x1ec>
    1e89:	48 8d 7c 24 10       	lea    rdi,[rsp+0x10]
    1e8e:	48 89 c1             	mov    rcx,rax
    1e91:	ba 02 00 00 00       	mov    edx,0x2
    1e96:	48 89 c5             	mov    rbp,rax
    1e99:	be 08 00 00 00       	mov    esi,0x8
    1e9e:	e8 4d f2 ff ff       	call   10f0 <fread@plt>
    1ea3:	48 83 f8 02          	cmp    rax,0x2
    1ea7:	0f 85 13 01 00 00    	jne    1fc0 <matrix_load_bin+0x170>
    1ead:	c5 f9 6f 44 24 10    	vmovdqa xmm0,XMMWORD PTR [rsp+0x10]
    1eb3:	48 83 7c 24 10 00    	cmp    QWORD PTR [rsp+0x10],0x0
    1eb9:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
    1ebe:	c4 c3 f9 16 c0 01    	vpextrq r8,xmm0,0x1
    1ec4:	c4 e1 f9 7e c3       	vmovq  rbx,xmm0
    1ec9:	c4 c1 7a 7f 04 24    	vmovdqu XMMWORD PTR [r12],xmm0
    1ecf:	0f 84 ab 00 00 00    	je     1f80 <matrix_load_bin+0x130>
    1ed5:	48 85 c0             	test   rax,rax
    1ed8:	0f 84 a2 00 00 00    	je     1f80 <matrix_load_bin+0x130>
    1ede:	48 89 d8             	mov    rax,rbx
    1ee1:	49 f7 e0             	mul    r8
    1ee4:	0f 80 96 00 00 00    	jo     1f80 <matrix_load_bin+0x130>
    1eea:	48 89 c1             	mov    rcx,rax
    1eed:	48 c1 e9 3e          	shr    rcx,0x3e
    1ef1:	0f 85 89 00 00 00    	jne    1f80 <matrix_load_bin+0x130>
    1ef7:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
    1efe:	00 
    1eff:	48 8d 7c 24 08       	lea    rdi,[rsp+0x8]
    1f04:	be 40 00 00 00       	mov    esi,0x40
    1f09:	48 c7 44 24 08 00 00 	mov    QWORD PTR [rsp+0x8],0x0
    1f10:	00 00 
    1f12:	e8 59 f2 ff ff       	call   1170 <posix_memalign@plt>
    1f17:	49 8b 1c 24          	mov    rbx,QWORD PTR [r12]
    1f1b:	4d 8b 44 24 08       	mov    r8,QWORD PTR [r12+0x8]
    1f20:	85 c0                	test   eax,eax
    1f22:	41 89 c5             	mov    r13d,eax
    1f25:	75 59                	jne    1f80 <matrix_load_bin+0x130>
    1f27:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    1f2c:	48 85 ff             	test   rdi,rdi
    1f2f:	49 89 7c 24 10       	mov    QWORD PTR [r12+0x10],rdi
    1f34:	74 53                	je     1f89 <matrix_load_bin+0x139>
    1f36:	49 0f af d8          	imul   rbx,r8
    1f3a:	48 89 e9             	mov    rcx,rbp
    1f3d:	be 04 00 00 00       	mov    esi,0x4
    1f42:	48 89 da             	mov    rdx,rbx
    1f45:	e8 a6 f1 ff ff       	call   10f0 <fread@plt>
    1f4a:	48 39 c3             	cmp    rbx,rax
    1f4d:	0f 85 9d 00 00 00    	jne    1ff0 <matrix_load_bin+0x1a0>
    1f53:	48 89 ef             	mov    rdi,rbp
    1f56:	e8 b5 f1 ff ff       	call   1110 <fclose@plt>
    1f5b:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
    1f60:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    1f67:	00 00 
    1f69:	0f 85 ef 00 00 00    	jne    205e <matrix_load_bin+0x20e>
    1f6f:	48 83 c4 30          	add    rsp,0x30
    1f73:	44 89 e8             	mov    eax,r13d
    1f76:	5b                   	pop    rbx
    1f77:	5d                   	pop    rbp
    1f78:	41 5c                	pop    r12
    1f7a:	41 5d                	pop    r13
    1f7c:	41 5e                	pop    r14
    1f7e:	c3                   	ret
    1f7f:	90                   	nop
    1f80:	49 c7 44 24 10 00 00 	mov    QWORD PTR [r12+0x10],0x0
    1f87:	00 00 
    1f89:	48 8b 3d 90 30 00 00 	mov    rdi,QWORD PTR [rip+0x3090]        # 5020 <stderr@GLIBC_2.2.5>
    1f90:	48 89 d9             	mov    rcx,rbx
    1f93:	be 02 00 00 00       	mov    esi,0x2
    1f98:	31 c0                	xor    eax,eax
    1f9a:	48 8d 15 af 11 00 00 	lea    rdx,[rip+0x11af]        # 3150 <_IO_stdin_used+0x150>
    1fa1:	e8 ba f1 ff ff       	call   1160 <__fprintf_chk@plt>
    1fa6:	48 89 ef             	mov    rdi,rbp
    1fa9:	e8 62 f1 ff ff       	call   1110 <fclose@plt>
    1fae:	66 90                	xchg   ax,ax
    1fb0:	41 bd ff ff ff ff    	mov    r13d,0xffffffff
    1fb6:	eb a3                	jmp    1f5b <matrix_load_bin+0x10b>
    1fb8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    1fbf:	00 
    1fc0:	48 8b 3d 59 30 00 00 	mov    rdi,QWORD PTR [rip+0x3059]        # 5020 <stderr@GLIBC_2.2.5>
    1fc7:	4c 89 f1             	mov    rcx,r14
    1fca:	be 02 00 00 00       	mov    esi,0x2
    1fcf:	31 c0                	xor    eax,eax
    1fd1:	48 8d 15 48 11 00 00 	lea    rdx,[rip+0x1148]        # 3120 <_IO_stdin_used+0x120>
    1fd8:	e8 83 f1 ff ff       	call   1160 <__fprintf_chk@plt>
    1fdd:	48 89 ef             	mov    rdi,rbp
    1fe0:	e8 2b f1 ff ff       	call   1110 <fclose@plt>
    1fe5:	eb c9                	jmp    1fb0 <matrix_load_bin+0x160>
    1fe7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
    1fee:	00 00 
    1ff0:	48 8b 3d 29 30 00 00 	mov    rdi,QWORD PTR [rip+0x3029]        # 5020 <stderr@GLIBC_2.2.5>
    1ff7:	31 c0                	xor    eax,eax
    1ff9:	4c 89 f1             	mov    rcx,r14
    1ffc:	48 8d 15 85 11 00 00 	lea    rdx,[rip+0x1185]        # 3188 <_IO_stdin_used+0x188>
    2003:	be 02 00 00 00       	mov    esi,0x2
    2008:	e8 53 f1 ff ff       	call   1160 <__fprintf_chk@plt>
    200d:	49 8b 7c 24 10       	mov    rdi,QWORD PTR [r12+0x10]
    2012:	48 85 ff             	test   rdi,rdi
    2015:	74 05                	je     201c <matrix_load_bin+0x1cc>
    2017:	e8 c4 f0 ff ff       	call   10e0 <free@plt>
    201c:	49 c7 44 24 10 00 00 	mov    QWORD PTR [r12+0x10],0x0
    2023:	00 00 
    2025:	c5 f1 ef c9          	vpxor  xmm1,xmm1,xmm1
    2029:	48 89 ef             	mov    rdi,rbp
    202c:	c4 c1 7a 7f 0c 24    	vmovdqu XMMWORD PTR [r12],xmm1
    2032:	e8 d9 f0 ff ff       	call   1110 <fclose@plt>
    2037:	e9 74 ff ff ff       	jmp    1fb0 <matrix_load_bin+0x160>
    203c:	48 8b 3d dd 2f 00 00 	mov    rdi,QWORD PTR [rip+0x2fdd]        # 5020 <stderr@GLIBC_2.2.5>
    2043:	4c 89 f1             	mov    rcx,r14
    2046:	be 02 00 00 00       	mov    esi,0x2
    204b:	31 c0                	xor    eax,eax
    204d:	48 8d 15 9c 10 00 00 	lea    rdx,[rip+0x109c]        # 30f0 <_IO_stdin_used+0xf0>
    2054:	e8 07 f1 ff ff       	call   1160 <__fprintf_chk@plt>
    2059:	e9 52 ff ff ff       	jmp    1fb0 <matrix_load_bin+0x160>
    205e:	e8 bd f0 ff ff       	call   1120 <__stack_chk_fail@plt>
    2063:	66 90                	xchg   ax,ax
    2065:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    206c:	00 00 00 00 

0000000000002070 <matrix_store_bin>:
    2070:	f3 0f 1e fa          	endbr64
    2074:	41 55                	push   r13
    2076:	49 89 fd             	mov    r13,rdi
    2079:	41 54                	push   r12
    207b:	55                   	push   rbp
    207c:	53                   	push   rbx
    207d:	48 83 ec 28          	sub    rsp,0x28
    2081:	64 48 8b 2c 25 28 00 	mov    rbp,QWORD PTR fs:0x28
    2088:	00 00 
    208a:	48 89 6c 24 18       	mov    QWORD PTR [rsp+0x18],rbp
    208f:	48 89 f5             	mov    rbp,rsi
    2092:	48 8d 35 da 11 00 00 	lea    rsi,[rip+0x11da]        # 3273 <_IO_stdin_used+0x273>
    2099:	e8 a2 f0 ff ff       	call   1140 <fopen@plt>
    209e:	48 85 c0             	test   rax,rax
    20a1:	0f 84 b5 00 00 00    	je     215c <matrix_store_bin+0xec>
    20a7:	c5 fa 6f 45 00       	vmovdqu xmm0,XMMWORD PTR [rbp+0x0]
    20ac:	48 89 e7             	mov    rdi,rsp
    20af:	48 89 c1             	mov    rcx,rax
    20b2:	ba 02 00 00 00       	mov    edx,0x2
    20b7:	be 08 00 00 00       	mov    esi,0x8
    20bc:	48 89 c3             	mov    rbx,rax
    20bf:	c5 f9 7f 04 24       	vmovdqa XMMWORD PTR [rsp],xmm0
    20c4:	e8 87 f0 ff ff       	call   1150 <fwrite@plt>
    20c9:	48 83 f8 02          	cmp    rax,0x2
    20cd:	75 51                	jne    2120 <matrix_store_bin+0xb0>
    20cf:	4c 8b 65 00          	mov    r12,QWORD PTR [rbp+0x0]
    20d3:	48 8b 7d 10          	mov    rdi,QWORD PTR [rbp+0x10]
    20d7:	48 89 d9             	mov    rcx,rbx
    20da:	be 04 00 00 00       	mov    esi,0x4
    20df:	4c 0f af 65 08       	imul   r12,QWORD PTR [rbp+0x8]
    20e4:	4c 89 e2             	mov    rdx,r12
    20e7:	e8 64 f0 ff ff       	call   1150 <fwrite@plt>
    20ec:	4c 39 e0             	cmp    rax,r12
    20ef:	75 5f                	jne    2150 <matrix_store_bin+0xe0>
    20f1:	48 89 df             	mov    rdi,rbx
    20f4:	e8 17 f0 ff ff       	call   1110 <fclose@plt>
    20f9:	31 c0                	xor    eax,eax
    20fb:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
    2100:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2107:	00 00 
    2109:	75 70                	jne    217b <matrix_store_bin+0x10b>
    210b:	48 83 c4 28          	add    rsp,0x28
    210f:	5b                   	pop    rbx
    2110:	5d                   	pop    rbp
    2111:	41 5c                	pop    r12
    2113:	41 5d                	pop    r13
    2115:	c3                   	ret
    2116:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    211d:	00 00 00 
    2120:	4c 89 e9             	mov    rcx,r13
    2123:	48 8d 15 c6 10 00 00 	lea    rdx,[rip+0x10c6]        # 31f0 <_IO_stdin_used+0x1f0>
    212a:	48 8b 3d ef 2e 00 00 	mov    rdi,QWORD PTR [rip+0x2eef]        # 5020 <stderr@GLIBC_2.2.5>
    2131:	be 02 00 00 00       	mov    esi,0x2
    2136:	31 c0                	xor    eax,eax
    2138:	e8 23 f0 ff ff       	call   1160 <__fprintf_chk@plt>
    213d:	48 89 df             	mov    rdi,rbx
    2140:	e8 cb ef ff ff       	call   1110 <fclose@plt>
    2145:	b8 ff ff ff ff       	mov    eax,0xffffffff
    214a:	eb af                	jmp    20fb <matrix_store_bin+0x8b>
    214c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    2150:	4c 89 e9             	mov    rcx,r13
    2153:	48 8d 15 ce 10 00 00 	lea    rdx,[rip+0x10ce]        # 3228 <_IO_stdin_used+0x228>
    215a:	eb ce                	jmp    212a <matrix_store_bin+0xba>
    215c:	48 8b 3d bd 2e 00 00 	mov    rdi,QWORD PTR [rip+0x2ebd]        # 5020 <stderr@GLIBC_2.2.5>
    2163:	4c 89 e9             	mov    rcx,r13
    2166:	be 02 00 00 00       	mov    esi,0x2
    216b:	31 c0                	xor    eax,eax
    216d:	48 8d 15 44 10 00 00 	lea    rdx,[rip+0x1044]        # 31b8 <_IO_stdin_used+0x1b8>
    2174:	e8 e7 ef ff ff       	call   1160 <__fprintf_chk@plt>
    2179:	eb ca                	jmp    2145 <matrix_store_bin+0xd5>
    217b:	e8 a0 ef ff ff       	call   1120 <__stack_chk_fail@plt>

Disassembly of section .fini:

0000000000002180 <_fini>:
    2180:	f3 0f 1e fa          	endbr64
    2184:	48 83 ec 08          	sub    rsp,0x8
    2188:	48 83 c4 08          	add    rsp,0x8
    218c:	c3                   	ret
