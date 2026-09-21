	.file	"matmul.c"
	.intel_syntax noprefix
# GNU C23 (Ubuntu 15.2.0-16ubuntu1) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.3.0, MPFR version 4.2.2, MPC version 1.3.1, isl version isl-0.27-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -D_FORTIFY_SOURCE=3 -march=znver3 -mmmx -mpopcnt -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -msse4a -mno-fma4 -mno-xop -mfma -mno-avx512f -mbmi -mbmi2 -maes -mpclmul -mno-avx512vl -mno-avx512bw -mno-avx512dq -mno-avx512cd -mno-avx512vbmi -mno-avx512ifma -mno-avx512vpopcntdq -mno-avx512vbmi2 -mno-gfni -mvpclmulqdq -mno-avx512vnni -mno-avx512bitalg -mno-avx512bf16 -mno-avx512vp2intersect -mno-3dnow -madx -mabm -mno-cldemote -mclflushopt -mclwb -mclzero -mcx16 -mno-enqcmd -mf16c -mfsgsbase -mfxsr -mno-hle -msahf -mno-lwp -mlzcnt -mmovbe -mno-movdir64b -mno-movdiri -mno-mwaitx -mno-pconfig -mno-pku -mprfchw -mno-ptwrite -mrdpid -mrdrnd -mrdseed -mno-rtm -mno-serialize -mno-sgx -msha -mshstk -mno-tbm -mno-tsxldtrk -mvaes -mno-waitpkg -mno-wbnoinvd -mxsave -mxsavec -mxsaveopt -mxsaves -mno-amx-tile -mno-amx-int8 -mno-amx-bf16 -mno-uintr -mno-hreset -mno-kl -mno-widekl -mno-avxvnni -mno-avx512fp16 -mno-avxifma -mno-avxvnniint8 -mno-avxneconvert -mno-cmpccxadd -mno-amx-fp16 -mno-prefetchi -mno-raoint -mno-amx-complex -mno-avxvnniint16 -mno-sm3 -mno-sha512 -mno-sm4 -mno-apxf -mno-usermsr -mno-avx10.2 -mno-amx-avx512 -mno-amx-tf32 -mno-amx-transpose -mno-amx-fp8 -mno-movrs -mno-amx-movrs --param=l1-cache-size=32 --param=l1-cache-line-size=64 --param=l2-cache-size=512 -mtune=znver3 -masm=intel -O3 -ffast-math -funroll-loops -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection -fzero-init-padding-bits=all
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC1:
	.string	"Uso: %s <matrizA.bin> <matrizB.bin> <resultado.bin>\n"
	.align 8
.LC2:
	.string	"matmul: dimens\303\265es incompat\303\255veis: A \303\251 %llux%llu, B \303\251 %llux%llu\n"
	.align 8
.LC3:
	.string	"matmul: falha de aloca\303\247\303\243o de C (%llu x %llu)\n"
	.align 8
.LC7:
	.string	"TEMPO_IO: %.6f | TEMPO_COMP: %.6f | GFLOPS: %.4f\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB23:
	.cfi_startproc
	endbr64	
	lea	r10, 8[rsp]	#,
	.cfi_def_cfa 10, 0
	and	rsp, -32	#,
	push	QWORD PTR -8[r10]	#
	push	rbp	#
	mov	rbp, rsp	#,
	.cfi_escape 0x10,0x6,0x2,0x76,0
	push	r15	#
	push	r14	#
	push	r13	#
	push	r12	#
	push	r10	#
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	push	rbx	#
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	mov	rbx, rsi	# argv, argv
	sub	rsp, 288	#,
# src/matmul.c:19: {
	mov	rax, QWORD PTR fs:40	# tmp243, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR -56[rbp], rax	# D.4484, tmp243
	xor	eax, eax	# tmp243
# src/matmul.c:20:     if (argc != 4) {
	cmp	edi, 4	# argc,
	je	.L2	#,
# /usr/include/x86_64-linux-gnu/bits/stdio2.h:111:   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
	mov	rcx, QWORD PTR [rsi]	#, *argv_52(D)
	mov	rdi, QWORD PTR stderr[rip]	#, stderr
	lea	rdx, .LC1[rip]	#,
	mov	esi, 2	#,
	call	__fprintf_chk@PLT	#
.L3:
# src/matmul.c:22:         return 1;
	mov	ebx, 1	# <retval>,
.L1:
# src/matmul.c:109: }
	mov	rax, QWORD PTR -56[rbp]	# tmp503, D.4484
	sub	rax, QWORD PTR fs:40	# tmp503, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L131	#,
	lea	rsp, -48[rbp]	#,
	mov	eax, ebx	#, <retval>
	pop	rbx	#
	pop	r8	#
	.cfi_remember_state
	.cfi_def_cfa 10, 0
	pop	r12	#
	pop	r13	#
	pop	r14	#
	pop	r15	#
	pop	rbp	#
	lea	rsp, -8[r8]	#,
	.cfi_def_cfa 7, 8
	ret	
.L2:
	.cfi_restore_state
# src/matmul.c:14:     clock_gettime(CLOCK_MONOTONIC, &ts);
	lea	rsi, -80[rbp]	# tmp351,
	mov	edi, 1	#,
	mov	QWORD PTR -232[rbp], rsi	# %sfp, tmp351
	call	clock_gettime@PLT	#
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	rax, QWORD PTR -80[rbp]	# _92, MEM[(struct timespec *)_148].tv_sec
# src/matmul.c:28:     if (matrix_load_bin(argv[1], &A) != 0)
	lea	rsi, -144[rbp]	# tmp354,
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	rdx, QWORD PTR -72[rbp]	# _94, MEM[(struct timespec *)_148].tv_nsec
# src/matmul.c:28:     if (matrix_load_bin(argv[1], &A) != 0)
	mov	QWORD PTR -240[rbp], rsi	# %sfp, tmp354
	mov	rdi, QWORD PTR 8[rbx]	# MEM[(char * *)argv_52(D) + 8B], MEM[(char * *)argv_52(D) + 8B]
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	QWORD PTR -248[rbp], rax	# %sfp, _92
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	QWORD PTR -256[rbp], rdx	# %sfp, _94
# src/matmul.c:28:     if (matrix_load_bin(argv[1], &A) != 0)
	call	matrix_load_bin@PLT	#
