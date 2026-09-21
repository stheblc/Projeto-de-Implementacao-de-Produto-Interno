
matmul_base:     file format elf64-x86-64


Disassembly of section .init:

0000000000001000 <_init>:
    1000:	f3 0f 1e fa          	endbr64
    1004:	48 83 ec 08          	sub    rsp,0x8
    1008:	48 8b 05 d9 2f 00 00 	mov    rax,QWORD PTR [rip+0x2fd9]        # 3fe8 <__gmon_start__>
    100f:	48 85 c0             	test   rax,rax
    1012:	74 02                	je     1016 <_init+0x16>
    1014:	ff d0                	call   rax
    1016:	48 83 c4 08          	add    rsp,0x8
    101a:	c3                   	ret

Disassembly of section .plt:

0000000000001020 <.plt>:
    1020:	ff 35 52 2f 00 00    	push   QWORD PTR [rip+0x2f52]        # 3f78 <_GLOBAL_OFFSET_TABLE_+0x8>
    1026:	ff 25 54 2f 00 00    	jmp    QWORD PTR [rip+0x2f54]        # 3f80 <_GLOBAL_OFFSET_TABLE_+0x10>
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
    10d4:	ff 25 1e 2f 00 00    	jmp    QWORD PTR [rip+0x2f1e]        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    10da:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .plt.sec:

00000000000010e0 <free@plt>:
    10e0:	f3 0f 1e fa          	endbr64
    10e4:	ff 25 9e 2e 00 00    	jmp    QWORD PTR [rip+0x2e9e]        # 3f88 <free@GLIBC_2.2.5>
    10ea:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000010f0 <fread@plt>:
    10f0:	f3 0f 1e fa          	endbr64
    10f4:	ff 25 96 2e 00 00    	jmp    QWORD PTR [rip+0x2e96]        # 3f90 <fread@GLIBC_2.2.5>
    10fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001100 <clock_gettime@plt>:
    1100:	f3 0f 1e fa          	endbr64
    1104:	ff 25 8e 2e 00 00    	jmp    QWORD PTR [rip+0x2e8e]        # 3f98 <clock_gettime@GLIBC_2.17>
    110a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001110 <fclose@plt>:
    1110:	f3 0f 1e fa          	endbr64
    1114:	ff 25 86 2e 00 00    	jmp    QWORD PTR [rip+0x2e86]        # 3fa0 <fclose@GLIBC_2.2.5>
    111a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001120 <__stack_chk_fail@plt>:
    1120:	f3 0f 1e fa          	endbr64
    1124:	ff 25 7e 2e 00 00    	jmp    QWORD PTR [rip+0x2e7e]        # 3fa8 <__stack_chk_fail@GLIBC_2.4>
    112a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001130 <printf@plt>:
    1130:	f3 0f 1e fa          	endbr64
    1134:	ff 25 76 2e 00 00    	jmp    QWORD PTR [rip+0x2e76]        # 3fb0 <printf@GLIBC_2.2.5>
    113a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001140 <fprintf@plt>:
    1140:	f3 0f 1e fa          	endbr64
    1144:	ff 25 6e 2e 00 00    	jmp    QWORD PTR [rip+0x2e6e]        # 3fb8 <fprintf@GLIBC_2.2.5>
    114a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001150 <fopen@plt>:
    1150:	f3 0f 1e fa          	endbr64
    1154:	ff 25 66 2e 00 00    	jmp    QWORD PTR [rip+0x2e66]        # 3fc0 <fopen@GLIBC_2.2.5>
    115a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001160 <fwrite@plt>:
    1160:	f3 0f 1e fa          	endbr64
    1164:	ff 25 5e 2e 00 00    	jmp    QWORD PTR [rip+0x2e5e]        # 3fc8 <fwrite@GLIBC_2.2.5>
    116a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001170 <posix_memalign@plt>:
    1170:	f3 0f 1e fa          	endbr64
    1174:	ff 25 56 2e 00 00    	jmp    QWORD PTR [rip+0x2e56]        # 3fd0 <posix_memalign@GLIBC_2.2.5>
    117a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .text:

0000000000001180 <_start>:
    1180:	f3 0f 1e fa          	endbr64
    1184:	31 ed                	xor    ebp,ebp
    1186:	49 89 d1             	mov    r9,rdx
    1189:	5e                   	pop    rsi
    118a:	48 89 e2             	mov    rdx,rsp
    118d:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    1191:	50                   	push   rax
    1192:	54                   	push   rsp
    1193:	45 31 c0             	xor    r8d,r8d
    1196:	31 c9                	xor    ecx,ecx
    1198:	48 8d 3d 32 01 00 00 	lea    rdi,[rip+0x132]        # 12d1 <main>
    119f:	ff 15 33 2e 00 00    	call   QWORD PTR [rip+0x2e33]        # 3fd8 <__libc_start_main@GLIBC_2.34>
    11a5:	f4                   	hlt
    11a6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    11ad:	00 00 00 

00000000000011b0 <deregister_tm_clones>:
    11b0:	48 8d 3d 59 2e 00 00 	lea    rdi,[rip+0x2e59]        # 4010 <__TMC_END__>
    11b7:	48 8d 05 52 2e 00 00 	lea    rax,[rip+0x2e52]        # 4010 <__TMC_END__>
    11be:	48 39 f8             	cmp    rax,rdi
    11c1:	74 15                	je     11d8 <deregister_tm_clones+0x28>
    11c3:	48 8b 05 16 2e 00 00 	mov    rax,QWORD PTR [rip+0x2e16]        # 3fe0 <_ITM_deregisterTMCloneTable>
    11ca:	48 85 c0             	test   rax,rax
    11cd:	74 09                	je     11d8 <deregister_tm_clones+0x28>
    11cf:	ff e0                	jmp    rax
    11d1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    11d8:	c3                   	ret
    11d9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

