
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
    11eb:	0f 85 26 0a 00 00    	jne    1c17 <main+0xa97>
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
    1211:	48 89 b5 18 ff ff ff 	mov    QWORD PTR [rbp-0xe8],rsi
    1218:	e8 e3 fe ff ff       	call   1100 <clock_gettime@plt>
    121d:	48 8b 45 b0          	mov    rax,QWORD PTR [rbp-0x50]
    1221:	48 8d b5 70 ff ff ff 	lea    rsi,[rbp-0x90]
    1228:	48 8b 55 b8          	mov    rdx,QWORD PTR [rbp-0x48]
    122c:	48 89 b5 10 ff ff ff 	mov    QWORD PTR [rbp-0xf0],rsi
    1233:	48 8b 7b 08          	mov    rdi,QWORD PTR [rbx+0x8]
    1237:	48 89 85 08 ff ff ff 	mov    QWORD PTR [rbp-0xf8],rax
    123e:	48 89 95 00 ff ff ff 	mov    QWORD PTR [rbp-0x100],rdx
    1245:	e8 d6 0b 00 00       	call   1e20 <matrix_load_bin>
    124a:	85 c0                	test   eax,eax
    124c:	75 8b                	jne    11d9 <main+0x59>
    124e:	48 8b 7b 10          	mov    rdi,QWORD PTR [rbx+0x10]
    1252:	48 8d 75 90          	lea    rsi,[rbp-0x70]
    1256:	48 89 b5 e8 fe ff ff 	mov    QWORD PTR [rbp-0x118],rsi
    125d:	e8 be 0b 00 00       	call   1e20 <matrix_load_bin>
    1262:	85 c0                	test   eax,eax
    1264:	0f 85 8b 00 00 00    	jne    12f5 <main+0x175>
    126a:	48 8b b5 18 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xe8]
    1271:	bf 01 00 00 00       	mov    edi,0x1
    1276:	e8 85 fe ff ff       	call   1100 <clock_gettime@plt>
    127b:	48 8b 4d b0          	mov    rcx,QWORD PTR [rbp-0x50]
    127f:	48 8b 7d b8          	mov    rdi,QWORD PTR [rbp-0x48]
    1283:	4c 8b 9d 70 ff ff ff 	mov    r11,QWORD PTR [rbp-0x90]
    128a:	4c 8b a5 78 ff ff ff 	mov    r12,QWORD PTR [rbp-0x88]
    1291:	4c 8b 4d 90          	mov    r9,QWORD PTR [rbp-0x70]
    1295:	4c 8b 45 98          	mov    r8,QWORD PTR [rbp-0x68]
    1299:	48 89 8d e0 fe ff ff 	mov    QWORD PTR [rbp-0x120],rcx
    12a0:	48 89 bd d8 fe ff ff 	mov    QWORD PTR [rbp-0x128],rdi
    12a7:	4c 89 9d 38 ff ff ff 	mov    QWORD PTR [rbp-0xc8],r11
    12ae:	4d 39 e1             	cmp    r9,r12
    12b1:	74 53                	je     1306 <main+0x186>
    12b3:	52                   	push   rdx
    12b4:	48 8b 3d 65 3d 00 00 	mov    rdi,QWORD PTR [rip+0x3d65]        # 5020 <stderr@GLIBC_2.2.5>
    12bb:	41 50                	push   r8
    12bd:	4c 89 d9             	mov    rcx,r11
    12c0:	be 02 00 00 00       	mov    esi,0x2
    12c5:	4d 89 e0             	mov    r8,r12
    12c8:	48 8d 15 71 1d 00 00 	lea    rdx,[rip+0x1d71]        # 3040 <_IO_stdin_used+0x40>
    12cf:	31 c0                	xor    eax,eax
    12d1:	e8 8a fe ff ff       	call   1160 <__fprintf_chk@plt>
    12d6:	48 8b bd 10 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf0]
    12dd:	e8 ce 0a 00 00       	call   1db0 <matrix_free>
    12e2:	48 8b bd e8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x118]
    12e9:	e8 c2 0a 00 00       	call   1db0 <matrix_free>
    12ee:	59                   	pop    rcx
    12ef:	5e                   	pop    rsi
    12f0:	e9 e4 fe ff ff       	jmp    11d9 <main+0x59>
    12f5:	48 8b bd 10 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf0]
    12fc:	e8 af 0a 00 00       	call   1db0 <matrix_free>
    1301:	e9 d3 fe ff ff       	jmp    11d9 <main+0x59>
    1306:	c5 fa 7e ad 38 ff ff 	vmovq  xmm5,QWORD PTR [rbp-0xc8]
    130d:	ff 
    130e:	4c 89 c6             	mov    rsi,r8
    1311:	4c 89 85 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],r8
    1318:	4c 89 a5 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],r12
    131f:	c4 c1 f9 7e ef       	vmovq  r15,xmm5
    1324:	c4 c3 d1 22 c0 01    	vpinsrq xmm0,xmm5,r8,0x1
    132a:	4c 89 ff             	mov    rdi,r15
    132d:	c5 f9 7f 45 b0       	vmovdqa XMMWORD PTR [rbp-0x50],xmm0
    1332:	e8 f9 09 00 00       	call   1d30 <matrix_alloc_aligned>
    1337:	48 85 c0             	test   rax,rax
    133a:	4c 8b 85 58 ff ff ff 	mov    r8,QWORD PTR [rbp-0xa8]
    1341:	49 89 c6             	mov    r14,rax
    1344:	48 89 45 c0          	mov    QWORD PTR [rbp-0x40],rax
    1348:	0f 84 8b 08 00 00    	je     1bd9 <main+0xa59>
    134e:	4d 89 fd             	mov    r13,r15
    1351:	45 31 db             	xor    r11d,r11d
    1354:	4c 8b bd 50 ff ff ff 	mov    r15,QWORD PTR [rbp-0xb0]
    135b:	4d 0f af e8          	imul   r13,r8
    135f:	eb 1a                	jmp    137b <main+0x1fb>
    1361:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    1365:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    136c:	00 00 00 00 
    1370:	43 c7 04 9e 00 00 00 	mov    DWORD PTR [r14+r11*4],0x0
    1377:	00 
    1378:	49 ff c3             	inc    r11
    137b:	4d 39 dd             	cmp    r13,r11
    137e:	75 f0                	jne    1370 <main+0x1f0>
    1380:	4c 8b 4d 80          	mov    r9,QWORD PTR [rbp-0x80]
    1384:	48 8d b5 60 ff ff ff 	lea    rsi,[rbp-0xa0]
    138b:	4c 8b 6d a0          	mov    r13,QWORD PTR [rbp-0x60]
    138f:	bf 01 00 00 00       	mov    edi,0x1
    1394:	4c 89 bd 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],r15
    139b:	4c 89 85 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],r8
    13a2:	48 89 b5 d0 fe ff ff 	mov    QWORD PTR [rbp-0x130],rsi
    13a9:	4c 89 8d f8 fe ff ff 	mov    QWORD PTR [rbp-0x108],r9
    13b0:	e8 4b fd ff ff       	call   1100 <clock_gettime@plt>
    13b5:	4c 8b 85 58 ff ff ff 	mov    r8,QWORD PTR [rbp-0xa8]
    13bc:	48 c7 c1 fc ff ff ff 	mov    rcx,0xfffffffffffffffc
    13c3:	48 8b 85 68 ff ff ff 	mov    rax,QWORD PTR [rbp-0x98]
    13ca:	4c 29 e9             	sub    rcx,r13
    13cd:	48 89 9d b8 fe ff ff 	mov    QWORD PTR [rbp-0x148],rbx
    13d4:	4c 89 b5 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],r14
    13db:	48 89 8d f0 fe ff ff 	mov    QWORD PTR [rbp-0x110],rcx
    13e2:	45 31 db             	xor    r11d,r11d
    13e5:	45 31 c9             	xor    r9d,r9d
    13e8:	31 db                	xor    ebx,ebx
    13ea:	4c 8b 95 60 ff ff ff 	mov    r10,QWORD PTR [rbp-0xa0]
    13f1:	4c 89 c6             	mov    rsi,r8
    13f4:	48 8b 8d 48 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xb8]
    13fb:	49 8d 50 ff          	lea    rdx,[r8-0x1]
    13ff:	4e 8d 3c 85 00 00 00 	lea    r15,[r8*4+0x0]
    1406:	00 
    1407:	48 c1 ee 03          	shr    rsi,0x3
    140b:	48 89 85 c0 fe ff ff 	mov    QWORD PTR [rbp-0x140],rax
    1412:	48 89 95 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],rdx
    1419:	4c 89 f0             	mov    rax,r14
    141c:	48 c1 e6 05          	shl    rsi,0x5
    1420:	4c 89 95 c8 fe ff ff 	mov    QWORD PTR [rbp-0x138],r10
    1427:	49 89 f6             	mov    r14,rsi
    142a:	4c 3b 8d 38 ff ff ff 	cmp    r9,QWORD PTR [rbp-0xc8]
    1431:	0f 84 27 05 00 00    	je     195e <main+0x7de>
    1437:	4e 8d 24 38          	lea    r12,[rax+r15*1]
    143b:	48 85 c9             	test   rcx,rcx
    143e:	0f 84 e4 04 00 00    	je     1928 <main+0x7a8>
    1444:	4d 85 c0             	test   r8,r8
    1447:	0f 84 37 07 00 00    	je     1b84 <main+0xa04>
    144d:	48 8b bd f8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x108]
    1454:	4c 8b 95 f0 fe ff ff 	mov    r10,QWORD PTR [rbp-0x110]
    145b:	4c 89 ea             	mov    rdx,r13
    145e:	4e 8d 24 38          	lea    r12,[rax+r15*1]
    1462:	4c 89 8d 30 ff ff ff 	mov    QWORD PTR [rbp-0xd0],r9
    1469:	48 89 8d 28 ff ff ff 	mov    QWORD PTR [rbp-0xd8],rcx
    1470:	48 8d 34 9f          	lea    rsi,[rdi+rbx*4]
    1474:	48 01 cb             	add    rbx,rcx
    1477:	49 01 c2             	add    r10,rax
    147a:	48 8d 3c 9f          	lea    rdi,[rdi+rbx*4]
    147e:	48 89 9d 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],rbx
    1485:	48 89 bd 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],rdi
    148c:	31 ff                	xor    edi,edi
    148e:	48 83 bd 50 ff ff ff 	cmp    QWORD PTR [rbp-0xb0],0x2
    1495:	02 
    1496:	c5 fa 10 0e          	vmovss xmm1,DWORD PTR [rsi]
    149a:	0f 86 c7 02 00 00    	jbe    1767 <main+0x5e7>
    14a0:	4c 89 a5 40 ff ff ff 	mov    QWORD PTR [rbp-0xc0],r12
    14a7:	49 83 fa 18          	cmp    r10,0x18
    14ab:	0f 86 af 02 00 00    	jbe    1760 <main+0x5e0>
    14b1:	48 83 bd 50 ff ff ff 	cmp    QWORD PTR [rbp-0xb0],0x6
    14b8:	06 
    14b9:	0f 86 95 04 00 00    	jbe    1954 <main+0x7d4>
    14bf:	49 8d 5e e0          	lea    rbx,[r14-0x20]
    14c3:	c4 e2 7d 18 e9       	vbroadcastss ymm5,xmm1
    14c8:	45 31 e4             	xor    r12d,r12d
    14cb:	48 c1 eb 05          	shr    rbx,0x5
    14cf:	48 ff c3             	inc    rbx
    14d2:	83 e3 07             	and    ebx,0x7
    14d5:	0f 84 cc 00 00 00    	je     15a7 <main+0x427>
    14db:	48 83 fb 01          	cmp    rbx,0x1
    14df:	0f 84 a3 00 00 00    	je     1588 <main+0x408>
    14e5:	48 83 fb 02          	cmp    rbx,0x2
    14e9:	0f 84 83 00 00 00    	je     1572 <main+0x3f2>
    14ef:	48 83 fb 03          	cmp    rbx,0x3
    14f3:	74 67                	je     155c <main+0x3dc>
    14f5:	48 83 fb 04          	cmp    rbx,0x4
    14f9:	74 4b                	je     1546 <main+0x3c6>
    14fb:	48 83 fb 05          	cmp    rbx,0x5
    14ff:	74 2f                	je     1530 <main+0x3b0>
    1501:	48 83 fb 06          	cmp    rbx,0x6
    1505:	74 13                	je     151a <main+0x39a>
    1507:	c5 fc 10 02          	vmovups ymm0,YMMWORD PTR [rdx]
    150b:	41 bc 20 00 00 00    	mov    r12d,0x20
    1511:	c4 e2 55 a8 00       	vfmadd213ps ymm0,ymm5,YMMWORD PTR [rax]
    1516:	c5 fc 11 00          	vmovups YMMWORD PTR [rax],ymm0
    151a:	c4 a1 7c 10 1c 22    	vmovups ymm3,YMMWORD PTR [rdx+r12*1]
    1520:	c4 a2 55 a8 1c 20    	vfmadd213ps ymm3,ymm5,YMMWORD PTR [rax+r12*1]
    1526:	c4 a1 7c 11 1c 20    	vmovups YMMWORD PTR [rax+r12*1],ymm3
    152c:	49 83 c4 20          	add    r12,0x20
    1530:	c4 a1 7c 10 14 22    	vmovups ymm2,YMMWORD PTR [rdx+r12*1]
    1536:	c4 a2 55 a8 14 20    	vfmadd213ps ymm2,ymm5,YMMWORD PTR [rax+r12*1]
    153c:	c4 a1 7c 11 14 20    	vmovups YMMWORD PTR [rax+r12*1],ymm2
    1542:	49 83 c4 20          	add    r12,0x20
    1546:	c4 a1 7c 10 3c 22    	vmovups ymm7,YMMWORD PTR [rdx+r12*1]
    154c:	c4 a2 55 a8 3c 20    	vfmadd213ps ymm7,ymm5,YMMWORD PTR [rax+r12*1]
    1552:	c4 a1 7c 11 3c 20    	vmovups YMMWORD PTR [rax+r12*1],ymm7
    1558:	49 83 c4 20          	add    r12,0x20
    155c:	c4 a1 7c 10 24 22    	vmovups ymm4,YMMWORD PTR [rdx+r12*1]
    1562:	c4 a2 55 a8 24 20    	vfmadd213ps ymm4,ymm5,YMMWORD PTR [rax+r12*1]
    1568:	c4 a1 7c 11 24 20    	vmovups YMMWORD PTR [rax+r12*1],ymm4
    156e:	49 83 c4 20          	add    r12,0x20
    1572:	c4 21 7c 10 04 22    	vmovups ymm8,YMMWORD PTR [rdx+r12*1]
    1578:	c4 22 55 a8 04 20    	vfmadd213ps ymm8,ymm5,YMMWORD PTR [rax+r12*1]
    157e:	c4 21 7c 11 04 20    	vmovups YMMWORD PTR [rax+r12*1],ymm8
    1584:	49 83 c4 20          	add    r12,0x20
    1588:	c4 21 7c 10 0c 22    	vmovups ymm9,YMMWORD PTR [rdx+r12*1]
    158e:	c4 22 55 a8 0c 20    	vfmadd213ps ymm9,ymm5,YMMWORD PTR [rax+r12*1]
    1594:	c4 21 7c 11 0c 20    	vmovups YMMWORD PTR [rax+r12*1],ymm9
    159a:	49 83 c4 20          	add    r12,0x20
    159e:	4d 39 e6             	cmp    r14,r12
    15a1:	0f 84 d3 00 00 00    	je     167a <main+0x4fa>
    15a7:	c4 21 7c 10 14 22    	vmovups ymm10,YMMWORD PTR [rdx+r12*1]
    15ad:	c4 22 55 a8 14 20    	vfmadd213ps ymm10,ymm5,YMMWORD PTR [rax+r12*1]
    15b3:	c4 21 7c 11 14 20    	vmovups YMMWORD PTR [rax+r12*1],ymm10
    15b9:	c4 21 7c 10 5c 22 20 	vmovups ymm11,YMMWORD PTR [rdx+r12*1+0x20]
    15c0:	c4 42 55 a8 5c 04 20 	vfmadd213ps ymm11,ymm5,YMMWORD PTR [r12+rax*1+0x20]
    15c7:	c4 41 7c 11 5c 04 20 	vmovups YMMWORD PTR [r12+rax*1+0x20],ymm11
    15ce:	c4 21 7c 10 64 22 40 	vmovups ymm12,YMMWORD PTR [rdx+r12*1+0x40]
    15d5:	c4 42 55 a8 64 04 40 	vfmadd213ps ymm12,ymm5,YMMWORD PTR [r12+rax*1+0x40]
    15dc:	c4 41 7c 11 64 04 40 	vmovups YMMWORD PTR [r12+rax*1+0x40],ymm12
    15e3:	c4 a1 7c 10 74 22 60 	vmovups ymm6,YMMWORD PTR [rdx+r12*1+0x60]
    15ea:	c4 c2 55 a8 74 04 60 	vfmadd213ps ymm6,ymm5,YMMWORD PTR [r12+rax*1+0x60]
    15f1:	c4 c1 7c 11 74 04 60 	vmovups YMMWORD PTR [r12+rax*1+0x60],ymm6
    15f8:	c4 21 7c 10 ac 22 80 	vmovups ymm13,YMMWORD PTR [rdx+r12*1+0x80]
    15ff:	00 00 00 
    1602:	c4 42 55 a8 ac 04 80 	vfmadd213ps ymm13,ymm5,YMMWORD PTR [r12+rax*1+0x80]
    1609:	00 00 00 
    160c:	c4 41 7c 11 ac 04 80 	vmovups YMMWORD PTR [r12+rax*1+0x80],ymm13
    1613:	00 00 00 
    1616:	c4 21 7c 10 b4 22 a0 	vmovups ymm14,YMMWORD PTR [rdx+r12*1+0xa0]
    161d:	00 00 00 
    1620:	c4 42 55 a8 b4 04 a0 	vfmadd213ps ymm14,ymm5,YMMWORD PTR [r12+rax*1+0xa0]
    1627:	00 00 00 
    162a:	c4 41 7c 11 b4 04 a0 	vmovups YMMWORD PTR [r12+rax*1+0xa0],ymm14
    1631:	00 00 00 
    1634:	c4 21 7c 10 bc 22 c0 	vmovups ymm15,YMMWORD PTR [rdx+r12*1+0xc0]
    163b:	00 00 00 
    163e:	c4 42 55 a8 bc 04 c0 	vfmadd213ps ymm15,ymm5,YMMWORD PTR [r12+rax*1+0xc0]
    1645:	00 00 00 
    1648:	c4 41 7c 11 bc 04 c0 	vmovups YMMWORD PTR [r12+rax*1+0xc0],ymm15
    164f:	00 00 00 
    1652:	c4 a1 7c 10 84 22 e0 	vmovups ymm0,YMMWORD PTR [rdx+r12*1+0xe0]
    1659:	00 00 00 
    165c:	49 81 c4 00 01 00 00 	add    r12,0x100
    1663:	c4 c2 55 a8 44 04 e0 	vfmadd213ps ymm0,ymm5,YMMWORD PTR [r12+rax*1-0x20]
    166a:	c4 c1 7c 11 44 04 e0 	vmovups YMMWORD PTR [r12+rax*1-0x20],ymm0
    1671:	4d 39 e6             	cmp    r14,r12
    1674:	0f 85 2d ff ff ff    	jne    15a7 <main+0x427>
    167a:	41 f6 c0 07          	test   r8b,0x7
    167e:	0f 84 b4 00 00 00    	je     1738 <main+0x5b8>
    1684:	4d 89 c1             	mov    r9,r8
    1687:	4c 89 c1             	mov    rcx,r8
    168a:	41 83 e1 07          	and    r9d,0x7
    168e:	48 83 e1 f8          	and    rcx,0xfffffffffffffff8
    1692:	49 8d 59 ff          	lea    rbx,[r9-0x1]
    1696:	48 83 fb 02          	cmp    rbx,0x2
    169a:	76 34                	jbe    16d0 <main+0x550>
    169c:	4c 8b a5 58 ff ff ff 	mov    r12,QWORD PTR [rbp-0xa8]
    16a3:	4a 8d 1c 19          	lea    rbx,[rcx+r11*1]
    16a7:	c4 e2 79 18 e9       	vbroadcastss xmm5,xmm1
    16ac:	49 8d 1c 9c          	lea    rbx,[r12+rbx*4]
    16b0:	4c 8d 24 0f          	lea    r12,[rdi+rcx*1]
    16b4:	c5 f8 10 1b          	vmovups xmm3,XMMWORD PTR [rbx]
    16b8:	c4 82 61 98 6c a5 00 	vfmadd132ps xmm5,xmm3,XMMWORD PTR [r13+r12*4+0x0]
    16bf:	c5 f8 11 2b          	vmovups XMMWORD PTR [rbx],xmm5
    16c3:	41 f6 c1 03          	test   r9b,0x3
    16c7:	74 6f                	je     1738 <main+0x5b8>
    16c9:	49 83 e1 fc          	and    r9,0xfffffffffffffffc
    16cd:	4c 01 c9             	add    rcx,r9
    16d0:	4c 8b a5 58 ff ff ff 	mov    r12,QWORD PTR [rbp-0xa8]
    16d7:	48 8d 1c 0f          	lea    rbx,[rdi+rcx*1]
    16db:	4e 8d 0c 19          	lea    r9,[rcx+r11*1]
    16df:	c4 c1 7a 10 54 9d 00 	vmovss xmm2,DWORD PTR [r13+rbx*4+0x0]
    16e6:	c4 82 71 a9 14 8c    	vfmadd213ss xmm2,xmm1,DWORD PTR [r12+r9*4]
    16ec:	c4 81 7a 11 14 8c    	vmovss DWORD PTR [r12+r9*4],xmm2
    16f2:	4c 8d 49 01          	lea    r9,[rcx+0x1]
    16f6:	4d 39 c1             	cmp    r9,r8
    16f9:	73 3d                	jae    1738 <main+0x5b8>
    16fb:	4b 8d 1c 19          	lea    rbx,[r9+r11*1]
    16ff:	49 01 f9             	add    r9,rdi
    1702:	48 83 c1 02          	add    rcx,0x2
    1706:	c4 81 7a 10 7c 8d 00 	vmovss xmm7,DWORD PTR [r13+r9*4+0x0]
    170d:	c4 c2 71 a9 3c 9c    	vfmadd213ss xmm7,xmm1,DWORD PTR [r12+rbx*4]
    1713:	c4 c1 7a 11 3c 9c    	vmovss DWORD PTR [r12+rbx*4],xmm7
    1719:	4c 39 c1             	cmp    rcx,r8
    171c:	73 1a                	jae    1738 <main+0x5b8>
    171e:	4e 8d 0c 19          	lea    r9,[rcx+r11*1]
    1722:	48 01 f9             	add    rcx,rdi
    1725:	c4 81 7a 10 24 8c    	vmovss xmm4,DWORD PTR [r12+r9*4]
    172b:	c4 c2 59 99 4c 8d 00 	vfmadd132ss xmm1,xmm4,DWORD PTR [r13+rcx*4+0x0]
    1732:	c4 81 7a 11 0c 8c    	vmovss DWORD PTR [r12+r9*4],xmm1
    1738:	48 83 c6 04          	add    rsi,0x4
    173c:	48 3b b5 48 ff ff ff 	cmp    rsi,QWORD PTR [rbp-0xb8]
    1743:	0f 84 ed 01 00 00    	je     1936 <main+0x7b6>
    1749:	4d 29 fa             	sub    r10,r15
    174c:	c5 fa 10 0e          	vmovss xmm1,DWORD PTR [rsi]
    1750:	4c 01 fa             	add    rdx,r15
    1753:	4c 01 c7             	add    rdi,r8
    1756:	49 83 fa 18          	cmp    r10,0x18
    175a:	0f 87 51 fd ff ff    	ja     14b1 <main+0x331>
    1760:	4c 8b a5 40 ff ff ff 	mov    r12,QWORD PTR [rbp-0xc0]
    1767:	4c 89 e3             	mov    rbx,r12
    176a:	49 89 d1             	mov    r9,rdx
    176d:	48 89 c1             	mov    rcx,rax
    1770:	48 29 c3             	sub    rbx,rax
    1773:	48 83 eb 04          	sub    rbx,0x4
    1777:	48 c1 eb 02          	shr    rbx,0x2
    177b:	48 ff c3             	inc    rbx
    177e:	83 e3 07             	and    ebx,0x7
    1781:	0f 84 da 00 00 00    	je     1861 <main+0x6e1>
    1787:	48 83 fb 01          	cmp    rbx,0x1
    178b:	0f 84 af 00 00 00    	je     1840 <main+0x6c0>
    1791:	48 83 fb 02          	cmp    rbx,0x2
    1795:	0f 84 8d 00 00 00    	je     1828 <main+0x6a8>
    179b:	48 83 fb 03          	cmp    rbx,0x3
    179f:	74 6f                	je     1810 <main+0x690>
    17a1:	48 83 fb 04          	cmp    rbx,0x4
    17a5:	74 51                	je     17f8 <main+0x678>
    17a7:	48 83 fb 05          	cmp    rbx,0x5
    17ab:	74 33                	je     17e0 <main+0x660>
    17ad:	48 83 fb 06          	cmp    rbx,0x6
    17b1:	74 15                	je     17c8 <main+0x648>
    17b3:	c5 7a 10 02          	vmovss xmm8,DWORD PTR [rdx]
    17b7:	48 8d 48 04          	lea    rcx,[rax+0x4]
    17bb:	4c 8d 4a 04          	lea    r9,[rdx+0x4]
    17bf:	c4 62 71 a9 00       	vfmadd213ss xmm8,xmm1,DWORD PTR [rax]
    17c4:	c5 7a 11 00          	vmovss DWORD PTR [rax],xmm8
    17c8:	c4 41 7a 10 09       	vmovss xmm9,DWORD PTR [r9]
    17cd:	48 83 c1 04          	add    rcx,0x4
    17d1:	49 83 c1 04          	add    r9,0x4
    17d5:	c4 62 71 a9 49 fc    	vfmadd213ss xmm9,xmm1,DWORD PTR [rcx-0x4]
    17db:	c5 7a 11 49 fc       	vmovss DWORD PTR [rcx-0x4],xmm9
    17e0:	c4 41 7a 10 11       	vmovss xmm10,DWORD PTR [r9]
    17e5:	48 83 c1 04          	add    rcx,0x4
    17e9:	49 83 c1 04          	add    r9,0x4
    17ed:	c4 62 71 a9 51 fc    	vfmadd213ss xmm10,xmm1,DWORD PTR [rcx-0x4]
    17f3:	c5 7a 11 51 fc       	vmovss DWORD PTR [rcx-0x4],xmm10
    17f8:	c4 41 7a 10 19       	vmovss xmm11,DWORD PTR [r9]
    17fd:	48 83 c1 04          	add    rcx,0x4
    1801:	49 83 c1 04          	add    r9,0x4
    1805:	c4 62 71 a9 59 fc    	vfmadd213ss xmm11,xmm1,DWORD PTR [rcx-0x4]
    180b:	c5 7a 11 59 fc       	vmovss DWORD PTR [rcx-0x4],xmm11
    1810:	c4 41 7a 10 21       	vmovss xmm12,DWORD PTR [r9]
    1815:	48 83 c1 04          	add    rcx,0x4
    1819:	49 83 c1 04          	add    r9,0x4
    181d:	c4 62 71 a9 61 fc    	vfmadd213ss xmm12,xmm1,DWORD PTR [rcx-0x4]
    1823:	c5 7a 11 61 fc       	vmovss DWORD PTR [rcx-0x4],xmm12
    1828:	c4 c1 7a 10 31       	vmovss xmm6,DWORD PTR [r9]
    182d:	48 83 c1 04          	add    rcx,0x4
    1831:	49 83 c1 04          	add    r9,0x4
    1835:	c4 e2 71 a9 71 fc    	vfmadd213ss xmm6,xmm1,DWORD PTR [rcx-0x4]
    183b:	c5 fa 11 71 fc       	vmovss DWORD PTR [rcx-0x4],xmm6
    1840:	c4 41 7a 10 29       	vmovss xmm13,DWORD PTR [r9]
    1845:	48 83 c1 04          	add    rcx,0x4
    1849:	49 83 c1 04          	add    r9,0x4
    184d:	c4 62 71 a9 69 fc    	vfmadd213ss xmm13,xmm1,DWORD PTR [rcx-0x4]
    1853:	c5 7a 11 69 fc       	vmovss DWORD PTR [rcx-0x4],xmm13
    1858:	4c 39 e1             	cmp    rcx,r12
    185b:	0f 84 98 00 00 00    	je     18f9 <main+0x779>
    1861:	c4 41 7a 10 31       	vmovss xmm14,DWORD PTR [r9]
    1866:	48 83 c1 20          	add    rcx,0x20
    186a:	49 83 c1 20          	add    r9,0x20
    186e:	c4 62 71 a9 71 e0    	vfmadd213ss xmm14,xmm1,DWORD PTR [rcx-0x20]
    1874:	c5 7a 11 71 e0       	vmovss DWORD PTR [rcx-0x20],xmm14
    1879:	c4 41 7a 10 79 e4    	vmovss xmm15,DWORD PTR [r9-0x1c]
    187f:	c4 62 71 a9 79 e4    	vfmadd213ss xmm15,xmm1,DWORD PTR [rcx-0x1c]
    1885:	c5 7a 11 79 e4       	vmovss DWORD PTR [rcx-0x1c],xmm15
    188a:	c4 c1 7a 10 41 e8    	vmovss xmm0,DWORD PTR [r9-0x18]
    1890:	c4 e2 71 a9 41 e8    	vfmadd213ss xmm0,xmm1,DWORD PTR [rcx-0x18]
    1896:	c5 fa 11 41 e8       	vmovss DWORD PTR [rcx-0x18],xmm0
    189b:	c4 c1 7a 10 69 ec    	vmovss xmm5,DWORD PTR [r9-0x14]
    18a1:	c4 e2 71 a9 69 ec    	vfmadd213ss xmm5,xmm1,DWORD PTR [rcx-0x14]
    18a7:	c5 fa 11 69 ec       	vmovss DWORD PTR [rcx-0x14],xmm5
    18ac:	c4 c1 7a 10 59 f0    	vmovss xmm3,DWORD PTR [r9-0x10]
    18b2:	c4 e2 71 a9 59 f0    	vfmadd213ss xmm3,xmm1,DWORD PTR [rcx-0x10]
    18b8:	c5 fa 11 59 f0       	vmovss DWORD PTR [rcx-0x10],xmm3
    18bd:	c4 c1 7a 10 51 f4    	vmovss xmm2,DWORD PTR [r9-0xc]
    18c3:	c4 e2 71 a9 51 f4    	vfmadd213ss xmm2,xmm1,DWORD PTR [rcx-0xc]
    18c9:	c5 fa 11 51 f4       	vmovss DWORD PTR [rcx-0xc],xmm2
    18ce:	c4 c1 7a 10 79 f8    	vmovss xmm7,DWORD PTR [r9-0x8]
    18d4:	c4 e2 71 a9 79 f8    	vfmadd213ss xmm7,xmm1,DWORD PTR [rcx-0x8]
    18da:	c5 fa 11 79 f8       	vmovss DWORD PTR [rcx-0x8],xmm7
    18df:	c4 c1 7a 10 61 fc    	vmovss xmm4,DWORD PTR [r9-0x4]
    18e5:	c4 e2 71 a9 61 fc    	vfmadd213ss xmm4,xmm1,DWORD PTR [rcx-0x4]
    18eb:	c5 fa 11 61 fc       	vmovss DWORD PTR [rcx-0x4],xmm4
    18f0:	4c 39 e1             	cmp    rcx,r12
    18f3:	0f 85 68 ff ff ff    	jne    1861 <main+0x6e1>
    18f9:	48 83 c6 04          	add    rsi,0x4
    18fd:	4c 01 fa             	add    rdx,r15
    1900:	4c 01 c7             	add    rdi,r8
    1903:	4d 29 fa             	sub    r10,r15
    1906:	48 3b b5 48 ff ff ff 	cmp    rsi,QWORD PTR [rbp-0xb8]
    190d:	0f 85 7b fb ff ff    	jne    148e <main+0x30e>
    1913:	4c 8b 8d 30 ff ff ff 	mov    r9,QWORD PTR [rbp-0xd0]
    191a:	48 8b 8d 28 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xd8]
    1921:	48 8b 9d 20 ff ff ff 	mov    rbx,QWORD PTR [rbp-0xe0]
    1928:	49 ff c1             	inc    r9
    192b:	4c 89 e0             	mov    rax,r12
    192e:	4d 01 c3             	add    r11,r8
    1931:	e9 f4 fa ff ff       	jmp    142a <main+0x2aa>
    1936:	4c 8b 8d 30 ff ff ff 	mov    r9,QWORD PTR [rbp-0xd0]
    193d:	48 8b 8d 28 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xd8]
    1944:	48 8b 9d 20 ff ff ff 	mov    rbx,QWORD PTR [rbp-0xe0]
    194b:	4c 8b a5 40 ff ff ff 	mov    r12,QWORD PTR [rbp-0xc0]
    1952:	eb d4                	jmp    1928 <main+0x7a8>
    1954:	4d 89 c1             	mov    r9,r8
    1957:	31 c9                	xor    ecx,ecx
    1959:	e9 3e fd ff ff       	jmp    169c <main+0x51c>
    195e:	4c 8b ad d0 fe ff ff 	mov    r13,QWORD PTR [rbp-0x130]
    1965:	48 8b 9d b8 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x148]
    196c:	4c 89 85 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],r8
    1973:	4c 89 8d 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],r9
    197a:	48 89 8d 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],rcx
    1981:	bf 01 00 00 00       	mov    edi,0x1
    1986:	c5 f8 77             	vzeroupper
    1989:	4c 89 ee             	mov    rsi,r13
    198c:	e8 6f f7 ff ff       	call   1100 <clock_gettime@plt>
    1991:	4c 89 ee             	mov    rsi,r13
    1994:	bf 01 00 00 00       	mov    edi,0x1
    1999:	4c 8b b5 60 ff ff ff 	mov    r14,QWORD PTR [rbp-0xa0]
    19a0:	4c 8b a5 68 ff ff ff 	mov    r12,QWORD PTR [rbp-0x98]
    19a7:	e8 54 f7 ff ff       	call   1100 <clock_gettime@plt>
    19ac:	48 8b 7b 18          	mov    rdi,QWORD PTR [rbx+0x18]
    19b0:	48 8b b5 18 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xe8]
    19b7:	4c 8b ad 60 ff ff ff 	mov    r13,QWORD PTR [rbp-0xa0]
    19be:	4c 8b bd 68 ff ff ff 	mov    r15,QWORD PTR [rbp-0x98]
    19c5:	e8 76 06 00 00       	call   2040 <matrix_store_bin>
    19ca:	48 8b bd 58 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xa8]
    19d1:	85 c0                	test   eax,eax
    19d3:	4c 8b 9d 50 ff ff ff 	mov    r11,QWORD PTR [rbp-0xb0]
    19da:	4c 8b 85 48 ff ff ff 	mov    r8,QWORD PTR [rbp-0xb8]
    19e1:	89 c3                	mov    ebx,eax
    19e3:	0f 85 a7 01 00 00    	jne    1b90 <main+0xa10>
    19e9:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
    19ed:	48 8b b5 d0 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x130]
    19f4:	48 89 bd 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],rdi
    19fb:	bf 01 00 00 00       	mov    edi,0x1
    1a00:	c4 c1 e3 2a ce       	vcvtsi2sd xmm1,xmm3,r14
    1a05:	c4 c1 e3 2a d4       	vcvtsi2sd xmm2,xmm3,r12
    1a0a:	c4 e2 f1 99 15 4d 18 	vfmadd132sd xmm2,xmm1,QWORD PTR [rip+0x184d]        # 3260 <_IO_stdin_used+0x260>
    1a11:	00 00 
    1a13:	4c 89 9d 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],r11
    1a1a:	4c 89 85 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],r8
    1a21:	c4 c1 f9 7e d6       	vmovq  r14,xmm2
    1a26:	e8 d5 f6 ff ff       	call   1100 <clock_gettime@plt>
    1a2b:	c5 7b 10 1d 2d 18 00 	vmovsd xmm11,QWORD PTR [rip+0x182d]        # 3260 <_IO_stdin_used+0x260>
    1a32:	00 
    1a33:	c5 c8 57 f6          	vxorps xmm6,xmm6,xmm6
    1a37:	c4 e1 cb 2a a5 68 ff 	vcvtsi2sd xmm4,xmm6,QWORD PTR [rbp-0x98]
    1a3e:	ff ff 
    1a40:	c4 61 cb 2a 85 d8 fe 	vcvtsi2sd xmm8,xmm6,QWORD PTR [rbp-0x128]
    1a47:	ff ff 
    1a49:	c4 41 5b 58 c8       	vaddsd xmm9,xmm4,xmm8
    1a4e:	c4 e1 cb 2a bd 60 ff 	vcvtsi2sd xmm7,xmm6,QWORD PTR [rbp-0xa0]
    1a55:	ff ff 
    1a57:	c4 61 cb 2a 95 e0 fe 	vcvtsi2sd xmm10,xmm6,QWORD PTR [rbp-0x120]
    1a5e:	ff ff 
    1a60:	c4 61 cb 2a a5 00 ff 	vcvtsi2sd xmm12,xmm6,QWORD PTR [rbp-0x100]
    1a67:	ff ff 
    1a69:	c4 41 cb 2a ef       	vcvtsi2sd xmm13,xmm6,r15
    1a6e:	c4 61 cb 2a b5 08 ff 	vcvtsi2sd xmm14,xmm6,QWORD PTR [rbp-0xf8]
    1a75:	ff ff 
    1a77:	c4 e1 cb 2a 8d c0 fe 	vcvtsi2sd xmm1,xmm6,QWORD PTR [rbp-0x140]
    1a7e:	ff ff 
    1a80:	c4 e1 cb 2a 95 c8 fe 	vcvtsi2sd xmm2,xmm6,QWORD PTR [rbp-0x138]
    1a87:	ff ff 
    1a89:	c4 c1 cb 2a ed       	vcvtsi2sd xmm5,xmm6,r13
    1a8e:	c5 d9 57 e4          	vxorpd xmm4,xmm4,xmm4
    1a92:	c4 42 c1 9d e3       	vfnmadd132sd xmm12,xmm7,xmm11
    1a97:	c4 42 a9 99 cb       	vfmadd132sd xmm9,xmm10,xmm11
    1a9c:	c4 c1 f9 6e fe       	vmovq  xmm7,r14
    1aa1:	c4 42 89 99 eb       	vfmadd132sd xmm13,xmm14,xmm11
    1aa6:	c4 c2 e9 99 cb       	vfmadd132sd xmm1,xmm2,xmm11
    1aab:	c5 b3 5c c5          	vsubsd xmm0,xmm9,xmm5
    1aaf:	c4 41 1b 5c fd       	vsubsd xmm15,xmm12,xmm13
    1ab4:	c5 c3 5c c9          	vsubsd xmm1,xmm7,xmm1
    1ab8:	c5 83 58 d8          	vaddsd xmm3,xmm15,xmm0
    1abc:	c5 f9 2f cc          	vcomisd xmm1,xmm4
    1ac0:	0f 86 f3 00 00 00    	jbe    1bb9 <main+0xa39>
    1ac6:	4c 8b 8d 58 ff ff ff 	mov    r9,QWORD PTR [rbp-0xa8]
    1acd:	4c 8b 95 50 ff ff ff 	mov    r10,QWORD PTR [rbp-0xb0]
    1ad4:	48 8b 95 48 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xb8]
    1adb:	4d 85 c9             	test   r9,r9
    1ade:	c4 41 cb 2a c9       	vcvtsi2sd xmm9,xmm6,r9
    1ae3:	79 17                	jns    1afc <main+0x97c>
    1ae5:	4c 89 c8             	mov    rax,r9
    1ae8:	41 83 e1 01          	and    r9d,0x1
    1aec:	48 d1 e8             	shr    rax,1
    1aef:	4c 09 c8             	or     rax,r9
    1af2:	c4 61 cb 2a c0       	vcvtsi2sd xmm8,xmm6,rax
    1af7:	c4 41 3b 58 c8       	vaddsd xmm9,xmm8,xmm8
    1afc:	c4 41 cb 2a da       	vcvtsi2sd xmm11,xmm6,r10
    1b01:	4d 85 d2             	test   r10,r10
    1b04:	79 17                	jns    1b1d <main+0x99d>
    1b06:	4c 89 d1             	mov    rcx,r10
    1b09:	41 83 e2 01          	and    r10d,0x1
    1b0d:	48 d1 e9             	shr    rcx,1
    1b10:	4c 09 d1             	or     rcx,r10
    1b13:	c4 61 cb 2a d1       	vcvtsi2sd xmm10,xmm6,rcx
    1b18:	c4 41 2b 58 da       	vaddsd xmm11,xmm10,xmm10
    1b1d:	c4 41 33 59 e3       	vmulsd xmm12,xmm9,xmm11
    1b22:	48 85 d2             	test   rdx,rdx
    1b25:	0f 88 94 00 00 00    	js     1bbf <main+0xa3f>
    1b2b:	c4 61 cb 2a ea       	vcvtsi2sd xmm13,xmm6,rdx
    1b30:	c5 13 59 35 30 17 00 	vmulsd xmm14,xmm13,QWORD PTR [rip+0x1730]        # 3268 <_IO_stdin_used+0x268>
    1b37:	00 
    1b38:	c4 41 1b 59 fe       	vmulsd xmm15,xmm12,xmm14
    1b3d:	c5 83 5e d1          	vdivsd xmm2,xmm15,xmm1
    1b41:	c5 f9 28 c3          	vmovapd xmm0,xmm3
    1b45:	48 8d 35 6c 15 00 00 	lea    rsi,[rip+0x156c]        # 30b8 <_IO_stdin_used+0xb8>
    1b4c:	bf 02 00 00 00       	mov    edi,0x2
    1b51:	b8 03 00 00 00       	mov    eax,0x3
    1b56:	e8 d5 f5 ff ff       	call   1130 <__printf_chk@plt>
    1b5b:	48 8b bd 10 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf0]
    1b62:	e8 49 02 00 00       	call   1db0 <matrix_free>
    1b67:	48 8b bd e8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x118]
    1b6e:	e8 3d 02 00 00       	call   1db0 <matrix_free>
    1b73:	48 8b bd 18 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xe8]
    1b7a:	e8 31 02 00 00       	call   1db0 <matrix_free>
    1b7f:	e9 5a f6 ff ff       	jmp    11de <main+0x5e>
    1b84:	4e 8d 24 38          	lea    r12,[rax+r15*1]
    1b88:	48 01 cb             	add    rbx,rcx
    1b8b:	e9 98 fd ff ff       	jmp    1928 <main+0x7a8>
    1b90:	48 8b bd 10 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf0]
    1b97:	e8 14 02 00 00       	call   1db0 <matrix_free>
    1b9c:	48 8b bd e8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x118]
    1ba3:	e8 08 02 00 00       	call   1db0 <matrix_free>
    1ba8:	48 8b bd 18 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xe8]
    1baf:	e8 fc 01 00 00       	call   1db0 <matrix_free>
    1bb4:	e9 20 f6 ff ff       	jmp    11d9 <main+0x59>
    1bb9:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
    1bbd:	eb 82                	jmp    1b41 <main+0x9c1>
    1bbf:	48 89 d6             	mov    rsi,rdx
    1bc2:	83 e2 01             	and    edx,0x1
    1bc5:	48 d1 ee             	shr    rsi,1
    1bc8:	48 09 d6             	or     rsi,rdx
    1bcb:	c4 e1 cb 2a f6       	vcvtsi2sd xmm6,xmm6,rsi
    1bd0:	c5 4b 58 ee          	vaddsd xmm13,xmm6,xmm6
    1bd4:	e9 57 ff ff ff       	jmp    1b30 <main+0x9b0>
    1bd9:	48 8b 8d 38 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xc8]
    1be0:	48 8b 3d 39 34 00 00 	mov    rdi,QWORD PTR [rip+0x3439]        # 5020 <stderr@GLIBC_2.2.5>
    1be7:	48 8d 15 9a 14 00 00 	lea    rdx,[rip+0x149a]        # 3088 <_IO_stdin_used+0x88>
    1bee:	be 02 00 00 00       	mov    esi,0x2
    1bf3:	31 c0                	xor    eax,eax
    1bf5:	e8 66 f5 ff ff       	call   1160 <__fprintf_chk@plt>
    1bfa:	48 8b bd 10 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf0]
    1c01:	e8 aa 01 00 00       	call   1db0 <matrix_free>
    1c06:	48 8b bd e8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x118]
    1c0d:	e8 9e 01 00 00       	call   1db0 <matrix_free>
    1c12:	e9 c2 f5 ff ff       	jmp    11d9 <main+0x59>
    1c17:	e8 04 f5 ff ff       	call   1120 <__stack_chk_fail@plt>
    1c1c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000001c20 <set_fast_math>:
    1c20:	f3 0f 1e fa          	endbr64
    1c24:	55                   	push   rbp
    1c25:	48 89 e5             	mov    rbp,rsp
    1c28:	0f ae 5d fc          	stmxcsr DWORD PTR [rbp-0x4]
    1c2c:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
    1c2f:	0d 40 80 00 00       	or     eax,0x8040
    1c34:	89 45 f8             	mov    DWORD PTR [rbp-0x8],eax
    1c37:	0f ae 55 f8          	ldmxcsr DWORD PTR [rbp-0x8]
    1c3b:	5d                   	pop    rbp
    1c3c:	c3                   	ret
    1c3d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000001c40 <_start>:
    1c40:	f3 0f 1e fa          	endbr64
    1c44:	31 ed                	xor    ebp,ebp
    1c46:	49 89 d1             	mov    r9,rdx
    1c49:	5e                   	pop    rsi
    1c4a:	48 89 e2             	mov    rdx,rsp
    1c4d:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    1c51:	50                   	push   rax
    1c52:	54                   	push   rsp
    1c53:	45 31 c0             	xor    r8d,r8d
    1c56:	31 c9                	xor    ecx,ecx
    1c58:	48 8d 3d 21 f5 ff ff 	lea    rdi,[rip+0xfffffffffffff521]        # 1180 <main>
    1c5f:	ff 15 73 33 00 00    	call   QWORD PTR [rip+0x3373]        # 4fd8 <__libc_start_main@GLIBC_2.34>
    1c65:	f4                   	hlt
    1c66:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1c6d:	00 00 00 