# src/matmul.c:28:     if (matrix_load_bin(argv[1], &A) != 0)
	test	eax, eax	# _4
	jne	.L3	#,
# src/matmul.c:30:     if (matrix_load_bin(argv[2], &B) != 0) {
	mov	rdi, QWORD PTR 16[rbx]	# MEM[(char * *)argv_52(D) + 16B], MEM[(char * *)argv_52(D) + 16B]
	lea	rsi, -112[rbp]	# tmp355,
	mov	QWORD PTR -280[rbp], rsi	# %sfp, tmp355
	call	matrix_load_bin@PLT	#
# src/matmul.c:30:     if (matrix_load_bin(argv[2], &B) != 0) {
	test	eax, eax	# _6
	jne	.L132	#,
# src/matmul.c:14:     clock_gettime(CLOCK_MONOTONIC, &ts);
	mov	rsi, QWORD PTR -232[rbp]	#, %sfp
	mov	edi, 1	#,
	call	clock_gettime@PLT	#
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	rcx, QWORD PTR -80[rbp]	# _98, MEM[(struct timespec *)_148].tv_sec
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	rdi, QWORD PTR -72[rbp]	# _100, MEM[(struct timespec *)_148].tv_nsec
# src/matmul.c:36:     const uint64_t M = A.rows;
	mov	r11, QWORD PTR -144[rbp]	# M, A.rows
# src/matmul.c:37:     const uint64_t K = A.cols;
	mov	r12, QWORD PTR -136[rbp]	# K, A.cols
# src/matmul.c:40:     if (B.rows != K) {
	mov	r9, QWORD PTR -112[rbp]	# _7, B.rows
# src/matmul.c:38:     const uint64_t N = B.cols;
	mov	r8, QWORD PTR -104[rbp]	# N, B.cols
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	QWORD PTR -288[rbp], rcx	# %sfp, _98
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	QWORD PTR -296[rbp], rdi	# %sfp, _100
# src/matmul.c:36:     const uint64_t M = A.rows;
	mov	QWORD PTR -200[rbp], r11	# %sfp, M
# src/matmul.c:40:     if (B.rows != K) {
	cmp	r9, r12	# _7, K
	je	.L7	#,
# /usr/include/x86_64-linux-gnu/bits/stdio2.h:111:   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
	push	rdx	#
	mov	rdi, QWORD PTR stderr[rip]	#, stderr
	push	r8	# N
	mov	rcx, r11	#, M
	mov	esi, 2	#,
	mov	r8, r12	#, K
	lea	rdx, .LC2[rip]	#,
	xor	eax, eax	#
	call	__fprintf_chk@PLT	#
# src/matmul.c:44:         matrix_free(&A);
	mov	rdi, QWORD PTR -240[rbp]	#, %sfp
	call	matrix_free@PLT	#
# src/matmul.c:45:         matrix_free(&B);
	mov	rdi, QWORD PTR -280[rbp]	#, %sfp
	call	matrix_free@PLT	#
# src/matmul.c:46:         return 1;
	pop	rcx	#
	pop	rsi	#
	jmp	.L3	#
.L132:
# src/matmul.c:31:         matrix_free(&A);
	mov	rdi, QWORD PTR -240[rbp]	#, %sfp
	call	matrix_free@PLT	#
# src/matmul.c:32:         return 1;
	jmp	.L3	#
.L7:
# src/matmul.c:49:     C.rows = M;
	vmovq	xmm5, QWORD PTR -200[rbp]	# M, %sfp
# src/matmul.c:51:     C.data = matrix_alloc_aligned(M, N);
	mov	rsi, r8	#, N
	mov	QWORD PTR -168[rbp], r8	# %sfp, N
	mov	QWORD PTR -176[rbp], r12	# %sfp, K
	vmovq	r15, xmm5	# M, M
# src/matmul.c:49:     C.rows = M;
	vpinsrq	xmm0, xmm5, r8, 1	# _215, M, N
# src/matmul.c:51:     C.data = matrix_alloc_aligned(M, N);
	mov	rdi, r15	#, M
# src/matmul.c:49:     C.rows = M;
	vmovdqa	XMMWORD PTR -80[rbp], xmm0	# MEM <vector(2) long unsigned int> [(long unsigned int *)_148], _215
# src/matmul.c:51:     C.data = matrix_alloc_aligned(M, N);
	call	matrix_alloc_aligned@PLT	#
# src/matmul.c:52:     if (C.data == NULL) {
	test	rax, rax	# c
	mov	r8, QWORD PTR -168[rbp]	# N, %sfp
# src/matmul.c:51:     C.data = matrix_alloc_aligned(M, N);
	mov	r14, rax	# c,
# src/matmul.c:51:     C.data = matrix_alloc_aligned(M, N);
	mov	QWORD PTR -64[rbp], rax	# MEM[(struct  *)_148].data, c
# src/matmul.c:52:     if (C.data == NULL) {
	je	.L8	#,
# src/matmul.c:59:     for (uint64_t i = 0; i < M * N; i++)
	mov	r13, r15	# _15, M