00000000000011e0 <register_tm_clones>:
    11e0:	48 8d 3d 29 2e 00 00 	lea    rdi,[rip+0x2e29]        # 4010 <__TMC_END__>
    11e7:	48 8d 35 22 2e 00 00 	lea    rsi,[rip+0x2e22]        # 4010 <__TMC_END__>
    11ee:	48 29 fe             	sub    rsi,rdi
    11f1:	48 89 f0             	mov    rax,rsi
    11f4:	48 c1 ee 3f          	shr    rsi,0x3f
    11f8:	48 c1 f8 03          	sar    rax,0x3
    11fc:	48 01 c6             	add    rsi,rax
    11ff:	48 d1 fe             	sar    rsi,1
    1202:	74 14                	je     1218 <register_tm_clones+0x38>
    1204:	48 8b 05 e5 2d 00 00 	mov    rax,QWORD PTR [rip+0x2de5]        # 3ff0 <_ITM_registerTMCloneTable>
    120b:	48 85 c0             	test   rax,rax
    120e:	74 08                	je     1218 <register_tm_clones+0x38>
    1210:	ff e0                	jmp    rax
    1212:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1218:	c3                   	ret
    1219:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001220 <__do_global_dtors_aux>:
    1220:	f3 0f 1e fa          	endbr64
    1224:	80 3d fd 2d 00 00 00 	cmp    BYTE PTR [rip+0x2dfd],0x0        # 4028 <completed.0>
    122b:	75 2b                	jne    1258 <__do_global_dtors_aux+0x38>
    122d:	55                   	push   rbp
    122e:	48 83 3d c2 2d 00 00 	cmp    QWORD PTR [rip+0x2dc2],0x0        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    1235:	00 
    1236:	48 89 e5             	mov    rbp,rsp
    1239:	74 0c                	je     1247 <__do_global_dtors_aux+0x27>
    123b:	48 8b 3d c6 2d 00 00 	mov    rdi,QWORD PTR [rip+0x2dc6]        # 4008 <__dso_handle>
    1242:	e8 89 fe ff ff       	call   10d0 <__cxa_finalize@plt>
    1247:	e8 64 ff ff ff       	call   11b0 <deregister_tm_clones>
    124c:	c6 05 d5 2d 00 00 01 	mov    BYTE PTR [rip+0x2dd5],0x1        # 4028 <completed.0>
    1253:	5d                   	pop    rbp
    1254:	c3                   	ret
    1255:	0f 1f 00             	nop    DWORD PTR [rax]
    1258:	c3                   	ret
    1259:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001260 <frame_dummy>:
    1260:	f3 0f 1e fa          	endbr64
    1264:	e9 77 ff ff ff       	jmp    11e0 <register_tm_clones>

0000000000001269 <obter_tempo_segundos>:
    1269:	55                   	push   rbp
    126a:	48 89 e5             	mov    rbp,rsp
    126d:	48 83 ec 20          	sub    rsp,0x20
    1271:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1278:	00 00 
    127a:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    127e:	31 c0                	xor    eax,eax
    1280:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    1284:	48 89 c6             	mov    rsi,rax
    1287:	bf 01 00 00 00       	mov    edi,0x1
    128c:	e8 6f fe ff ff       	call   1100 <clock_gettime@plt>
    1291:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
    1295:	66 0f ef c9          	pxor   xmm1,xmm1
    1299:	f2 48 0f 2a c8       	cvtsi2sd xmm1,rax
    129e:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    12a2:	66 0f ef d2          	pxor   xmm2,xmm2
    12a6:	f2 48 0f 2a d0       	cvtsi2sd xmm2,rax
    12ab:	f2 0f 10 05 3d 0e 00 	movsd  xmm0,QWORD PTR [rip+0xe3d]        # 20f0 <_IO_stdin_used+0xf0>
    12b2:	00 
    12b3:	f2 0f 59 c2          	mulsd  xmm0,xmm2
    12b7:	f2 0f 58 c1          	addsd  xmm0,xmm1
    12bb:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    12bf:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    12c6:	00 00 
    12c8:	74 05                	je     12cf <obter_tempo_segundos+0x66>
    12ca:	e8 51 fe ff ff       	call   1120 <__stack_chk_fail@plt>
    12cf:	c9                   	leave
    12d0:	c3                   	ret