0000000000001c70 <deregister_tm_clones>:
    1c70:	48 8d 3d 99 33 00 00 	lea    rdi,[rip+0x3399]        # 5010 <__TMC_END__>
    1c77:	48 8d 05 92 33 00 00 	lea    rax,[rip+0x3392]        # 5010 <__TMC_END__>
    1c7e:	48 39 f8             	cmp    rax,rdi
    1c81:	74 15                	je     1c98 <deregister_tm_clones+0x28>
    1c83:	48 8b 05 56 33 00 00 	mov    rax,QWORD PTR [rip+0x3356]        # 4fe0 <_ITM_deregisterTMCloneTable>
    1c8a:	48 85 c0             	test   rax,rax
    1c8d:	74 09                	je     1c98 <deregister_tm_clones+0x28>
    1c8f:	ff e0                	jmp    rax
    1c91:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    1c98:	c3                   	ret
    1c99:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001ca0 <register_tm_clones>:
    1ca0:	48 8d 3d 69 33 00 00 	lea    rdi,[rip+0x3369]        # 5010 <__TMC_END__>
    1ca7:	48 8d 35 62 33 00 00 	lea    rsi,[rip+0x3362]        # 5010 <__TMC_END__>
    1cae:	48 29 fe             	sub    rsi,rdi
    1cb1:	48 89 f0             	mov    rax,rsi
    1cb4:	48 c1 ee 3f          	shr    rsi,0x3f
    1cb8:	48 c1 f8 03          	sar    rax,0x3
    1cbc:	48 01 c6             	add    rsi,rax
    1cbf:	48 d1 fe             	sar    rsi,1
    1cc2:	74 14                	je     1cd8 <register_tm_clones+0x38>
    1cc4:	48 8b 05 25 33 00 00 	mov    rax,QWORD PTR [rip+0x3325]        # 4ff0 <_ITM_registerTMCloneTable>
    1ccb:	48 85 c0             	test   rax,rax
    1cce:	74 08                	je     1cd8 <register_tm_clones+0x38>
    1cd0:	ff e0                	jmp    rax
    1cd2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1cd8:	c3                   	ret
    1cd9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001ce0 <__do_global_dtors_aux>:
    1ce0:	f3 0f 1e fa          	endbr64
    1ce4:	80 3d 3d 33 00 00 00 	cmp    BYTE PTR [rip+0x333d],0x0        # 5028 <completed.0>
    1ceb:	75 2b                	jne    1d18 <__do_global_dtors_aux+0x38>
    1ced:	55                   	push   rbp
    1cee:	48 83 3d 02 33 00 00 	cmp    QWORD PTR [rip+0x3302],0x0        # 4ff8 <__cxa_finalize@GLIBC_2.2.5>
    1cf5:	00 
    1cf6:	48 89 e5             	mov    rbp,rsp
    1cf9:	74 0c                	je     1d07 <__do_global_dtors_aux+0x27>
    1cfb:	48 8b 3d 06 33 00 00 	mov    rdi,QWORD PTR [rip+0x3306]        # 5008 <__dso_handle>
    1d02:	e8 c9 f3 ff ff       	call   10d0 <__cxa_finalize@plt>
    1d07:	e8 64 ff ff ff       	call   1c70 <deregister_tm_clones>
    1d0c:	c6 05 15 33 00 00 01 	mov    BYTE PTR [rip+0x3315],0x1        # 5028 <completed.0>
    1d13:	5d                   	pop    rbp
    1d14:	c3                   	ret
    1d15:	0f 1f 00             	nop    DWORD PTR [rax]
    1d18:	c3                   	ret
    1d19:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001d20 <frame_dummy>:
    1d20:	f3 0f 1e fa          	endbr64
    1d24:	e9 77 ff ff ff       	jmp    1ca0 <register_tm_clones>
    1d29:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001d30 <matrix_alloc_aligned>:
    1d30:	f3 0f 1e fa          	endbr64
    1d34:	48 83 ec 18          	sub    rsp,0x18
    1d38:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1d3f:	00 00 
    1d41:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
    1d46:	31 c0                	xor    eax,eax
    1d48:	48 85 ff             	test   rdi,rdi
    1d4b:	74 43                	je     1d90 <matrix_alloc_aligned+0x60>
    1d4d:	48 85 f6             	test   rsi,rsi
    1d50:	74 3e                	je     1d90 <matrix_alloc_aligned+0x60>
    1d52:	48 89 f8             	mov    rax,rdi
    1d55:	48 f7 e6             	mul    rsi
    1d58:	48 89 c7             	mov    rdi,rax
    1d5b:	70 33                	jo     1d90 <matrix_alloc_aligned+0x60>
    1d5d:	48 c1 e8 3e          	shr    rax,0x3e
    1d61:	75 2d                	jne    1d90 <matrix_alloc_aligned+0x60>
    1d63:	48 8d 14 bd 00 00 00 	lea    rdx,[rdi*4+0x0]
    1d6a:	00 
    1d6b:	be 40 00 00 00       	mov    esi,0x40
    1d70:	48 89 e7             	mov    rdi,rsp
    1d73:	48 c7 04 24 00 00 00 	mov    QWORD PTR [rsp],0x0
    1d7a:	00 
    1d7b:	e8 f0 f3 ff ff       	call   1170 <posix_memalign@plt>
    1d80:	85 c0                	test   eax,eax
    1d82:	75 0c                	jne    1d90 <matrix_alloc_aligned+0x60>
    1d84:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
    1d88:	eb 08                	jmp    1d92 <matrix_alloc_aligned+0x62>
    1d8a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1d90:	31 c0                	xor    eax,eax
    1d92:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
    1d97:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1d9e:	00 00 
    1da0:	75 05                	jne    1da7 <matrix_alloc_aligned+0x77>
    1da2:	48 83 c4 18          	add    rsp,0x18
    1da6:	c3                   	ret
    1da7:	e8 74 f3 ff ff       	call   1120 <__stack_chk_fail@plt>
    1dac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000001db0 <matrix_free>:
    1db0:	f3 0f 1e fa          	endbr64
    1db4:	48 85 ff             	test   rdi,rdi
    1db7:	74 57                	je     1e10 <matrix_free+0x60>
    1db9:	48 89 f8             	mov    rax,rdi
    1dbc:	48 8b 7f 10          	mov    rdi,QWORD PTR [rdi+0x10]
    1dc0:	48 85 ff             	test   rdi,rdi
    1dc3:	74 2b                	je     1df0 <matrix_free+0x40>
    1dc5:	48 83 ec 18          	sub    rsp,0x18
    1dc9:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
    1dce:	e8 0d f3 ff ff       	call   10e0 <free@plt>
    1dd3:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
    1dd8:	c5 f1 ef c9          	vpxor  xmm1,xmm1,xmm1
    1ddc:	48 c7 42 10 00 00 00 	mov    QWORD PTR [rdx+0x10],0x0
    1de3:	00 
    1de4:	c5 fa 7f 0a          	vmovdqu XMMWORD PTR [rdx],xmm1
    1de8:	48 83 c4 18          	add    rsp,0x18
    1dec:	c3                   	ret
    1ded:	0f 1f 00             	nop    DWORD PTR [rax]
    1df0:	c5 f9 ef c0          	vpxor  xmm0,xmm0,xmm0
    1df4:	48 c7 40 10 00 00 00 	mov    QWORD PTR [rax+0x10],0x0
    1dfb:	00 
    1dfc:	c5 fa 7f 00          	vmovdqu XMMWORD PTR [rax],xmm0
    1e00:	c3                   	ret
    1e01:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    1e05:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1e0c:	00 00 00 00 
    1e10:	c3                   	ret
    1e11:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    1e15:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1e1c:	00 00 00 00 