# src/matmul.c:59:     for (uint64_t i = 0; i < M * N; i++)
	xor	r11d, r11d	# i
	mov	r15, QWORD PTR -176[rbp]	# K, %sfp
# src/matmul.c:59:     for (uint64_t i = 0; i < M * N; i++)
	imul	r13, r8	# _15, N
	jmp	.L9	#
	.p2align 4
.L10:
# src/matmul.c:60:         C.data[i] = 0.0f;
	mov	DWORD PTR [r14+r11*4], 0x00000000	# MEM[(float *)_10 + i_39 * 4],
# src/matmul.c:59:     for (uint64_t i = 0; i < M * N; i++)
	inc	r11	# i
.L9:
# src/matmul.c:59:     for (uint64_t i = 0; i < M * N; i++)
	cmp	r13, r11	# _15, i
	jne	.L10	#,
# src/matmul.c:62:     const float *restrict a = A.data;
	mov	r9, QWORD PTR -128[rbp]	# a, A.data
# src/matmul.c:14:     clock_gettime(CLOCK_MONOTONIC, &ts);
	lea	rsi, -160[rbp]	# tmp353,
# src/matmul.c:63:     const float *restrict b = B.data;
	mov	r13, QWORD PTR -96[rbp]	# b, B.data
# src/matmul.c:14:     clock_gettime(CLOCK_MONOTONIC, &ts);
	mov	edi, 1	#,
# src/matmul.c:62:     const float *restrict a = A.data;
	mov	QWORD PTR -184[rbp], r15	# %sfp, K
	mov	QWORD PTR -168[rbp], r8	# %sfp, N
# src/matmul.c:14:     clock_gettime(CLOCK_MONOTONIC, &ts);
	mov	QWORD PTR -304[rbp], rsi	# %sfp, tmp353
# src/matmul.c:62:     const float *restrict a = A.data;
	mov	QWORD PTR -264[rbp], r9	# %sfp, a
# src/matmul.c:14:     clock_gettime(CLOCK_MONOTONIC, &ts);
	call	clock_gettime@PLT	#
	mov	r8, QWORD PTR -168[rbp]	# N, %sfp
	mov	rcx, -4	# tmp372,
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	rax, QWORD PTR -152[rbp]	# _106, MEM[(struct timespec *)_28].tv_nsec
	sub	rcx, r13	# tmp372, b
	mov	QWORD PTR -328[rbp], rbx	# %sfp, argv
	mov	QWORD PTR -168[rbp], r14	# %sfp, c
	mov	QWORD PTR -272[rbp], rcx	# %sfp, tmp372
# src/matmul.c:73:     for (uint64_t i = 0; i < M; i++) {
	xor	r11d, r11d	# ivtmp.74
# src/matmul.c:73:     for (uint64_t i = 0; i < M; i++) {
	xor	r9d, r9d	# i
	xor	ebx, ebx	# ivtmp.79
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	r10, QWORD PTR -160[rbp]	# _104, MEM[(struct timespec *)_28].tv_sec
	mov	rsi, r8	# bnd.12_196, N
	mov	rcx, QWORD PTR -184[rbp]	# K, %sfp
	lea	rdx, -1[r8]	# _186,
	lea	r15, 0[0+r8*4]	# _292,
	shr	rsi, 3	# bnd.12_196,
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	QWORD PTR -320[rbp], rax	# %sfp, _106
	mov	QWORD PTR -176[rbp], rdx	# %sfp, _186
	mov	rax, r14	# ivtmp.73, c
	sal	rsi, 5	# bnd.12_196,
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	QWORD PTR -312[rbp], r10	# %sfp, _104
	mov	r14, rsi	# _103, _103
.L11:
# src/matmul.c:73:     for (uint64_t i = 0; i < M; i++) {
	cmp	r9, QWORD PTR -200[rbp]	# i, %sfp
	je	.L23	#,
	lea	r12, [rax+r15]	# ivtmp.73,
# src/matmul.c:74:         for (uint64_t k = 0; k < K; k++) {
	test	rcx, rcx	# K
	je	.L12	#,
	test	r8, r8	# N
	je	.L133	#,
	mov	rdi, QWORD PTR -264[rbp]	# a, %sfp
	mov	r10, QWORD PTR -272[rbp]	# _180, %sfp
	mov	rdx, r13	# ivtmp.63, b
	lea	r12, [rax+r15]	# ivtmp.73,
	mov	QWORD PTR -208[rbp], r9	# %sfp, i
	mov	QWORD PTR -216[rbp], rcx	# %sfp, K
	lea	rsi, [rdi+rbx*4]	# ivtmp.62,
	add	rbx, rcx	# ivtmp.79, K
	add	r10, rax	# ivtmp.65, ivtmp.73
	lea	rdi, [rdi+rbx*4]	# _301,
	mov	QWORD PTR -224[rbp], rbx	# %sfp, ivtmp.79
	mov	QWORD PTR -184[rbp], rdi	# %sfp, _301
	xor	edi, edi	# ivtmp.64
.L22:
	cmp	QWORD PTR -176[rbp], 2	# %sfp,
# src/matmul.c:75:             const float aik = a[i * K + k];   
	vmovss	xmm1, DWORD PTR [rsi]	# aik, MEM[(const float *)_285]
	jbe	.L13	#,
	mov	QWORD PTR -192[rbp], r12	# %sfp, ivtmp.73
	cmp	r10, 24	# ivtmp.65,
	jbe	.L123	#,
.L134:
	cmp	QWORD PTR -176[rbp], 6	# %sfp,
	jbe	.L35	#,
	lea	rbx, -32[r14]	# tmp391,
	vbroadcastss	ymm5, xmm1	# _211, aik