00000000000012d1 <main>:
    12d1:	f3 0f 1e fa          	endbr64
    12d5:	55                   	push   rbp
    12d6:	48 89 e5             	mov    rbp,rsp
    12d9:	48 81 ec 20 01 00 00 	sub    rsp,0x120
    12e0:	89 bd ec fe ff ff    	mov    DWORD PTR [rbp-0x114],edi
    12e6:	48 89 b5 e0 fe ff ff 	mov    QWORD PTR [rbp-0x120],rsi
    12ed:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    12f4:	00 00 
    12f6:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    12fa:	31 c0                	xor    eax,eax
    12fc:	83 bd ec fe ff ff 04 	cmp    DWORD PTR [rbp-0x114],0x4
    1303:	74 32                	je     1337 <main+0x66>
    1305:	48 8b 85 e0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x120]
    130c:	48 8b 10             	mov    rdx,QWORD PTR [rax]
    130f:	48 8b 05 0a 2d 00 00 	mov    rax,QWORD PTR [rip+0x2d0a]        # 4020 <stderr@GLIBC_2.2.5>
    1316:	48 8d 0d eb 0c 00 00 	lea    rcx,[rip+0xceb]        # 2008 <_IO_stdin_used+0x8>
    131d:	48 89 ce             	mov    rsi,rcx
    1320:	48 89 c7             	mov    rdi,rax
    1323:	b8 00 00 00 00       	mov    eax,0x0
    1328:	e8 13 fe ff ff       	call   1140 <fprintf@plt>
    132d:	b8 01 00 00 00       	mov    eax,0x1
    1332:	e9 66 05 00 00       	jmp    189d <main+0x5cc>
    1337:	e8 2d ff ff ff       	call   1269 <obter_tempo_segundos>
    133c:	66 48 0f 7e c0       	movq   rax,xmm0
    1341:	48 89 85 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],rax
    1348:	48 8b 85 e0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x120]
    134f:	48 83 c0 08          	add    rax,0x8
    1353:	48 8b 00             	mov    rax,QWORD PTR [rax]
    1356:	48 8d 55 a0          	lea    rdx,[rbp-0x60]
    135a:	48 89 d6             	mov    rsi,rdx
    135d:	48 89 c7             	mov    rdi,rax
    1360:	e8 77 06 00 00       	call   19dc <matrix_load_bin>
    1365:	85 c0                	test   eax,eax
    1367:	74 0a                	je     1373 <main+0xa2>
    1369:	b8 01 00 00 00       	mov    eax,0x1
    136e:	e9 2a 05 00 00       	jmp    189d <main+0x5cc>
    1373:	48 8b 85 e0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x120]
    137a:	48 83 c0 10          	add    rax,0x10
    137e:	48 8b 00             	mov    rax,QWORD PTR [rax]
    1381:	48 8d 55 c0          	lea    rdx,[rbp-0x40]
    1385:	48 89 d6             	mov    rsi,rdx
    1388:	48 89 c7             	mov    rdi,rax
    138b:	e8 4c 06 00 00       	call   19dc <matrix_load_bin>
    1390:	85 c0                	test   eax,eax
    1392:	74 16                	je     13aa <main+0xd9>
    1394:	48 8d 45 a0          	lea    rax,[rbp-0x60]
    1398:	48 89 c7             	mov    rdi,rax
    139b:	e8 e0 05 00 00       	call   1980 <matrix_free>
    13a0:	b8 01 00 00 00       	mov    eax,0x1
    13a5:	e9 f3 04 00 00       	jmp    189d <main+0x5cc>
    13aa:	e8 ba fe ff ff       	call   1269 <obter_tempo_segundos>
    13af:	66 48 0f 7e c0       	movq   rax,xmm0
    13b4:	48 89 85 28 ff ff ff 	mov    QWORD PTR [rbp-0xd8],rax
    13bb:	48 8b 45 a0          	mov    rax,QWORD PTR [rbp-0x60]
    13bf:	48 89 85 30 ff ff ff 	mov    QWORD PTR [rbp-0xd0],rax
    13c6:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    13ca:	48 89 85 38 ff ff ff 	mov    QWORD PTR [rbp-0xc8],rax
    13d1:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    13d5:	48 89 85 40 ff ff ff 	mov    QWORD PTR [rbp-0xc0],rax
    13dc:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    13e0:	48 39 85 38 ff ff ff 	cmp    QWORD PTR [rbp-0xc8],rax
    13e7:	74 5c                	je     1445 <main+0x174>
    13e9:	48 8b 7d c0          	mov    rdi,QWORD PTR [rbp-0x40]
    13ed:	48 8b 05 2c 2c 00 00 	mov    rax,QWORD PTR [rip+0x2c2c]        # 4020 <stderr@GLIBC_2.2.5>
    13f4:	4c 8b 85 40 ff ff ff 	mov    r8,QWORD PTR [rbp-0xc0]
    13fb:	48 8b 8d 38 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xc8]
    1402:	48 8b 95 30 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xd0]
    1409:	48 8d 35 30 0c 00 00 	lea    rsi,[rip+0xc30]        # 2040 <_IO_stdin_used+0x40>
    1410:	4d 89 c1             	mov    r9,r8
    1413:	49 89 f8             	mov    r8,rdi
    1416:	48 89 c7             	mov    rdi,rax
    1419:	b8 00 00 00 00       	mov    eax,0x0
    141e:	e8 1d fd ff ff       	call   1140 <fprintf@plt>
    1423:	48 8d 45 a0          	lea    rax,[rbp-0x60]
    1427:	48 89 c7             	mov    rdi,rax
    142a:	e8 51 05 00 00       	call   1980 <matrix_free>
    142f:	48 8d 45 c0          	lea    rax,[rbp-0x40]
    1433:	48 89 c7             	mov    rdi,rax
    1436:	e8 45 05 00 00       	call   1980 <matrix_free>
    143b:	b8 01 00 00 00       	mov    eax,0x1
    1440:	e9 58 04 00 00       	jmp    189d <main+0x5cc>
    1445:	48 8b 85 30 ff ff ff 	mov    rax,QWORD PTR [rbp-0xd0]
    144c:	48 89 45 e0          	mov    QWORD PTR [rbp-0x20],rax
    1450:	48 8b 85 40 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc0]
    1457:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
    145b:	48 8b 95 40 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc0]
    1462:	48 8b 85 30 ff ff ff 	mov    rax,QWORD PTR [rbp-0xd0]
    1469:	48 89 d6             	mov    rsi,rdx
    146c:	48 89 c7             	mov    rdi,rax
    146f:	e8 3f 04 00 00       	call   18b3 <matrix_alloc_aligned>
    1474:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
    1478:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    147c:	48 85 c0             	test   rax,rax
    147f:	75 4b                	jne    14cc <main+0x1fb>
    1481:	48 8b 05 98 2b 00 00 	mov    rax,QWORD PTR [rip+0x2b98]        # 4020 <stderr@GLIBC_2.2.5>
    1488:	48 8b 8d 40 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xc0]
    148f:	48 8b 95 30 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xd0]
    1496:	48 8d 35 eb 0b 00 00 	lea    rsi,[rip+0xbeb]        # 2088 <_IO_stdin_used+0x88>
    149d:	48 89 c7             	mov    rdi,rax
    14a0:	b8 00 00 00 00       	mov    eax,0x0
    14a5:	e8 96 fc ff ff       	call   1140 <fprintf@plt>
    14aa:	48 8d 45 a0          	lea    rax,[rbp-0x60]
    14ae:	48 89 c7             	mov    rdi,rax
    14b1:	e8 ca 04 00 00       	call   1980 <matrix_free>
    14b6:	48 8d 45 c0          	lea    rax,[rbp-0x40]
    14ba:	48 89 c7             	mov    rdi,rax
    14bd:	e8 be 04 00 00       	call   1980 <matrix_free>
    14c2:	b8 01 00 00 00       	mov    eax,0x1
    14c7:	e9 d1 03 00 00       	jmp    189d <main+0x5cc>
    14cc:	48 c7 85 f8 fe ff ff 	mov    QWORD PTR [rbp-0x108],0x0
    14d3:	00 00 00 00 
    14d7:	eb 22                	jmp    14fb <main+0x22a>
    14d9:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    14dd:	48 8b 95 f8 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x108]
    14e4:	48 c1 e2 02          	shl    rdx,0x2
    14e8:	48 01 d0             	add    rax,rdx
    14eb:	66 0f ef c0          	pxor   xmm0,xmm0
    14ef:	f3 0f 11 00          	movss  DWORD PTR [rax],xmm0
    14f3:	48 83 85 f8 fe ff ff 	add    QWORD PTR [rbp-0x108],0x1
    14fa:	01 
    14fb:	48 8b 85 30 ff ff ff 	mov    rax,QWORD PTR [rbp-0xd0]
    1502:	48 0f af 85 40 ff ff 	imul   rax,QWORD PTR [rbp-0xc0]
    1509:	ff 
    150a:	48 39 85 f8 fe ff ff 	cmp    QWORD PTR [rbp-0x108],rax
    1511:	72 c6                	jb     14d9 <main+0x208>
    1513:	48 8b 45 b0          	mov    rax,QWORD PTR [rbp-0x50]
    1517:	48 89 85 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],rax
    151e:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1522:	48 89 85 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],rax
    1529:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    152d:	48 89 85 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],rax
    1534:	e8 30 fd ff ff       	call   1269 <obter_tempo_segundos>
    1539:	66 48 0f 7e c0       	movq   rax,xmm0
    153e:	48 89 85 60 ff ff ff 	mov    QWORD PTR [rbp-0xa0],rax
    1545:	48 c7 85 00 ff ff ff 	mov    QWORD PTR [rbp-0x100],0x0
    154c:	00 00 00 00 
    1550:	e9 37 01 00 00       	jmp    168c <main+0x3bb>
    1555:	48 c7 85 08 ff ff ff 	mov    QWORD PTR [rbp-0xf8],0x0
    155c:	00 00 00 00 
    1560:	e9 0b 01 00 00       	jmp    1670 <main+0x39f>
    1565:	48 8b 85 00 ff ff ff 	mov    rax,QWORD PTR [rbp-0x100]
    156c:	48 0f af 85 38 ff ff 	imul   rax,QWORD PTR [rbp-0xc8]
    1573:	ff 
    1574:	48 89 c2             	mov    rdx,rax
    1577:	48 8b 85 08 ff ff ff 	mov    rax,QWORD PTR [rbp-0xf8]
    157e:	48 01 d0             	add    rax,rdx
    1581:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
    1588:	00 
    1589:	48 8b 85 48 ff ff ff 	mov    rax,QWORD PTR [rbp-0xb8]
    1590:	48 01 d0             	add    rax,rdx
    1593:	f3 0f 10 00          	movss  xmm0,DWORD PTR [rax]
    1597:	f3 0f 11 85 f4 fe ff 	movss  DWORD PTR [rbp-0x10c],xmm0
    159e:	ff 
    159f:	48 8b 85 08 ff ff ff 	mov    rax,QWORD PTR [rbp-0xf8]
    15a6:	48 0f af 85 40 ff ff 	imul   rax,QWORD PTR [rbp-0xc0]
    15ad:	ff 
    15ae:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
    15b5:	00 
    15b6:	48 8b 85 50 ff ff ff 	mov    rax,QWORD PTR [rbp-0xb0]
    15bd:	48 01 d0             	add    rax,rdx
    15c0:	48 89 45 90          	mov    QWORD PTR [rbp-0x70],rax
    15c4:	48 8b 85 00 ff ff ff 	mov    rax,QWORD PTR [rbp-0x100]
    15cb:	48 0f af 85 40 ff ff 	imul   rax,QWORD PTR [rbp-0xc0]
    15d2:	ff 
    15d3:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
    15da:	00 
    15db:	48 8b 85 58 ff ff ff 	mov    rax,QWORD PTR [rbp-0xa8]
    15e2:	48 01 d0             	add    rax,rdx
    15e5:	48 89 45 98          	mov    QWORD PTR [rbp-0x68],rax
    15e9:	48 c7 85 10 ff ff ff 	mov    QWORD PTR [rbp-0xf0],0x0
    15f0:	00 00 00 00 
    15f4:	eb 62                	jmp    1658 <main+0x387>
    15f6:	48 8b 85 10 ff ff ff 	mov    rax,QWORD PTR [rbp-0xf0]
    15fd:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
    1604:	00 
    1605:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    1609:	48 01 d0             	add    rax,rdx
    160c:	f3 0f 10 08          	movss  xmm1,DWORD PTR [rax]
    1610:	48 8b 85 10 ff ff ff 	mov    rax,QWORD PTR [rbp-0xf0]
    1617:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
    161e:	00 
    161f:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    1623:	48 01 d0             	add    rax,rdx
    1626:	f3 0f 10 00          	movss  xmm0,DWORD PTR [rax]
    162a:	f3 0f 59 85 f4 fe ff 	mulss  xmm0,DWORD PTR [rbp-0x10c]
    1631:	ff 
    1632:	48 8b 85 10 ff ff ff 	mov    rax,QWORD PTR [rbp-0xf0]
    1639:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
    1640:	00 
    1641:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    1645:	48 01 d0             	add    rax,rdx
    1648:	f3 0f 58 c1          	addss  xmm0,xmm1
    164c:	f3 0f 11 00          	movss  DWORD PTR [rax],xmm0
    1650:	48 83 85 10 ff ff ff 	add    QWORD PTR [rbp-0xf0],0x1
    1657:	01 
    1658:	48 8b 85 10 ff ff ff 	mov    rax,QWORD PTR [rbp-0xf0]
    165f:	48 3b 85 40 ff ff ff 	cmp    rax,QWORD PTR [rbp-0xc0]
    1666:	72 8e                	jb     15f6 <main+0x325>
    1668:	48 83 85 08 ff ff ff 	add    QWORD PTR [rbp-0xf8],0x1
    166f:	01 
    1670:	48 8b 85 08 ff ff ff 	mov    rax,QWORD PTR [rbp-0xf8]
    1677:	48 3b 85 38 ff ff ff 	cmp    rax,QWORD PTR [rbp-0xc8]
    167e:	0f 82 e1 fe ff ff    	jb     1565 <main+0x294>
    1684:	48 83 85 00 ff ff ff 	add    QWORD PTR [rbp-0x100],0x1
    168b:	01 
    168c:	48 8b 85 00 ff ff ff 	mov    rax,QWORD PTR [rbp-0x100]
    1693:	48 3b 85 30 ff ff ff 	cmp    rax,QWORD PTR [rbp-0xd0]
    169a:	0f 82 b5 fe ff ff    	jb     1555 <main+0x284>
    16a0:	e8 c4 fb ff ff       	call   1269 <obter_tempo_segundos>
    16a5:	66 48 0f 7e c0       	movq   rax,xmm0
    16aa:	48 89 85 68 ff ff ff 	mov    QWORD PTR [rbp-0x98],rax
    16b1:	e8 b3 fb ff ff       	call   1269 <obter_tempo_segundos>
    16b6:	66 48 0f 7e c0       	movq   rax,xmm0
    16bb:	48 89 85 70 ff ff ff 	mov    QWORD PTR [rbp-0x90],rax
    16c2:	48 8b 85 e0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x120]
    16c9:	48 83 c0 18          	add    rax,0x18
    16cd:	48 8b 00             	mov    rax,QWORD PTR [rax]
    16d0:	48 8d 55 e0          	lea    rdx,[rbp-0x20]
    16d4:	48 89 d6             	mov    rsi,rdx
    16d7:	48 89 c7             	mov    rdi,rax
    16da:	e8 f0 04 00 00       	call   1bcf <matrix_store_bin>
    16df:	85 c0                	test   eax,eax
    16e1:	74 2e                	je     1711 <main+0x440>
    16e3:	48 8d 45 a0          	lea    rax,[rbp-0x60]
    16e7:	48 89 c7             	mov    rdi,rax
    16ea:	e8 91 02 00 00       	call   1980 <matrix_free>
    16ef:	48 8d 45 c0          	lea    rax,[rbp-0x40]
    16f3:	48 89 c7             	mov    rdi,rax
    16f6:	e8 85 02 00 00       	call   1980 <matrix_free>
    16fb:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    16ff:	48 89 c7             	mov    rdi,rax
    1702:	e8 79 02 00 00       	call   1980 <matrix_free>
    1707:	b8 01 00 00 00       	mov    eax,0x1
    170c:	e9 8c 01 00 00       	jmp    189d <main+0x5cc>
    1711:	e8 53 fb ff ff       	call   1269 <obter_tempo_segundos>
    1716:	66 48 0f 7e c0       	movq   rax,xmm0
    171b:	48 89 85 78 ff ff ff 	mov    QWORD PTR [rbp-0x88],rax
    1722:	f2 0f 10 85 28 ff ff 	movsd  xmm0,QWORD PTR [rbp-0xd8]
    1729:	ff 
    172a:	66 0f 28 c8          	movapd xmm1,xmm0
    172e:	f2 0f 5c 8d 20 ff ff 	subsd  xmm1,QWORD PTR [rbp-0xe0]
    1735:	ff 
    1736:	f2 0f 10 85 78 ff ff 	movsd  xmm0,QWORD PTR [rbp-0x88]
    173d:	ff 
    173e:	f2 0f 5c 85 70 ff ff 	subsd  xmm0,QWORD PTR [rbp-0x90]
    1745:	ff 
    1746:	f2 0f 58 c1          	addsd  xmm0,xmm1
    174a:	f2 0f 11 45 80       	movsd  QWORD PTR [rbp-0x80],xmm0
    174f:	f2 0f 10 85 68 ff ff 	movsd  xmm0,QWORD PTR [rbp-0x98]
    1756:	ff 
    1757:	f2 0f 5c 85 60 ff ff 	subsd  xmm0,QWORD PTR [rbp-0xa0]
    175e:	ff 
    175f:	f2 0f 11 45 88       	movsd  QWORD PTR [rbp-0x78],xmm0
    1764:	f2 0f 10 45 88       	movsd  xmm0,QWORD PTR [rbp-0x78]
    1769:	66 0f ef c9          	pxor   xmm1,xmm1
    176d:	66 0f 2f c1          	comisd xmm0,xmm1
    1771:	0f 86 bf 00 00 00    	jbe    1836 <main+0x565>
    1777:	48 8b 85 30 ff ff ff 	mov    rax,QWORD PTR [rbp-0xd0]
    177e:	48 85 c0             	test   rax,rax
    1781:	78 0b                	js     178e <main+0x4bd>
    1783:	66 0f ef c0          	pxor   xmm0,xmm0
    1787:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    178c:	eb 19                	jmp    17a7 <main+0x4d6>
    178e:	48 89 c2             	mov    rdx,rax
    1791:	48 d1 ea             	shr    rdx,1
    1794:	83 e0 01             	and    eax,0x1
    1797:	48 09 c2             	or     rdx,rax
    179a:	66 0f ef c0          	pxor   xmm0,xmm0
    179e:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
    17a3:	f2 0f 58 c0          	addsd  xmm0,xmm0
    17a7:	66 0f 28 c8          	movapd xmm1,xmm0
    17ab:	f2 0f 58 c8          	addsd  xmm1,xmm0
    17af:	48 8b 85 38 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc8]
    17b6:	48 85 c0             	test   rax,rax
    17b9:	78 0b                	js     17c6 <main+0x4f5>
    17bb:	66 0f ef c0          	pxor   xmm0,xmm0
    17bf:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    17c4:	eb 19                	jmp    17df <main+0x50e>
    17c6:	48 89 c2             	mov    rdx,rax
    17c9:	48 d1 ea             	shr    rdx,1
    17cc:	83 e0 01             	and    eax,0x1
    17cf:	48 09 c2             	or     rdx,rax
    17d2:	66 0f ef c0          	pxor   xmm0,xmm0
    17d6:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
    17db:	f2 0f 58 c0          	addsd  xmm0,xmm0
    17df:	f2 0f 59 c8          	mulsd  xmm1,xmm0
    17e3:	48 8b 85 40 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc0]
    17ea:	48 85 c0             	test   rax,rax
    17ed:	78 0b                	js     17fa <main+0x529>
    17ef:	66 0f ef c0          	pxor   xmm0,xmm0
    17f3:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    17f8:	eb 19                	jmp    1813 <main+0x542>
    17fa:	48 89 c2             	mov    rdx,rax
    17fd:	48 d1 ea             	shr    rdx,1
    1800:	83 e0 01             	and    eax,0x1
    1803:	48 09 c2             	or     rdx,rax
    1806:	66 0f ef c0          	pxor   xmm0,xmm0
    180a:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
    180f:	f2 0f 58 c0          	addsd  xmm0,xmm0
    1813:	f2 0f 59 c1          	mulsd  xmm0,xmm1
    1817:	f2 0f 10 55 88       	movsd  xmm2,QWORD PTR [rbp-0x78]
    181c:	f2 0f 10 0d d4 08 00 	movsd  xmm1,QWORD PTR [rip+0x8d4]        # 20f8 <_IO_stdin_used+0xf8>
    1823:	00 
    1824:	f2 0f 59 ca          	mulsd  xmm1,xmm2
    1828:	f2 0f 5e c1          	divsd  xmm0,xmm1
    182c:	f2 0f 11 85 18 ff ff 	movsd  QWORD PTR [rbp-0xe8],xmm0
    1833:	ff 
    1834:	eb 0c                	jmp    1842 <main+0x571>
    1836:	66 0f ef c0          	pxor   xmm0,xmm0
    183a:	f2 0f 11 85 18 ff ff 	movsd  QWORD PTR [rbp-0xe8],xmm0
    1841:	ff 
    1842:	f2 0f 10 8d 18 ff ff 	movsd  xmm1,QWORD PTR [rbp-0xe8]
    1849:	ff 
    184a:	f2 0f 10 45 88       	movsd  xmm0,QWORD PTR [rbp-0x78]
    184f:	48 8b 45 80          	mov    rax,QWORD PTR [rbp-0x80]
    1853:	48 8d 15 5e 08 00 00 	lea    rdx,[rip+0x85e]        # 20b8 <_IO_stdin_used+0xb8>
    185a:	66 0f 28 d1          	movapd xmm2,xmm1
    185e:	66 0f 28 c8          	movapd xmm1,xmm0
    1862:	66 48 0f 6e c0       	movq   xmm0,rax
    1867:	48 89 d7             	mov    rdi,rdx
    186a:	b8 03 00 00 00       	mov    eax,0x3
    186f:	e8 bc f8 ff ff       	call   1130 <printf@plt>
    1874:	48 8d 45 a0          	lea    rax,[rbp-0x60]
    1878:	48 89 c7             	mov    rdi,rax
    187b:	e8 00 01 00 00       	call   1980 <matrix_free>
    1880:	48 8d 45 c0          	lea    rax,[rbp-0x40]
    1884:	48 89 c7             	mov    rdi,rax
    1887:	e8 f4 00 00 00       	call   1980 <matrix_free>
    188c:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    1890:	48 89 c7             	mov    rdi,rax
    1893:	e8 e8 00 00 00       	call   1980 <matrix_free>
    1898:	b8 00 00 00 00       	mov    eax,0x0
    189d:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    18a1:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    18a8:	00 00 
    18aa:	74 05                	je     18b1 <main+0x5e0>
    18ac:	e8 6f f8 ff ff       	call   1120 <__stack_chk_fail@plt>
    18b1:	c9                   	leave
    18b2:	c3                   	ret