0000000000001e20 <matrix_load_bin>:
    1e20:	f3 0f 1e fa          	endbr64
    1e24:	41 56                	push   r14
    1e26:	41 55                	push   r13
    1e28:	41 54                	push   r12
    1e2a:	49 89 fe             	mov    r14,rdi
    1e2d:	55                   	push   rbp
    1e2e:	53                   	push   rbx
    1e2f:	48 83 ec 30          	sub    rsp,0x30
    1e33:	64 4c 8b 24 25 28 00 	mov    r12,QWORD PTR fs:0x28
    1e3a:	00 00 
    1e3c:	4c 89 64 24 28       	mov    QWORD PTR [rsp+0x28],r12
    1e41:	49 89 f4             	mov    r12,rsi
    1e44:	48 8d 35 25 14 00 00 	lea    rsi,[rip+0x1425]        # 3270 <_IO_stdin_used+0x270>
    1e4b:	e8 f0 f2 ff ff       	call   1140 <fopen@plt>
    1e50:	48 85 c0             	test   rax,rax
    1e53:	0f 84 b3 01 00 00    	je     200c <matrix_load_bin+0x1ec>
    1e59:	48 8d 7c 24 10       	lea    rdi,[rsp+0x10]
    1e5e:	48 89 c1             	mov    rcx,rax
    1e61:	ba 02 00 00 00       	mov    edx,0x2
    1e66:	be 08 00 00 00       	mov    esi,0x8
    1e6b:	48 89 c5             	mov    rbp,rax
    1e6e:	e8 7d f2 ff ff       	call   10f0 <fread@plt>
    1e73:	48 83 f8 02          	cmp    rax,0x2
    1e77:	0f 85 13 01 00 00    	jne    1f90 <matrix_load_bin+0x170>
    1e7d:	c5 f9 6f 44 24 10    	vmovdqa xmm0,XMMWORD PTR [rsp+0x10]
    1e83:	48 83 7c 24 10 00    	cmp    QWORD PTR [rsp+0x10],0x0
    1e89:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
    1e8e:	c4 c3 f9 16 c0 01    	vpextrq r8,xmm0,0x1
    1e94:	c4 e1 f9 7e c3       	vmovq  rbx,xmm0
    1e99:	c4 c1 7a 7f 04 24    	vmovdqu XMMWORD PTR [r12],xmm0
    1e9f:	0f 84 ab 00 00 00    	je     1f50 <matrix_load_bin+0x130>
    1ea5:	48 85 c0             	test   rax,rax
    1ea8:	0f 84 a2 00 00 00    	je     1f50 <matrix_load_bin+0x130>
    1eae:	48 89 d8             	mov    rax,rbx
    1eb1:	49 f7 e0             	mul    r8
    1eb4:	0f 80 96 00 00 00    	jo     1f50 <matrix_load_bin+0x130>
    1eba:	48 89 c1             	mov    rcx,rax
    1ebd:	48 c1 e9 3e          	shr    rcx,0x3e
    1ec1:	0f 85 89 00 00 00    	jne    1f50 <matrix_load_bin+0x130>
    1ec7:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
    1ece:	00 
    1ecf:	48 8d 7c 24 08       	lea    rdi,[rsp+0x8]
    1ed4:	be 40 00 00 00       	mov    esi,0x40
    1ed9:	48 c7 44 24 08 00 00 	mov    QWORD PTR [rsp+0x8],0x0
    1ee0:	00 00 
    1ee2:	e8 89 f2 ff ff       	call   1170 <posix_memalign@plt>
    1ee7:	41 89 c5             	mov    r13d,eax
    1eea:	49 8b 1c 24          	mov    rbx,QWORD PTR [r12]
    1eee:	4d 8b 44 24 08       	mov    r8,QWORD PTR [r12+0x8]
    1ef3:	85 c0                	test   eax,eax
    1ef5:	75 59                	jne    1f50 <matrix_load_bin+0x130>
    1ef7:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    1efc:	49 89 7c 24 10       	mov    QWORD PTR [r12+0x10],rdi
    1f01:	48 85 ff             	test   rdi,rdi
    1f04:	74 53                	je     1f59 <matrix_load_bin+0x139>
    1f06:	49 0f af d8          	imul   rbx,r8
    1f0a:	48 89 e9             	mov    rcx,rbp
    1f0d:	be 04 00 00 00       	mov    esi,0x4
    1f12:	48 89 da             	mov    rdx,rbx
    1f15:	e8 d6 f1 ff ff       	call   10f0 <fread@plt>
    1f1a:	48 39 c3             	cmp    rbx,rax
    1f1d:	0f 85 9d 00 00 00    	jne    1fc0 <matrix_load_bin+0x1a0>
    1f23:	48 89 ef             	mov    rdi,rbp
    1f26:	e8 e5 f1 ff ff       	call   1110 <fclose@plt>
    1f2b:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
    1f30:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    1f37:	00 00 
    1f39:	0f 85 ef 00 00 00    	jne    202e <matrix_load_bin+0x20e>
    1f3f:	48 83 c4 30          	add    rsp,0x30
    1f43:	44 89 e8             	mov    eax,r13d
    1f46:	5b                   	pop    rbx
    1f47:	5d                   	pop    rbp
    1f48:	41 5c                	pop    r12
    1f4a:	41 5d                	pop    r13
    1f4c:	41 5e                	pop    r14
    1f4e:	c3                   	ret
    1f4f:	90                   	nop
    1f50:	49 c7 44 24 10 00 00 	mov    QWORD PTR [r12+0x10],0x0
    1f57:	00 00 
    1f59:	48 8b 3d c0 30 00 00 	mov    rdi,QWORD PTR [rip+0x30c0]        # 5020 <stderr@GLIBC_2.2.5>
    1f60:	48 89 d9             	mov    rcx,rbx
    1f63:	48 8d 15 e6 11 00 00 	lea    rdx,[rip+0x11e6]        # 3150 <_IO_stdin_used+0x150>
    1f6a:	be 02 00 00 00       	mov    esi,0x2
    1f6f:	31 c0                	xor    eax,eax
    1f71:	e8 ea f1 ff ff       	call   1160 <__fprintf_chk@plt>
    1f76:	48 89 ef             	mov    rdi,rbp
    1f79:	e8 92 f1 ff ff       	call   1110 <fclose@plt>
    1f7e:	66 90                	xchg   ax,ax
    1f80:	41 bd ff ff ff ff    	mov    r13d,0xffffffff
    1f86:	eb a3                	jmp    1f2b <matrix_load_bin+0x10b>
    1f88:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    1f8f:	00 
    1f90:	48 8b 3d 89 30 00 00 	mov    rdi,QWORD PTR [rip+0x3089]        # 5020 <stderr@GLIBC_2.2.5>
    1f97:	4c 89 f1             	mov    rcx,r14
    1f9a:	48 8d 15 7f 11 00 00 	lea    rdx,[rip+0x117f]        # 3120 <_IO_stdin_used+0x120>
    1fa1:	be 02 00 00 00       	mov    esi,0x2
    1fa6:	31 c0                	xor    eax,eax
    1fa8:	e8 b3 f1 ff ff       	call   1160 <__fprintf_chk@plt>
    1fad:	48 89 ef             	mov    rdi,rbp
    1fb0:	e8 5b f1 ff ff       	call   1110 <fclose@plt>
    1fb5:	eb c9                	jmp    1f80 <matrix_load_bin+0x160>
    1fb7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
    1fbe:	00 00 
    1fc0:	48 8b 3d 59 30 00 00 	mov    rdi,QWORD PTR [rip+0x3059]        # 5020 <stderr@GLIBC_2.2.5>
    1fc7:	4c 89 f1             	mov    rcx,r14
    1fca:	48 8d 15 b7 11 00 00 	lea    rdx,[rip+0x11b7]        # 3188 <_IO_stdin_used+0x188>
    1fd1:	be 02 00 00 00       	mov    esi,0x2
    1fd6:	31 c0                	xor    eax,eax
    1fd8:	e8 83 f1 ff ff       	call   1160 <__fprintf_chk@plt>
    1fdd:	49 8b 7c 24 10       	mov    rdi,QWORD PTR [r12+0x10]
    1fe2:	48 85 ff             	test   rdi,rdi
    1fe5:	74 05                	je     1fec <matrix_load_bin+0x1cc>
    1fe7:	e8 f4 f0 ff ff       	call   10e0 <free@plt>
    1fec:	c5 f1 ef c9          	vpxor  xmm1,xmm1,xmm1
    1ff0:	49 c7 44 24 10 00 00 	mov    QWORD PTR [r12+0x10],0x0
    1ff7:	00 00 
    1ff9:	48 89 ef             	mov    rdi,rbp
    1ffc:	c4 c1 7a 7f 0c 24    	vmovdqu XMMWORD PTR [r12],xmm1
    2002:	e8 09 f1 ff ff       	call   1110 <fclose@plt>
    2007:	e9 74 ff ff ff       	jmp    1f80 <matrix_load_bin+0x160>
    200c:	48 8b 3d 0d 30 00 00 	mov    rdi,QWORD PTR [rip+0x300d]        # 5020 <stderr@GLIBC_2.2.5>
    2013:	4c 89 f1             	mov    rcx,r14
    2016:	48 8d 15 d3 10 00 00 	lea    rdx,[rip+0x10d3]        # 30f0 <_IO_stdin_used+0xf0>
    201d:	be 02 00 00 00       	mov    esi,0x2
    2022:	31 c0                	xor    eax,eax
    2024:	e8 37 f1 ff ff       	call   1160 <__fprintf_chk@plt>
    2029:	e9 52 ff ff ff       	jmp    1f80 <matrix_load_bin+0x160>
    202e:	e8 ed f0 ff ff       	call   1120 <__stack_chk_fail@plt>
    2033:	66 90                	xchg   ax,ax
    2035:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    203c:	00 00 00 00 