# src/matmul.c:74:         for (uint64_t k = 0; k < K; k++) {
	xor	r12d, r12d	# ivtmp.54
	shr	rbx, 5	# tmp389,
	inc	rbx	# tmp392
	and	ebx, 7	# tmp393,
	je	.L15	#,
	cmp	rbx, 1	# tmp393,
	je	.L89	#,
	cmp	rbx, 2	# tmp393,
	je	.L90	#,
	cmp	rbx, 3	# tmp393,
	je	.L91	#,
	cmp	rbx, 4	# tmp393,
	je	.L92	#,
	cmp	rbx, 5	# tmp393,
	je	.L93	#,
	cmp	rbx, 6	# tmp393,
	je	.L94	#,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vmovups	ymm0, YMMWORD PTR [rdx]	# tmp456, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	mov	r12d, 32	# ivtmp.54,
	vfmadd213ps	ymm0, ymm5, YMMWORD PTR [rax]	# tmp456, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR [rax], ymm0	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp456
.L94:
	vmovups	ymm3, YMMWORD PTR [rdx+r12]	# tmp459, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm3, ymm5, YMMWORD PTR [rax+r12]	# tmp459, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR [rax+r12], ymm3	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp459
	add	r12, 32	# ivtmp.54,
.L93:
	vmovups	ymm2, YMMWORD PTR [rdx+r12]	# tmp462, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm2, ymm5, YMMWORD PTR [rax+r12]	# tmp462, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR [rax+r12], ymm2	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp462
	add	r12, 32	# ivtmp.54,
.L92:
	vmovups	ymm7, YMMWORD PTR [rdx+r12]	# tmp465, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm7, ymm5, YMMWORD PTR [rax+r12]	# tmp465, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR [rax+r12], ymm7	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp465
	add	r12, 32	# ivtmp.54,
.L91:
	vmovups	ymm4, YMMWORD PTR [rdx+r12]	# tmp468, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm4, ymm5, YMMWORD PTR [rax+r12]	# tmp468, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR [rax+r12], ymm4	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp468
	add	r12, 32	# ivtmp.54,
.L90:
	vmovups	ymm8, YMMWORD PTR [rdx+r12]	# tmp471, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm8, ymm5, YMMWORD PTR [rax+r12]	# tmp471, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR [rax+r12], ymm8	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp471
	add	r12, 32	# ivtmp.54,
.L89:
	vmovups	ymm9, YMMWORD PTR [rdx+r12]	# tmp474, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm9, ymm5, YMMWORD PTR [rax+r12]	# tmp474, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR [rax+r12], ymm9	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp474
	add	r12, 32	# ivtmp.54,
	cmp	r14, r12	# _103, ivtmp.54
	je	.L122	#,
.L15:
	vmovups	ymm10, YMMWORD PTR [rdx+r12]	# tmp271, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm10, ymm5, YMMWORD PTR [rax+r12]	# tmp271, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR [rax+r12], ymm10	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp271
	vmovups	ymm11, YMMWORD PTR 32[rdx+r12]	# tmp398, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm11, ymm5, YMMWORD PTR 32[r12+rax]	# tmp398, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR 32[r12+rax], ymm11	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp398
	vmovups	ymm12, YMMWORD PTR 64[rdx+r12]	# tmp402, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm12, ymm5, YMMWORD PTR 64[r12+rax]	# tmp402, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR 64[r12+rax], ymm12	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp402
	vmovups	ymm6, YMMWORD PTR 96[rdx+r12]	# tmp406, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm6, ymm5, YMMWORD PTR 96[r12+rax]	# tmp406, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR 96[r12+rax], ymm6	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp406
	vmovups	ymm13, YMMWORD PTR 128[rdx+r12]	# tmp410, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm13, ymm5, YMMWORD PTR 128[r12+rax]	# tmp410, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR 128[r12+rax], ymm13	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp410
	vmovups	ymm14, YMMWORD PTR 160[rdx+r12]	# tmp414, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm14, ymm5, YMMWORD PTR 160[r12+rax]	# tmp414, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR 160[r12+rax], ymm14	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp414
	vmovups	ymm15, YMMWORD PTR 192[rdx+r12]	# tmp418, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	vfmadd213ps	ymm15, ymm5, YMMWORD PTR 192[r12+rax]	# tmp418, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR 192[r12+rax], ymm15	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp418
	vmovups	ymm0, YMMWORD PTR 224[rdx+r12]	# tmp422, MEM <const vector(8) float> [(const float *)vectp.19_206 + ivtmp.54_268 * 1]
	add	r12, 256	# ivtmp.54,
	vfmadd213ps	ymm0, ymm5, YMMWORD PTR -32[r12+rax]	# tmp422, _211, MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1]
	vmovups	YMMWORD PTR -32[r12+rax], ymm0	# MEM <vector(8) float> [(float *)_272 + ivtmp.54_268 * 1], tmp422
	cmp	r14, r12	# _103, ivtmp.54
	jne	.L15	#,
.L122:
	test	r8b, 7	# N,
	je	.L16	#,
	mov	r9, r8	# niters.25, N
	mov	rcx, r8	# tmp.28, N
	and	r9d, 7	# niters.25,
	and	rcx, -8	# tmp.28,
	lea	rbx, -1[r9]	# _240,
	cmp	rbx, 2	# _240,
	jbe	.L17	#,