00000000000018b3 <matrix_alloc_aligned>:
    18b3:	f3 0f 1e fa          	endbr64
    18b7:	55                   	push   rbp
    18b8:	48 89 e5             	mov    rbp,rsp
    18bb:	48 83 ec 30          	sub    rsp,0x30
    18bf:	48 89 7d d8          	mov    QWORD PTR [rbp-0x28],rdi
    18c3:	48 89 75 d0          	mov    QWORD PTR [rbp-0x30],rsi
    18c7:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    18ce:	00 00 
    18d0:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    18d4:	31 c0                	xor    eax,eax
    18d6:	48 83 7d d8 00       	cmp    QWORD PTR [rbp-0x28],0x0
    18db:	74 07                	je     18e4 <matrix_alloc_aligned+0x31>
    18dd:	48 83 7d d0 00       	cmp    QWORD PTR [rbp-0x30],0x0
    18e2:	75 07                	jne    18eb <matrix_alloc_aligned+0x38>
    18e4:	b8 00 00 00 00       	mov    eax,0x0
    18e9:	eb 7f                	jmp    196a <matrix_alloc_aligned+0xb7>
    18eb:	b9 00 00 00 00       	mov    ecx,0x0
    18f0:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    18f4:	48 f7 65 d0          	mul    QWORD PTR [rbp-0x30]
    18f8:	71 05                	jno    18ff <matrix_alloc_aligned+0x4c>
    18fa:	b9 01 00 00 00       	mov    ecx,0x1
    18ff:	48 89 c8             	mov    rax,rcx
    1902:	48 85 c0             	test   rax,rax
    1905:	74 07                	je     190e <matrix_alloc_aligned+0x5b>
    1907:	b8 00 00 00 00       	mov    eax,0x0
    190c:	eb 5c                	jmp    196a <matrix_alloc_aligned+0xb7>
    190e:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    1912:	48 0f af 45 d0       	imul   rax,QWORD PTR [rbp-0x30]
    1917:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
    191b:	48 b8 ff ff ff ff ff 	movabs rax,0x3fffffffffffffff
    1922:	ff ff 3f 
    1925:	48 3b 45 e8          	cmp    rax,QWORD PTR [rbp-0x18]
    1929:	73 07                	jae    1932 <matrix_alloc_aligned+0x7f>
    192b:	b8 00 00 00 00       	mov    eax,0x0
    1930:	eb 38                	jmp    196a <matrix_alloc_aligned+0xb7>
    1932:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1936:	48 c1 e0 02          	shl    rax,0x2
    193a:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
    193e:	48 c7 45 e0 00 00 00 	mov    QWORD PTR [rbp-0x20],0x0
    1945:	00 
    1946:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
    194a:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    194e:	be 40 00 00 00       	mov    esi,0x40
    1953:	48 89 c7             	mov    rdi,rax
    1956:	e8 15 f8 ff ff       	call   1170 <posix_memalign@plt>
    195b:	85 c0                	test   eax,eax
    195d:	74 07                	je     1966 <matrix_alloc_aligned+0xb3>
    195f:	b8 00 00 00 00       	mov    eax,0x0
    1964:	eb 04                	jmp    196a <matrix_alloc_aligned+0xb7>
    1966:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
    196a:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    196e:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1975:	00 00 
    1977:	74 05                	je     197e <matrix_alloc_aligned+0xcb>
    1979:	e8 a2 f7 ff ff       	call   1120 <__stack_chk_fail@plt>
    197e:	c9                   	leave
    197f:	c3                   	ret