0000000000002040 <matrix_store_bin>:
    2040:	f3 0f 1e fa          	endbr64
    2044:	41 55                	push   r13
    2046:	41 54                	push   r12
    2048:	55                   	push   rbp
    2049:	49 89 fd             	mov    r13,rdi
    204c:	53                   	push   rbx
    204d:	48 83 ec 28          	sub    rsp,0x28
    2051:	64 48 8b 2c 25 28 00 	mov    rbp,QWORD PTR fs:0x28
    2058:	00 00 
    205a:	48 89 6c 24 18       	mov    QWORD PTR [rsp+0x18],rbp
    205f:	48 89 f5             	mov    rbp,rsi
    2062:	48 8d 35 0a 12 00 00 	lea    rsi,[rip+0x120a]        # 3273 <_IO_stdin_used+0x273>
    2069:	e8 d2 f0 ff ff       	call   1140 <fopen@plt>
    206e:	48 85 c0             	test   rax,rax
    2071:	0f 84 b5 00 00 00    	je     212c <matrix_store_bin+0xec>
    2077:	c5 fa 6f 45 00       	vmovdqu xmm0,XMMWORD PTR [rbp+0x0]
    207c:	48 89 e7             	mov    rdi,rsp
    207f:	48 89 c1             	mov    rcx,rax
    2082:	ba 02 00 00 00       	mov    edx,0x2
    2087:	be 08 00 00 00       	mov    esi,0x8
    208c:	48 89 c3             	mov    rbx,rax
    208f:	c5 f9 7f 04 24       	vmovdqa XMMWORD PTR [rsp],xmm0
    2094:	e8 b7 f0 ff ff       	call   1150 <fwrite@plt>
    2099:	48 83 f8 02          	cmp    rax,0x2
    209d:	75 51                	jne    20f0 <matrix_store_bin+0xb0>
    209f:	4c 8b 65 00          	mov    r12,QWORD PTR [rbp+0x0]
    20a3:	4c 0f af 65 08       	imul   r12,QWORD PTR [rbp+0x8]
    20a8:	48 89 d9             	mov    rcx,rbx
    20ab:	be 04 00 00 00       	mov    esi,0x4
    20b0:	48 8b 7d 10          	mov    rdi,QWORD PTR [rbp+0x10]
    20b4:	4c 89 e2             	mov    rdx,r12
    20b7:	e8 94 f0 ff ff       	call   1150 <fwrite@plt>
    20bc:	4c 39 e0             	cmp    rax,r12
    20bf:	75 5f                	jne    2120 <matrix_store_bin+0xe0>
    20c1:	48 89 df             	mov    rdi,rbx
    20c4:	e8 47 f0 ff ff       	call   1110 <fclose@plt>
    20c9:	31 c0                	xor    eax,eax
    20cb:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
    20d0:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    20d7:	00 00 
    20d9:	75 70                	jne    214b <matrix_store_bin+0x10b>
    20db:	48 83 c4 28          	add    rsp,0x28
    20df:	5b                   	pop    rbx
    20e0:	5d                   	pop    rbp
    20e1:	41 5c                	pop    r12
    20e3:	41 5d                	pop    r13
    20e5:	c3                   	ret
    20e6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    20ed:	00 00 00 
    20f0:	4c 89 e9             	mov    rcx,r13
    20f3:	48 8d 15 f6 10 00 00 	lea    rdx,[rip+0x10f6]        # 31f0 <_IO_stdin_used+0x1f0>
    20fa:	48 8b 3d 1f 2f 00 00 	mov    rdi,QWORD PTR [rip+0x2f1f]        # 5020 <stderr@GLIBC_2.2.5>
    2101:	be 02 00 00 00       	mov    esi,0x2
    2106:	31 c0                	xor    eax,eax
    2108:	e8 53 f0 ff ff       	call   1160 <__fprintf_chk@plt>
    210d:	48 89 df             	mov    rdi,rbx
    2110:	e8 fb ef ff ff       	call   1110 <fclose@plt>
    2115:	b8 ff ff ff ff       	mov    eax,0xffffffff
    211a:	eb af                	jmp    20cb <matrix_store_bin+0x8b>
    211c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    2120:	4c 89 e9             	mov    rcx,r13
    2123:	48 8d 15 fe 10 00 00 	lea    rdx,[rip+0x10fe]        # 3228 <_IO_stdin_used+0x228>
    212a:	eb ce                	jmp    20fa <matrix_store_bin+0xba>
    212c:	48 8b 3d ed 2e 00 00 	mov    rdi,QWORD PTR [rip+0x2eed]        # 5020 <stderr@GLIBC_2.2.5>
    2133:	4c 89 e9             	mov    rcx,r13
    2136:	48 8d 15 7b 10 00 00 	lea    rdx,[rip+0x107b]        # 31b8 <_IO_stdin_used+0x1b8>
    213d:	be 02 00 00 00       	mov    esi,0x2
    2142:	31 c0                	xor    eax,eax
    2144:	e8 17 f0 ff ff       	call   1160 <__fprintf_chk@plt>
    2149:	eb ca                	jmp    2115 <matrix_store_bin+0xd5>
    214b:	e8 d0 ef ff ff       	call   1120 <__stack_chk_fail@plt>

Disassembly of section .fini:

0000000000002150 <_fini>:
    2150:	f3 0f 1e fa          	endbr64
    2154:	48 83 ec 08          	sub    rsp,0x8
    2158:	48 83 c4 08          	add    rsp,0x8
    215c:	c3                   	ret