.L14:
	mov	r12, QWORD PTR -168[rbp]	# c, %sfp
	lea	rbx, [rcx+r11]	# _247,
	vbroadcastss	xmm5, xmm1	# _258, aik
	lea	rbx, [r12+rbx*4]	# vectp.30,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	lea	r12, [rdi+rcx]	# tmp279,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vmovups	xmm3, XMMWORD PTR [rbx]	# tmp609, MEM <vector(4) float> [(float *)vectp.30_246]
	vfmadd132ps	xmm5, xmm3, XMMWORD PTR 0[r13+r12*4]	# tmp278, tmp609, MEM <const vector(4) float> [(const float *)vectp.33_252]
	vmovups	XMMWORD PTR [rbx], xmm5	# MEM <vector(4) float> [(float *)vectp.30_246], tmp278
	test	r9b, 3	# niters.25,
	je	.L16	#,
	and	r9, -4	# niters_vector_mult_vf.27_244,
	add	rcx, r9	# tmp.28, niters_vector_mult_vf.27_244
.L17:
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	mov	r12, QWORD PTR -168[rbp]	# c, %sfp
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	lea	rbx, [rdi+rcx]	# tmp288,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	lea	r9, [rcx+r11]	# _8,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vmovss	xmm2, DWORD PTR 0[r13+rbx*4]	# tmp287, *_26
	vfmadd213ss	xmm2, xmm1, DWORD PTR [r12+r9*4]	# tmp287, aik, *_24
	vmovss	DWORD PTR [r12+r9*4], xmm2	# *_24, tmp287
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	lea	r9, 1[rcx]	# j,
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	cmp	r9, r8	# j, N
	jnb	.L16	#,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	lea	rbx, [r9+r11]	# _97,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	add	r9, rdi	# tmp292, ivtmp.64
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	add	rcx, 2	# j,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vmovss	xmm7, DWORD PTR 0[r13+r9*4]	# tmp291, *_32
	vfmadd213ss	xmm7, xmm1, DWORD PTR [r12+rbx*4]	# tmp291, aik, *_46
	vmovss	DWORD PTR [r12+rbx*4], xmm7	# *_46, tmp291
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	cmp	rcx, r8	# j, N
	jnb	.L16	#,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	lea	r9, [rcx+r11]	# _225,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	add	rcx, rdi	# tmp296, ivtmp.64
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vmovss	xmm4, DWORD PTR [r12+r9*4]	# tmp615, *_227
	vfmadd132ss	xmm1, xmm4, DWORD PTR 0[r13+rcx*4]	# tmp295, tmp615, *_231
	vmovss	DWORD PTR [r12+r9*4], xmm1	# *_227, tmp295
.L16:
# src/matmul.c:74:         for (uint64_t k = 0; k < K; k++) {
	add	rsi, 4	# ivtmp.62,
	cmp	rsi, QWORD PTR -184[rbp]	# ivtmp.62, %sfp
	je	.L126	#,
	sub	r10, r15	# ivtmp.65, _292
# src/matmul.c:75:             const float aik = a[i * K + k];   
	vmovss	xmm1, DWORD PTR [rsi]	# aik, MEM[(const float *)_237]
# src/matmul.c:74:         for (uint64_t k = 0; k < K; k++) {
	add	rdx, r15	# ivtmp.63, _292
	add	rdi, r8	# ivtmp.64, N
	cmp	r10, 24	# ivtmp.65,
	ja	.L134	#,
.L123:
	mov	r12, QWORD PTR -192[rbp]	# ivtmp.73, %sfp
.L13:
	mov	rbx, r12	# tmp383, ivtmp.73
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	mov	r9, rdx	# ivtmp.48, ivtmp.63
	mov	rcx, rax	# ivtmp.47, ivtmp.73
	sub	rbx, rax	# tmp383, ivtmp.73
	sub	rbx, 4	# tmp384,
	shr	rbx, 2	# tmp382,
	inc	rbx	# tmp385
	and	ebx, 7	# tmp386,
	je	.L19	#,
	cmp	rbx, 1	# tmp386,
	je	.L95	#,
	cmp	rbx, 2	# tmp386,
	je	.L96	#,
	cmp	rbx, 3	# tmp386,
	je	.L97	#,
	cmp	rbx, 4	# tmp386,
	je	.L98	#,
	cmp	rbx, 5	# tmp386,
	je	.L99	#,
	cmp	rbx, 6	# tmp386,
	je	.L100	#,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vmovss	xmm8, DWORD PTR [rdx]	# tmp447, MEM[(const float *)_239]
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	lea	rcx, 4[rax]	# ivtmp.47,
	lea	r9, 4[rdx]	# ivtmp.48,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vfmadd213ss	xmm8, xmm1, DWORD PTR [rax]	# tmp447, aik, MEM[(float *)_198]
	vmovss	DWORD PTR [rax], xmm8	# MEM[(float *)_198], tmp447
.L100:
	vmovss	xmm9, DWORD PTR [r9]	# tmp448, MEM[(const float *)_239]
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	add	rcx, 4	# ivtmp.47,
	add	r9, 4	# ivtmp.48,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vfmadd213ss	xmm9, xmm1, DWORD PTR -4[rcx]	# tmp448, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -4[rcx], xmm9	# MEM[(float *)_198], tmp448
.L99:
	vmovss	xmm10, DWORD PTR [r9]	# tmp449, MEM[(const float *)_239]
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	add	rcx, 4	# ivtmp.47,
	add	r9, 4	# ivtmp.48,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vfmadd213ss	xmm10, xmm1, DWORD PTR -4[rcx]	# tmp449, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -4[rcx], xmm10	# MEM[(float *)_198], tmp449
.L98:
	vmovss	xmm11, DWORD PTR [r9]	# tmp450, MEM[(const float *)_239]
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	add	rcx, 4	# ivtmp.47,
	add	r9, 4	# ivtmp.48,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vfmadd213ss	xmm11, xmm1, DWORD PTR -4[rcx]	# tmp450, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -4[rcx], xmm11	# MEM[(float *)_198], tmp450