0000000000001980 <matrix_free>:
    1980:	f3 0f 1e fa          	endbr64
    1984:	55                   	push   rbp
    1985:	48 89 e5             	mov    rbp,rsp
    1988:	48 83 ec 10          	sub    rsp,0x10
    198c:	48 89 7d f8          	mov    QWORD PTR [rbp-0x8],rdi
    1990:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
    1995:	74 42                	je     19d9 <matrix_free+0x59>
    1997:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    199b:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    199f:	48 85 c0             	test   rax,rax
    19a2:	74 10                	je     19b4 <matrix_free+0x34>
    19a4:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    19a8:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    19ac:	48 89 c7             	mov    rdi,rax
    19af:	e8 2c f7 ff ff       	call   10e0 <free@plt>
    19b4:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    19b8:	48 c7 40 10 00 00 00 	mov    QWORD PTR [rax+0x10],0x0
    19bf:	00 
    19c0:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    19c4:	48 c7 00 00 00 00 00 	mov    QWORD PTR [rax],0x0
    19cb:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    19cf:	48 c7 40 08 00 00 00 	mov    QWORD PTR [rax+0x8],0x0
    19d6:	00 
    19d7:	eb 01                	jmp    19da <matrix_free+0x5a>
    19d9:	90                   	nop
    19da:	c9                   	leave
    19db:	c3                   	ret

00000000000019dc <matrix_load_bin>:
    19dc:	f3 0f 1e fa          	endbr64
    19e0:	55                   	push   rbp
    19e1:	48 89 e5             	mov    rbp,rsp
    19e4:	48 83 ec 40          	sub    rsp,0x40
    19e8:	48 89 7d c8          	mov    QWORD PTR [rbp-0x38],rdi
    19ec:	48 89 75 c0          	mov    QWORD PTR [rbp-0x40],rsi
    19f0:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    19f7:	00 00 
    19f9:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    19fd:	31 c0                	xor    eax,eax
    19ff:	48 8d 15 fa 06 00 00 	lea    rdx,[rip+0x6fa]        # 2100 <_IO_stdin_used+0x100>
    1a06:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    1a0a:	48 89 d6             	mov    rsi,rdx
    1a0d:	48 89 c7             	mov    rdi,rax
    1a10:	e8 3b f7 ff ff       	call   1150 <fopen@plt>
    1a15:	48 89 45 d0          	mov    QWORD PTR [rbp-0x30],rax
    1a19:	48 83 7d d0 00       	cmp    QWORD PTR [rbp-0x30],0x0
    1a1e:	75 2c                	jne    1a4c <matrix_load_bin+0x70>
    1a20:	48 8b 05 f9 25 00 00 	mov    rax,QWORD PTR [rip+0x25f9]        # 4020 <stderr@GLIBC_2.2.5>
    1a27:	48 8b 55 c8          	mov    rdx,QWORD PTR [rbp-0x38]
    1a2b:	48 8d 0d d6 06 00 00 	lea    rcx,[rip+0x6d6]        # 2108 <_IO_stdin_used+0x108>
    1a32:	48 89 ce             	mov    rsi,rcx
    1a35:	48 89 c7             	mov    rdi,rax
    1a38:	b8 00 00 00 00       	mov    eax,0x0
    1a3d:	e8 fe f6 ff ff       	call   1140 <fprintf@plt>
    1a42:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1a47:	e9 6d 01 00 00       	jmp    1bb9 <matrix_load_bin+0x1dd>
    1a4c:	48 8b 55 d0          	mov    rdx,QWORD PTR [rbp-0x30]
    1a50:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    1a54:	48 89 d1             	mov    rcx,rdx
    1a57:	ba 02 00 00 00       	mov    edx,0x2
    1a5c:	be 08 00 00 00       	mov    esi,0x8
    1a61:	48 89 c7             	mov    rdi,rax
    1a64:	e8 87 f6 ff ff       	call   10f0 <fread@plt>
    1a69:	48 83 f8 02          	cmp    rax,0x2
    1a6d:	74 38                	je     1aa7 <matrix_load_bin+0xcb>
    1a6f:	48 8b 05 aa 25 00 00 	mov    rax,QWORD PTR [rip+0x25aa]        # 4020 <stderr@GLIBC_2.2.5>
    1a76:	48 8b 55 c8          	mov    rdx,QWORD PTR [rbp-0x38]
    1a7a:	48 8d 0d b7 06 00 00 	lea    rcx,[rip+0x6b7]        # 2138 <_IO_stdin_used+0x138>
    1a81:	48 89 ce             	mov    rsi,rcx
    1a84:	48 89 c7             	mov    rdi,rax
    1a87:	b8 00 00 00 00       	mov    eax,0x0
    1a8c:	e8 af f6 ff ff       	call   1140 <fprintf@plt>
    1a91:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1a95:	48 89 c7             	mov    rdi,rax
    1a98:	e8 73 f6 ff ff       	call   1110 <fclose@plt>
    1a9d:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1aa2:	e9 12 01 00 00       	jmp    1bb9 <matrix_load_bin+0x1dd>
    1aa7:	48 8b 55 e0          	mov    rdx,QWORD PTR [rbp-0x20]
    1aab:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1aaf:	48 89 10             	mov    QWORD PTR [rax],rdx
    1ab2:	48 8b 55 e8          	mov    rdx,QWORD PTR [rbp-0x18]
    1ab6:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1aba:	48 89 50 08          	mov    QWORD PTR [rax+0x8],rdx
    1abe:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1ac2:	48 8b 50 08          	mov    rdx,QWORD PTR [rax+0x8]
    1ac6:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1aca:	48 8b 00             	mov    rax,QWORD PTR [rax]
    1acd:	48 89 d6             	mov    rsi,rdx
    1ad0:	48 89 c7             	mov    rdi,rax
    1ad3:	e8 db fd ff ff       	call   18b3 <matrix_alloc_aligned>
    1ad8:	48 8b 55 c0          	mov    rdx,QWORD PTR [rbp-0x40]
    1adc:	48 89 42 10          	mov    QWORD PTR [rdx+0x10],rax
    1ae0:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1ae4:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    1ae8:	48 85 c0             	test   rax,rax
    1aeb:	75 40                	jne    1b2d <matrix_load_bin+0x151>
    1aed:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1af1:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
    1af5:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1af9:	48 8b 10             	mov    rdx,QWORD PTR [rax]
    1afc:	48 8b 05 1d 25 00 00 	mov    rax,QWORD PTR [rip+0x251d]        # 4020 <stderr@GLIBC_2.2.5>
    1b03:	48 8d 35 5e 06 00 00 	lea    rsi,[rip+0x65e]        # 2168 <_IO_stdin_used+0x168>
    1b0a:	48 89 c7             	mov    rdi,rax
    1b0d:	b8 00 00 00 00       	mov    eax,0x0
    1b12:	e8 29 f6 ff ff       	call   1140 <fprintf@plt>
    1b17:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1b1b:	48 89 c7             	mov    rdi,rax
    1b1e:	e8 ed f5 ff ff       	call   1110 <fclose@plt>
    1b23:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1b28:	e9 8c 00 00 00       	jmp    1bb9 <matrix_load_bin+0x1dd>
    1b2d:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1b31:	48 8b 10             	mov    rdx,QWORD PTR [rax]
    1b34:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1b38:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    1b3c:	48 0f af c2          	imul   rax,rdx
    1b40:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
    1b44:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1b48:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    1b4c:	48 8b 4d d0          	mov    rcx,QWORD PTR [rbp-0x30]
    1b50:	48 8b 55 d8          	mov    rdx,QWORD PTR [rbp-0x28]
    1b54:	be 04 00 00 00       	mov    esi,0x4
    1b59:	48 89 c7             	mov    rdi,rax
    1b5c:	e8 8f f5 ff ff       	call   10f0 <fread@plt>
    1b61:	48 39 45 d8          	cmp    QWORD PTR [rbp-0x28],rax
    1b65:	74 41                	je     1ba8 <matrix_load_bin+0x1cc>
    1b67:	48 8b 05 b2 24 00 00 	mov    rax,QWORD PTR [rip+0x24b2]        # 4020 <stderr@GLIBC_2.2.5>
    1b6e:	48 8b 55 c8          	mov    rdx,QWORD PTR [rbp-0x38]
    1b72:	48 8d 0d 27 06 00 00 	lea    rcx,[rip+0x627]        # 21a0 <_IO_stdin_used+0x1a0>
    1b79:	48 89 ce             	mov    rsi,rcx
    1b7c:	48 89 c7             	mov    rdi,rax
    1b7f:	b8 00 00 00 00       	mov    eax,0x0
    1b84:	e8 b7 f5 ff ff       	call   1140 <fprintf@plt>
    1b89:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1b8d:	48 89 c7             	mov    rdi,rax
    1b90:	e8 eb fd ff ff       	call   1980 <matrix_free>
    1b95:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1b99:	48 89 c7             	mov    rdi,rax
    1b9c:	e8 6f f5 ff ff       	call   1110 <fclose@plt>
    1ba1:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1ba6:	eb 11                	jmp    1bb9 <matrix_load_bin+0x1dd>
    1ba8:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1bac:	48 89 c7             	mov    rdi,rax
    1baf:	e8 5c f5 ff ff       	call   1110 <fclose@plt>
    1bb4:	b8 00 00 00 00       	mov    eax,0x0
    1bb9:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1bbd:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1bc4:	00 00 
    1bc6:	74 05                	je     1bcd <matrix_load_bin+0x1f1>
    1bc8:	e8 53 f5 ff ff       	call   1120 <__stack_chk_fail@plt>
    1bcd:	c9                   	leave
    1bce:	c3                   	ret