.L97:
	vmovss	xmm12, DWORD PTR [r9]	# tmp451, MEM[(const float *)_239]
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	add	rcx, 4	# ivtmp.47,
	add	r9, 4	# ivtmp.48,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vfmadd213ss	xmm12, xmm1, DWORD PTR -4[rcx]	# tmp451, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -4[rcx], xmm12	# MEM[(float *)_198], tmp451
.L96:
	vmovss	xmm6, DWORD PTR [r9]	# tmp452, MEM[(const float *)_239]
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	add	rcx, 4	# ivtmp.47,
	add	r9, 4	# ivtmp.48,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vfmadd213ss	xmm6, xmm1, DWORD PTR -4[rcx]	# tmp452, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -4[rcx], xmm6	# MEM[(float *)_198], tmp452
.L95:
	vmovss	xmm13, DWORD PTR [r9]	# tmp453, MEM[(const float *)_239]
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	add	rcx, 4	# ivtmp.47,
	add	r9, 4	# ivtmp.48,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vfmadd213ss	xmm13, xmm1, DWORD PTR -4[rcx]	# tmp453, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -4[rcx], xmm13	# MEM[(float *)_198], tmp453
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	cmp	rcx, r12	# ivtmp.47, ivtmp.73
	je	.L121	#,
.L19:
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vmovss	xmm14, DWORD PTR [r9]	# tmp297, MEM[(const float *)_239]
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	add	rcx, 32	# ivtmp.47,
	add	r9, 32	# ivtmp.48,
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	vfmadd213ss	xmm14, xmm1, DWORD PTR -32[rcx]	# tmp297, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -32[rcx], xmm14	# MEM[(float *)_198], tmp297
	vmovss	xmm15, DWORD PTR -28[r9]	# tmp425, MEM[(const float *)_239]
	vfmadd213ss	xmm15, xmm1, DWORD PTR -28[rcx]	# tmp425, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -28[rcx], xmm15	# MEM[(float *)_198], tmp425
	vmovss	xmm0, DWORD PTR -24[r9]	# tmp428, MEM[(const float *)_239]
	vfmadd213ss	xmm0, xmm1, DWORD PTR -24[rcx]	# tmp428, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -24[rcx], xmm0	# MEM[(float *)_198], tmp428
	vmovss	xmm5, DWORD PTR -20[r9]	# tmp431, MEM[(const float *)_239]
	vfmadd213ss	xmm5, xmm1, DWORD PTR -20[rcx]	# tmp431, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -20[rcx], xmm5	# MEM[(float *)_198], tmp431
	vmovss	xmm3, DWORD PTR -16[r9]	# tmp434, MEM[(const float *)_239]
	vfmadd213ss	xmm3, xmm1, DWORD PTR -16[rcx]	# tmp434, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -16[rcx], xmm3	# MEM[(float *)_198], tmp434
	vmovss	xmm2, DWORD PTR -12[r9]	# tmp437, MEM[(const float *)_239]
	vfmadd213ss	xmm2, xmm1, DWORD PTR -12[rcx]	# tmp437, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -12[rcx], xmm2	# MEM[(float *)_198], tmp437
	vmovss	xmm7, DWORD PTR -8[r9]	# tmp440, MEM[(const float *)_239]
	vfmadd213ss	xmm7, xmm1, DWORD PTR -8[rcx]	# tmp440, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -8[rcx], xmm7	# MEM[(float *)_198], tmp440
	vmovss	xmm4, DWORD PTR -4[r9]	# tmp443, MEM[(const float *)_239]
	vfmadd213ss	xmm4, xmm1, DWORD PTR -4[rcx]	# tmp443, aik, MEM[(float *)_198]
	vmovss	DWORD PTR -4[rcx], xmm4	# MEM[(float *)_198], tmp443
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	cmp	rcx, r12	# ivtmp.47, ivtmp.73
	jne	.L19	#,
.L121:
# src/matmul.c:74:         for (uint64_t k = 0; k < K; k++) {
	add	rsi, 4	# ivtmp.62,
	add	rdx, r15	# ivtmp.63, _292
	add	rdi, r8	# ivtmp.64, N
	sub	r10, r15	# ivtmp.65, _292
	cmp	rsi, QWORD PTR -184[rbp]	# ivtmp.62, %sfp
	jne	.L22	#,
	mov	r9, QWORD PTR -208[rbp]	# i, %sfp
	mov	rcx, QWORD PTR -216[rbp]	# K, %sfp
	mov	rbx, QWORD PTR -224[rbp]	# ivtmp.79, %sfp
.L12:
# src/matmul.c:73:     for (uint64_t i = 0; i < M; i++) {
	inc	r9	# i
	mov	rax, r12	# ivtmp.73, ivtmp.73
	add	r11, r8	# ivtmp.74, N
	jmp	.L11	#
.L126:
	mov	r9, QWORD PTR -208[rbp]	# i, %sfp
	mov	rcx, QWORD PTR -216[rbp]	# K, %sfp
	mov	rbx, QWORD PTR -224[rbp]	# ivtmp.79, %sfp
	mov	r12, QWORD PTR -192[rbp]	# ivtmp.73, %sfp
	jmp	.L12	#
.L35:
# src/matmul.c:74:         for (uint64_t k = 0; k < K; k++) {
	mov	r9, r8	# niters.25, N
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	xor	ecx, ecx	# tmp.28
	jmp	.L14	#
.L23:
# src/matmul.c:14:     clock_gettime(CLOCK_MONOTONIC, &ts);
	mov	r13, QWORD PTR -304[rbp]	# tmp353, %sfp
	mov	rbx, QWORD PTR -328[rbp]	# argv, %sfp
	mov	QWORD PTR -168[rbp], r8	# %sfp, N
	mov	QWORD PTR -184[rbp], r9	# %sfp, i
	mov	QWORD PTR -176[rbp], rcx	# %sfp, K
	mov	edi, 1	#,
	vzeroupper
	mov	rsi, r13	#, tmp353
	call	clock_gettime@PLT	#
	mov	rsi, r13	#, tmp353
	mov	edi, 1	#,
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	r14, QWORD PTR -160[rbp]	# _116, MEM[(struct timespec *)_28].tv_sec
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	r12, QWORD PTR -152[rbp]	# _118, MEM[(struct timespec *)_28].tv_nsec
# src/matmul.c:14:     clock_gettime(CLOCK_MONOTONIC, &ts);
	call	clock_gettime@PLT	#
# src/matmul.c:86:     if (matrix_store_bin(argv[3], &C) != 0) {
	mov	rdi, QWORD PTR 24[rbx]	# MEM[(char * *)argv_52(D) + 24B], MEM[(char * *)argv_52(D) + 24B]
	mov	rsi, QWORD PTR -232[rbp]	#, %sfp
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	r13, QWORD PTR -160[rbp]	# _110, MEM[(struct timespec *)_28].tv_sec
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	r15, QWORD PTR -152[rbp]	# _112, MEM[(struct timespec *)_28].tv_nsec
# src/matmul.c:86:     if (matrix_store_bin(argv[3], &C) != 0) {
	call	matrix_store_bin@PLT	#
# src/matmul.c:86:     if (matrix_store_bin(argv[3], &C) != 0) {
	mov	rdi, QWORD PTR -168[rbp]	# N, %sfp
	test	eax, eax	# <retval>
	mov	r11, QWORD PTR -176[rbp]	# K, %sfp
	mov	r8, QWORD PTR -184[rbp]	# i, %sfp
# src/matmul.c:86:     if (matrix_store_bin(argv[3], &C) != 0) {
	mov	ebx, eax	# <retval>, <retval>
# src/matmul.c:86:     if (matrix_store_bin(argv[3], &C) != 0) {
	jne	.L135	#,
	vxorps	xmm3, xmm3, xmm3	# tmp481
# src/matmul.c:14:     clock_gettime(CLOCK_MONOTONIC, &ts);
	mov	rsi, QWORD PTR -304[rbp]	#, %sfp
	mov	QWORD PTR -184[rbp], rdi	# %sfp, N
	mov	edi, 1	#,
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	vcvtsi2sd	xmm1, xmm3, r14	# tmp483, tmp481, _116
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	vcvtsi2sd	xmm2, xmm3, r12	# tmp482, tmp481, _118
	vfmadd132sd	xmm2, xmm1, QWORD PTR .LC5[rip]	# _119, _117,
	mov	QWORD PTR -176[rbp], r11	# %sfp, K
	mov	QWORD PTR -168[rbp], r8	# %sfp, i
	vmovq	r14, xmm2	# _160, _119
# src/matmul.c:14:     clock_gettime(CLOCK_MONOTONIC, &ts);
	call	clock_gettime@PLT	#
	vmovsd	xmm11, QWORD PTR .LC5[rip]	# tmp307,
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	vxorps	xmm6, xmm6, xmm6	# tmp481
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	vcvtsi2sd	xmm4, xmm6, QWORD PTR -152[rbp]	# tmp485, tmp481, MEM[(struct timespec *)_28].tv_nsec
	vcvtsi2sd	xmm8, xmm6, QWORD PTR -296[rbp]	# tmp486, tmp481, %sfp
	vaddsd	xmm9, xmm4, xmm8	# _162, _125, _101
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	vcvtsi2sd	xmm7, xmm6, QWORD PTR -160[rbp]	# tmp484, tmp481, MEM[(struct timespec *)_28].tv_sec
	vcvtsi2sd	xmm10, xmm6, QWORD PTR -288[rbp]	# tmp487, tmp481, %sfp
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	vcvtsi2sd	xmm12, xmm6, QWORD PTR -256[rbp]	# tmp488, tmp481, %sfp
	vcvtsi2sd	xmm13, xmm6, r15	# tmp489, tmp481, _112
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	vcvtsi2sd	xmm14, xmm6, QWORD PTR -248[rbp]	# tmp490, tmp481, %sfp
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	vcvtsi2sd	xmm1, xmm6, QWORD PTR -320[rbp]	# tmp492, tmp481, %sfp
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	vcvtsi2sd	xmm2, xmm6, QWORD PTR -312[rbp]	# tmp493, tmp481, %sfp
	vcvtsi2sd	xmm5, xmm6, r13	# tmp491, tmp481, _110
# src/matmul.c:100:         : 0.0;
	vxorpd	xmm4, xmm4, xmm4	# tmp327
	vfnmadd132sd	xmm12, xmm7, xmm11	# _149, _123, tmp307
	vfmadd132sd	xmm9, xmm10, xmm11	# _179, _99, tmp307
# src/matmul.c:97:     const double tempo_comp = t_comp_fim - t_comp_inicio;
	vmovq	xmm7, r14	# _160, _160
# src/matmul.c:95:     const double tempo_io   = (t_io_leitura_fim - t_io_inicio)
	vfmadd132sd	xmm13, xmm14, xmm11	# tmp316, _93, tmp307
# src/matmul.c:97:     const double tempo_comp = t_comp_fim - t_comp_inicio;
	vfmadd132sd	xmm1, xmm2, xmm11	# tmp323, _105, tmp307
# src/matmul.c:95:     const double tempo_io   = (t_io_leitura_fim - t_io_inicio)
	vsubsd	xmm0, xmm9, xmm5	# _171, _179, _111
	vsubsd	xmm15, xmm12, xmm13	# _178, _149, tmp316
# src/matmul.c:97:     const double tempo_comp = t_comp_fim - t_comp_inicio;
	vsubsd	xmm1, xmm7, xmm1	# tempo_comp, _160, tmp323