0000000000001bcf <matrix_store_bin>:
    1bcf:	f3 0f 1e fa          	endbr64
    1bd3:	55                   	push   rbp
    1bd4:	48 89 e5             	mov    rbp,rsp
    1bd7:	48 83 ec 40          	sub    rsp,0x40
    1bdb:	48 89 7d c8          	mov    QWORD PTR [rbp-0x38],rdi
    1bdf:	48 89 75 c0          	mov    QWORD PTR [rbp-0x40],rsi
    1be3:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1bea:	00 00 
    1bec:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1bf0:	31 c0                	xor    eax,eax
    1bf2:	48 8d 15 d4 05 00 00 	lea    rdx,[rip+0x5d4]        # 21cd <_IO_stdin_used+0x1cd>
    1bf9:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    1bfd:	48 89 d6             	mov    rsi,rdx
    1c00:	48 89 c7             	mov    rdi,rax
    1c03:	e8 48 f5 ff ff       	call   1150 <fopen@plt>
    1c08:	48 89 45 d0          	mov    QWORD PTR [rbp-0x30],rax
    1c0c:	48 83 7d d0 00       	cmp    QWORD PTR [rbp-0x30],0x0
    1c11:	75 2c                	jne    1c3f <matrix_store_bin+0x70>
    1c13:	48 8b 05 06 24 00 00 	mov    rax,QWORD PTR [rip+0x2406]        # 4020 <stderr@GLIBC_2.2.5>
    1c1a:	48 8b 55 c8          	mov    rdx,QWORD PTR [rbp-0x38]
    1c1e:	48 8d 0d ab 05 00 00 	lea    rcx,[rip+0x5ab]        # 21d0 <_IO_stdin_used+0x1d0>
    1c25:	48 89 ce             	mov    rsi,rcx
    1c28:	48 89 c7             	mov    rdi,rax
    1c2b:	b8 00 00 00 00       	mov    eax,0x0
    1c30:	e8 0b f5 ff ff       	call   1140 <fprintf@plt>
    1c35:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1c3a:	e9 f2 00 00 00       	jmp    1d31 <matrix_store_bin+0x162>
    1c3f:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1c43:	48 8b 00             	mov    rax,QWORD PTR [rax]
    1c46:	48 89 45 e0          	mov    QWORD PTR [rbp-0x20],rax
    1c4a:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1c4e:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    1c52:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
    1c56:	48 8b 55 d0          	mov    rdx,QWORD PTR [rbp-0x30]
    1c5a:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    1c5e:	48 89 d1             	mov    rcx,rdx
    1c61:	ba 02 00 00 00       	mov    edx,0x2
    1c66:	be 08 00 00 00       	mov    esi,0x8
    1c6b:	48 89 c7             	mov    rdi,rax
    1c6e:	e8 ed f4 ff ff       	call   1160 <fwrite@plt>
    1c73:	48 83 f8 02          	cmp    rax,0x2
    1c77:	74 38                	je     1cb1 <matrix_store_bin+0xe2>
    1c79:	48 8b 05 a0 23 00 00 	mov    rax,QWORD PTR [rip+0x23a0]        # 4020 <stderr@GLIBC_2.2.5>
    1c80:	48 8b 55 c8          	mov    rdx,QWORD PTR [rbp-0x38]
    1c84:	48 8d 0d 7d 05 00 00 	lea    rcx,[rip+0x57d]        # 2208 <_IO_stdin_used+0x208>
    1c8b:	48 89 ce             	mov    rsi,rcx
    1c8e:	48 89 c7             	mov    rdi,rax
    1c91:	b8 00 00 00 00       	mov    eax,0x0
    1c96:	e8 a5 f4 ff ff       	call   1140 <fprintf@plt>
    1c9b:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1c9f:	48 89 c7             	mov    rdi,rax
    1ca2:	e8 69 f4 ff ff       	call   1110 <fclose@plt>
    1ca7:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1cac:	e9 80 00 00 00       	jmp    1d31 <matrix_store_bin+0x162>
    1cb1:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1cb5:	48 8b 10             	mov    rdx,QWORD PTR [rax]
    1cb8:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1cbc:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    1cc0:	48 0f af c2          	imul   rax,rdx
    1cc4:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
    1cc8:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1ccc:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    1cd0:	48 8b 4d d0          	mov    rcx,QWORD PTR [rbp-0x30]
    1cd4:	48 8b 55 d8          	mov    rdx,QWORD PTR [rbp-0x28]
    1cd8:	be 04 00 00 00       	mov    esi,0x4
    1cdd:	48 89 c7             	mov    rdi,rax
    1ce0:	e8 7b f4 ff ff       	call   1160 <fwrite@plt>
    1ce5:	48 39 45 d8          	cmp    QWORD PTR [rbp-0x28],rax
    1ce9:	74 35                	je     1d20 <matrix_store_bin+0x151>
    1ceb:	48 8b 05 2e 23 00 00 	mov    rax,QWORD PTR [rip+0x232e]        # 4020 <stderr@GLIBC_2.2.5>
    1cf2:	48 8b 55 c8          	mov    rdx,QWORD PTR [rbp-0x38]
    1cf6:	48 8d 0d 43 05 00 00 	lea    rcx,[rip+0x543]        # 2240 <_IO_stdin_used+0x240>
    1cfd:	48 89 ce             	mov    rsi,rcx
    1d00:	48 89 c7             	mov    rdi,rax
    1d03:	b8 00 00 00 00       	mov    eax,0x0
    1d08:	e8 33 f4 ff ff       	call   1140 <fprintf@plt>
    1d0d:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1d11:	48 89 c7             	mov    rdi,rax
    1d14:	e8 f7 f3 ff ff       	call   1110 <fclose@plt>
    1d19:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1d1e:	eb 11                	jmp    1d31 <matrix_store_bin+0x162>
    1d20:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1d24:	48 89 c7             	mov    rdi,rax
    1d27:	e8 e4 f3 ff ff       	call   1110 <fclose@plt>
    1d2c:	b8 00 00 00 00       	mov    eax,0x0
    1d31:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1d35:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1d3c:	00 00 
    1d3e:	74 05                	je     1d45 <matrix_store_bin+0x176>
    1d40:	e8 db f3 ff ff       	call   1120 <__stack_chk_fail@plt>
    1d45:	c9                   	leave
    1d46:	c3                   	ret

Disassembly of section .fini:

0000000000001d48 <_fini>:
    1d48:	f3 0f 1e fa          	endbr64
    1d4c:	48 83 ec 08          	sub    rsp,0x8
    1d50:	48 83 c4 08          	add    rsp,0x8
    1d54:	c3                   	ret