# src/matmul.c:95:     const double tempo_io   = (t_io_leitura_fim - t_io_inicio)
	vaddsd	xmm3, xmm15, xmm0	# tempo_io, _178, _171
# src/matmul.c:100:         : 0.0;
	vcomisd	xmm1, xmm4	# tempo_comp, tmp327
	jbe	.L120	#,
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	mov	r9, QWORD PTR -168[rbp]	# i, %sfp
	mov	r10, QWORD PTR -176[rbp]	# K, %sfp
	mov	rdx, QWORD PTR -184[rbp]	# N, %sfp
	test	r9, r9	# i
	vcvtsi2sd	xmm9, xmm6, r9	# tmp494, tmp481, i
	jns	.L29	#,
	mov	rax, r9	# tmp330, i
	and	r9d, 1	# tmp331,
	shr	rax	# tmp330
	or	rax, r9	# tmp444, tmp331
	vcvtsi2sd	xmm8, xmm6, rax	# tmp495, tmp481, tmp444
	vaddsd	xmm9, xmm8, xmm8	# _33, tmp329, tmp329
.L29:
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	vcvtsi2sd	xmm11, xmm6, r10	# tmp496, tmp481, K
	test	r10, r10	# K
	jns	.L31	#,
	mov	rcx, r10	# tmp334, K
	and	r10d, 1	# tmp335,
	shr	rcx	# tmp334
	or	rcx, r10	# tmp445, tmp335
	vcvtsi2sd	xmm10, xmm6, rcx	# tmp497, tmp481, tmp445
	vaddsd	xmm11, xmm10, xmm10	# _34, tmp333, tmp333
.L31:
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	vmulsd	xmm12, xmm9, xmm11	# _13, _33, _34
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	test	rdx, rdx	# N
	js	.L32	#,
	vcvtsi2sd	xmm13, xmm6, rdx	# tmp498, tmp481, N
.L33:
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	vmulsd	xmm14, xmm13, QWORD PTR .LC6[rip]	# _14, _36,
	vmulsd	xmm15, xmm12, xmm14	# _38, _13, _14
# src/matmul.c:98:     const double gflops = tempo_comp > 0.0
	vdivsd	xmm2, xmm15, xmm1	# gflops, _38, tempo_comp
.L26:
# /usr/include/x86_64-linux-gnu/bits/stdio2.h:118:   return __printf_chk (__USE_FORTIFY_LEVEL - 1, __fmt, __va_arg_pack ());
	vmovapd	xmm0, xmm3	#, tempo_io
	lea	rsi, .LC7[rip]	#,
	mov	edi, 2	#,
	mov	eax, 3	#,
	call	__printf_chk@PLT	#
# src/matmul.c:105:     matrix_free(&A);
	mov	rdi, QWORD PTR -240[rbp]	#, %sfp
	call	matrix_free@PLT	#
# src/matmul.c:106:     matrix_free(&B);
	mov	rdi, QWORD PTR -280[rbp]	#, %sfp
	call	matrix_free@PLT	#
# src/matmul.c:107:     matrix_free(&C);
	mov	rdi, QWORD PTR -232[rbp]	#, %sfp
	call	matrix_free@PLT	#
# src/matmul.c:108:     return 0;
	jmp	.L1	#
.L133:
	lea	r12, [rax+r15]	# ivtmp.73,
	add	rbx, rcx	# ivtmp.79, K
	jmp	.L12	#
.L135:
# src/matmul.c:87:         matrix_free(&A);
	mov	rdi, QWORD PTR -240[rbp]	#, %sfp
	call	matrix_free@PLT	#
# src/matmul.c:88:         matrix_free(&B);
	mov	rdi, QWORD PTR -280[rbp]	#, %sfp
	call	matrix_free@PLT	#
# src/matmul.c:89:         matrix_free(&C);
	mov	rdi, QWORD PTR -232[rbp]	#, %sfp
	call	matrix_free@PLT	#
# src/matmul.c:90:         return 1;
	jmp	.L3	#
.L120:
# src/matmul.c:98:     const double gflops = tempo_comp > 0.0
	vxorpd	xmm2, xmm2, xmm2	# gflops
	jmp	.L26	#
.L32:
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	mov	rsi, rdx	# tmp339, N
	and	edx, 1	# tmp340,
	shr	rsi	# tmp339
	or	rsi, rdx	# tmp446, tmp340
	vcvtsi2sd	xmm6, xmm6, rsi	# tmp499, tmp481, tmp446
	vaddsd	xmm13, xmm6, xmm6	# _36, tmp338, tmp338
	jmp	.L33	#
.L8:
# /usr/include/x86_64-linux-gnu/bits/stdio2.h:111:   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
	mov	rcx, QWORD PTR -200[rbp]	#, %sfp
	mov	rdi, QWORD PTR stderr[rip]	#, stderr
	lea	rdx, .LC3[rip]	#,
	mov	esi, 2	#,
	xor	eax, eax	#
	call	__fprintf_chk@PLT	#
# src/matmul.c:55:         matrix_free(&A);
	mov	rdi, QWORD PTR -240[rbp]	#, %sfp
	call	matrix_free@PLT	#
# src/matmul.c:56:         matrix_free(&B);
	mov	rdi, QWORD PTR -280[rbp]	#, %sfp
	call	matrix_free@PLT	#
# src/matmul.c:57:         return 1;
	jmp	.L3	#
.L131:
# src/matmul.c:109: }
	call	__stack_chk_fail@PLT	#
	.cfi_endproc
.LFE23:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC5:
	.long	-400107883
	.long	1041313291
	.align 8
.LC6:
	.long	-400107883
	.long	1042361867
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
