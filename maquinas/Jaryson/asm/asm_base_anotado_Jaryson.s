	.file	"matmul.c"
	.intel_syntax noprefix
# GNU C23 (Ubuntu 15.2.0-16ubuntu1) version 15.2.0 (x86_64-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.3.0, MPFR version 4.2.2, MPC version 1.3.1, isl version isl-0.27-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -masm=intel -mtune=generic -march=x86-64 -O0 -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection -fzero-init-padding-bits=all
	.text
	.type	obter_tempo_segundos, @function
obter_tempo_segundos:
.LFB0:
	.cfi_startproc
	push	rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp	#,
	.cfi_def_cfa_register 6
	sub	rsp, 32	#,
# src/matmul.c:12: {
	mov	rax, QWORD PTR fs:40	# tmp105, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR -8[rbp], rax	# D.3593, tmp105
	xor	eax, eax	# tmp105
# src/matmul.c:14:     clock_gettime(CLOCK_MONOTONIC, &ts);
	lea	rax, -32[rbp]	# tmp106,
	mov	rsi, rax	#, tmp106
	mov	edi, 1	#,
	call	clock_gettime@PLT	#
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	rax, QWORD PTR -32[rbp]	# _1, ts.tv_sec
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	pxor	xmm1, xmm1	# _2
	cvtsi2sd	xmm1, rax	# _2, _1
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	mov	rax, QWORD PTR -24[rbp]	# _3, ts.tv_nsec
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	pxor	xmm2, xmm2	# _4
	cvtsi2sd	xmm2, rax	# _4, _3
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	movsd	xmm0, QWORD PTR .LC0[rip]	# tmp107,
	mulsd	xmm0, xmm2	# _5, _4
# src/matmul.c:15:     return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
	addsd	xmm0, xmm1	# _8, _2
# src/matmul.c:16: }
	mov	rax, QWORD PTR -8[rbp]	# tmp109, D.3593
	sub	rax, QWORD PTR fs:40	# tmp109, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L3	#,
	call	__stack_chk_fail@PLT	#
.L3:
	leave	
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE0:
	.size	obter_tempo_segundos, .-obter_tempo_segundos
	.section	.rodata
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
	.text
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64	
	push	rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp	#,
	.cfi_def_cfa_register 6
	sub	rsp, 288	#,
	mov	DWORD PTR -276[rbp], edi	# argc, argc
	mov	QWORD PTR -288[rbp], rsi	# argv, argv
# src/matmul.c:19: {
	mov	rax, QWORD PTR fs:40	# tmp148, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR -8[rbp], rax	# D.3595, tmp148
	xor	eax, eax	# tmp148
# src/matmul.c:20:     if (argc != 4) {
	cmp	DWORD PTR -276[rbp], 4	# argc,
	je	.L5	#,
# src/matmul.c:21:         fprintf(stderr, "Uso: %s <matrizA.bin> <matrizB.bin> <resultado.bin>\n", argv[0]);
	mov	rax, QWORD PTR -288[rbp]	# tmp149, argv
	mov	rdx, QWORD PTR [rax]	# _1, *argv_64(D)
	mov	rax, QWORD PTR stderr[rip]	# stderr.0_2, stderr
	lea	rcx, .LC1[rip]	# tmp150,
	mov	rsi, rcx	#, tmp150
	mov	rdi, rax	#, stderr.0_2
	mov	eax, 0	#,
	call	fprintf@PLT	#
# src/matmul.c:22:         return 1;
	mov	eax, 1	# _54,
	jmp	.L29	#
.L5:
# src/matmul.c:25:     double t_io_inicio = obter_tempo_segundos();
	call	obter_tempo_segundos	#
	movq	rax, xmm0	# tmp151,
	mov	QWORD PTR -224[rbp], rax	# t_io_inicio, tmp151
# src/matmul.c:28:     if (matrix_load_bin(argv[1], &A) != 0)
	mov	rax, QWORD PTR -288[rbp]	# tmp152, argv
	add	rax, 8	# _3,
# src/matmul.c:28:     if (matrix_load_bin(argv[1], &A) != 0)
	mov	rax, QWORD PTR [rax]	# _4, *_3
	lea	rdx, -96[rbp]	# tmp153,
	mov	rsi, rdx	#, tmp153
	mov	rdi, rax	#, _4
	call	matrix_load_bin@PLT	#
# src/matmul.c:28:     if (matrix_load_bin(argv[1], &A) != 0)
	test	eax, eax	# _5
	je	.L7	#,
# src/matmul.c:29:         return 1;
	mov	eax, 1	# _54,
	jmp	.L29	#
.L7:
# src/matmul.c:30:     if (matrix_load_bin(argv[2], &B) != 0) {
	mov	rax, QWORD PTR -288[rbp]	# tmp154, argv
	add	rax, 16	# _6,
# src/matmul.c:30:     if (matrix_load_bin(argv[2], &B) != 0) {
	mov	rax, QWORD PTR [rax]	# _7, *_6
	lea	rdx, -64[rbp]	# tmp155,
	mov	rsi, rdx	#, tmp155
	mov	rdi, rax	#, _7
	call	matrix_load_bin@PLT	#
# src/matmul.c:30:     if (matrix_load_bin(argv[2], &B) != 0) {
	test	eax, eax	# _8
	je	.L8	#,
# src/matmul.c:31:         matrix_free(&A);
	lea	rax, -96[rbp]	# tmp156,
	mov	rdi, rax	#, tmp156
	call	matrix_free@PLT	#
# src/matmul.c:32:         return 1;
	mov	eax, 1	# _54,
	jmp	.L29	#
.L8:
# src/matmul.c:35:     double t_io_leitura_fim = obter_tempo_segundos();
	call	obter_tempo_segundos	#
	movq	rax, xmm0	# tmp157,
	mov	QWORD PTR -216[rbp], rax	# t_io_leitura_fim, tmp157
# src/matmul.c:36:     const uint64_t M = A.rows;
	mov	rax, QWORD PTR -96[rbp]	# tmp158, A.rows
	mov	QWORD PTR -208[rbp], rax	# M, tmp158
# src/matmul.c:37:     const uint64_t K = A.cols;
	mov	rax, QWORD PTR -88[rbp]	# tmp159, A.cols
	mov	QWORD PTR -200[rbp], rax	# K, tmp159
# src/matmul.c:38:     const uint64_t N = B.cols;
	mov	rax, QWORD PTR -56[rbp]	# tmp160, B.cols
	mov	QWORD PTR -192[rbp], rax	# N, tmp160
# src/matmul.c:40:     if (B.rows != K) {
	mov	rax, QWORD PTR -64[rbp]	# _9, B.rows
# src/matmul.c:40:     if (B.rows != K) {
	cmp	QWORD PTR -200[rbp], rax	# K, _9
	je	.L9	#,
# src/matmul.c:43:                 (unsigned long long)B.rows, (unsigned long long)N);
	mov	rdi, QWORD PTR -64[rbp]	# _10, B.rows
# src/matmul.c:41:         fprintf(stderr, "matmul: dimensões incompatíveis: A é %llux%llu, B é %llux%llu\n",
	mov	rax, QWORD PTR stderr[rip]	# stderr.1_11, stderr
	mov	r8, QWORD PTR -192[rbp]	# tmp161, N
	mov	rcx, QWORD PTR -200[rbp]	# tmp162, K
	mov	rdx, QWORD PTR -208[rbp]	# tmp163, M
	lea	rsi, .LC2[rip]	# tmp164,
	mov	r9, r8	#, tmp161
	mov	r8, rdi	#, _10
	mov	rdi, rax	#, stderr.1_11
	mov	eax, 0	#,
	call	fprintf@PLT	#
# src/matmul.c:44:         matrix_free(&A);
	lea	rax, -96[rbp]	# tmp165,
	mov	rdi, rax	#, tmp165
	call	matrix_free@PLT	#
# src/matmul.c:45:         matrix_free(&B);
	lea	rax, -64[rbp]	# tmp166,
	mov	rdi, rax	#, tmp166
	call	matrix_free@PLT	#
# src/matmul.c:46:         return 1;
	mov	eax, 1	# _54,
	jmp	.L29	#
.L9:
# src/matmul.c:49:     C.rows = M;
	mov	rax, QWORD PTR -208[rbp]	# tmp167, M
	mov	QWORD PTR -32[rbp], rax	# C.rows, tmp167
# src/matmul.c:50:     C.cols = N;
	mov	rax, QWORD PTR -192[rbp]	# tmp168, N
	mov	QWORD PTR -24[rbp], rax	# C.cols, tmp168
# src/matmul.c:51:     C.data = matrix_alloc_aligned(M, N);
	mov	rdx, QWORD PTR -192[rbp]	# tmp169, N
	mov	rax, QWORD PTR -208[rbp]	# tmp170, M
	mov	rsi, rdx	#, tmp169
	mov	rdi, rax	#, tmp170
	call	matrix_alloc_aligned@PLT	#
# src/matmul.c:51:     C.data = matrix_alloc_aligned(M, N);
	mov	QWORD PTR -16[rbp], rax	# C.data, _12
# src/matmul.c:52:     if (C.data == NULL) {
	mov	rax, QWORD PTR -16[rbp]	# _13, C.data
# src/matmul.c:52:     if (C.data == NULL) {
	test	rax, rax	# _13
	jne	.L10	#,
# src/matmul.c:53:         fprintf(stderr, "matmul: falha de alocação de C (%llu x %llu)\n",
	mov	rax, QWORD PTR stderr[rip]	# stderr.2_14, stderr
	mov	rcx, QWORD PTR -192[rbp]	# tmp171, N
	mov	rdx, QWORD PTR -208[rbp]	# tmp172, M
	lea	rsi, .LC3[rip]	# tmp173,
	mov	rdi, rax	#, stderr.2_14
	mov	eax, 0	#,
	call	fprintf@PLT	#
# src/matmul.c:55:         matrix_free(&A);
	lea	rax, -96[rbp]	# tmp174,
	mov	rdi, rax	#, tmp174
	call	matrix_free@PLT	#
# src/matmul.c:56:         matrix_free(&B);
	lea	rax, -64[rbp]	# tmp175,
	mov	rdi, rax	#, tmp175
	call	matrix_free@PLT	#
# src/matmul.c:57:         return 1;
	mov	eax, 1	# _54,
	jmp	.L29	#
.L10:
# src/matmul.c:59:     for (uint64_t i = 0; i < M * N; i++)
	mov	QWORD PTR -264[rbp], 0	# i,
# src/matmul.c:59:     for (uint64_t i = 0; i < M * N; i++)
	jmp	.L11	#
.L12:
# src/matmul.c:60:         C.data[i] = 0.0f;
	mov	rax, QWORD PTR -16[rbp]	# _15, C.data
# src/matmul.c:60:         C.data[i] = 0.0f;
	mov	rdx, QWORD PTR -264[rbp]	# tmp176, i
	sal	rdx, 2	# _16,
	add	rax, rdx	# _17, _16
# src/matmul.c:60:         C.data[i] = 0.0f;
	pxor	xmm0, xmm0	# tmp177
	movss	DWORD PTR [rax], xmm0	# *_17, tmp177
# src/matmul.c:59:     for (uint64_t i = 0; i < M * N; i++)
	add	QWORD PTR -264[rbp], 1	# i,
.L11:
# src/matmul.c:59:     for (uint64_t i = 0; i < M * N; i++)
	mov	rax, QWORD PTR -208[rbp]	# tmp178, M
	imul	rax, QWORD PTR -192[rbp]	# _18, N
# src/matmul.c:59:     for (uint64_t i = 0; i < M * N; i++)
	cmp	QWORD PTR -264[rbp], rax	# i, _18
	jb	.L12	#,
# src/matmul.c:62:     const float *restrict a = A.data;
	mov	rax, QWORD PTR -80[rbp]	# tmp179, A.data
	mov	QWORD PTR -184[rbp], rax	# a, tmp179
# src/matmul.c:63:     const float *restrict b = B.data;
	mov	rax, QWORD PTR -48[rbp]	# tmp180, B.data
	mov	QWORD PTR -176[rbp], rax	# b, tmp180
# src/matmul.c:64:     float       *restrict c = C.data;
	mov	rax, QWORD PTR -16[rbp]	# tmp181, C.data
	mov	QWORD PTR -168[rbp], rax	# c, tmp181
# src/matmul.c:71:     double t_comp_inicio = obter_tempo_segundos();
	call	obter_tempo_segundos	#
	movq	rax, xmm0	# tmp182,
	mov	QWORD PTR -160[rbp], rax	# t_comp_inicio, tmp182
# src/matmul.c:73:     for (uint64_t i = 0; i < M; i++) {
	mov	QWORD PTR -256[rbp], 0	# i,
# src/matmul.c:73:     for (uint64_t i = 0; i < M; i++) {
	jmp	.L13	#
.L18:
# src/matmul.c:74:         for (uint64_t k = 0; k < K; k++) {
	mov	QWORD PTR -248[rbp], 0	# k,
# src/matmul.c:74:         for (uint64_t k = 0; k < K; k++) {
	jmp	.L14	#
.L17:
# src/matmul.c:75:             const float aik = a[i * K + k];   
	mov	rax, QWORD PTR -256[rbp]	# tmp183, i
	imul	rax, QWORD PTR -200[rbp]	# tmp183, K
	mov	rdx, rax	# _19, tmp183
# src/matmul.c:75:             const float aik = a[i * K + k];   
	mov	rax, QWORD PTR -248[rbp]	# tmp184, k
	add	rax, rdx	# _20, _19
# src/matmul.c:75:             const float aik = a[i * K + k];   
	lea	rdx, 0[0+rax*4]	# _21,
	mov	rax, QWORD PTR -184[rbp]	# tmp185, a
	add	rax, rdx	# _22, _21
# src/matmul.c:75:             const float aik = a[i * K + k];   
	movss	xmm0, DWORD PTR [rax]	# tmp186, *_22
	movss	DWORD PTR -268[rbp], xmm0	# aik, tmp186
# src/matmul.c:76:             const float *restrict brow = b + k * N;
	mov	rax, QWORD PTR -248[rbp]	# tmp187, k
	imul	rax, QWORD PTR -192[rbp]	# _23, N
# src/matmul.c:76:             const float *restrict brow = b + k * N;
	lea	rdx, 0[0+rax*4]	# _24,
# src/matmul.c:76:             const float *restrict brow = b + k * N;
	mov	rax, QWORD PTR -176[rbp]	# tmp191, b
	add	rax, rdx	# brow_109, _24
	mov	QWORD PTR -112[rbp], rax	# brow, brow_109
# src/matmul.c:77:             float       *restrict crow = c + i * N;
	mov	rax, QWORD PTR -256[rbp]	# tmp192, i
	imul	rax, QWORD PTR -192[rbp]	# _25, N
# src/matmul.c:77:             float       *restrict crow = c + i * N;
	lea	rdx, 0[0+rax*4]	# _26,
# src/matmul.c:77:             float       *restrict crow = c + i * N;
	mov	rax, QWORD PTR -168[rbp]	# tmp196, c
	add	rax, rdx	# crow_110, _26
	mov	QWORD PTR -104[rbp], rax	# crow, crow_110
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	mov	QWORD PTR -240[rbp], 0	# j,
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	jmp	.L15	#
.L16:
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	mov	rax, QWORD PTR -240[rbp]	# tmp197, j
	lea	rdx, 0[0+rax*4]	# _27,
	mov	rax, QWORD PTR -104[rbp]	# tmp198, crow
	add	rax, rdx	# _28, _27
	movss	xmm1, DWORD PTR [rax]	# _29, *_28
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	mov	rax, QWORD PTR -240[rbp]	# tmp199, j
	lea	rdx, 0[0+rax*4]	# _30,
	mov	rax, QWORD PTR -112[rbp]	# tmp200, brow
	add	rax, rdx	# _31, _30
	movss	xmm0, DWORD PTR [rax]	# _32, *_31
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	mulss	xmm0, DWORD PTR -268[rbp]	# _33, aik
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	mov	rax, QWORD PTR -240[rbp]	# tmp201, j
	lea	rdx, 0[0+rax*4]	# _34,
	mov	rax, QWORD PTR -104[rbp]	# tmp202, crow
	add	rax, rdx	# _35, _34
# src/matmul.c:79:                 crow[j] += aik * brow[j];      
	addss	xmm0, xmm1	# _36, _29
	movss	DWORD PTR [rax], xmm0	# *_35, _36
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	add	QWORD PTR -240[rbp], 1	# j,
.L15:
# src/matmul.c:78:             for (uint64_t j = 0; j < N; j++)
	mov	rax, QWORD PTR -240[rbp]	# tmp203, j
	cmp	rax, QWORD PTR -192[rbp]	# tmp203, N
	jb	.L16	#,
# src/matmul.c:74:         for (uint64_t k = 0; k < K; k++) {
	add	QWORD PTR -248[rbp], 1	# k,
.L14:
# src/matmul.c:74:         for (uint64_t k = 0; k < K; k++) {
	mov	rax, QWORD PTR -248[rbp]	# tmp204, k
	cmp	rax, QWORD PTR -200[rbp]	# tmp204, K
	jb	.L17	#,
# src/matmul.c:73:     for (uint64_t i = 0; i < M; i++) {
	add	QWORD PTR -256[rbp], 1	# i,
.L13:
# src/matmul.c:73:     for (uint64_t i = 0; i < M; i++) {
	mov	rax, QWORD PTR -256[rbp]	# tmp205, i
	cmp	rax, QWORD PTR -208[rbp]	# tmp205, M
	jb	.L18	#,
# src/matmul.c:83:     double t_comp_fim = obter_tempo_segundos();
	call	obter_tempo_segundos	#
	movq	rax, xmm0	# tmp206,
	mov	QWORD PTR -152[rbp], rax	# t_comp_fim, tmp206
# src/matmul.c:84:         double t_io_escrita_inicio = obter_tempo_segundos();
	call	obter_tempo_segundos	#
	movq	rax, xmm0	# tmp207,
	mov	QWORD PTR -144[rbp], rax	# t_io_escrita_inicio, tmp207
# src/matmul.c:86:     if (matrix_store_bin(argv[3], &C) != 0) {
	mov	rax, QWORD PTR -288[rbp]	# tmp208, argv
	add	rax, 24	# _37,
# src/matmul.c:86:     if (matrix_store_bin(argv[3], &C) != 0) {
	mov	rax, QWORD PTR [rax]	# _38, *_37
	lea	rdx, -32[rbp]	# tmp209,
	mov	rsi, rdx	#, tmp209
	mov	rdi, rax	#, _38
	call	matrix_store_bin@PLT	#
# src/matmul.c:86:     if (matrix_store_bin(argv[3], &C) != 0) {
	test	eax, eax	# _39
	je	.L19	#,
# src/matmul.c:87:         matrix_free(&A);
	lea	rax, -96[rbp]	# tmp210,
	mov	rdi, rax	#, tmp210
	call	matrix_free@PLT	#
# src/matmul.c:88:         matrix_free(&B);
	lea	rax, -64[rbp]	# tmp211,
	mov	rdi, rax	#, tmp211
	call	matrix_free@PLT	#
# src/matmul.c:89:         matrix_free(&C);
	lea	rax, -32[rbp]	# tmp212,
	mov	rdi, rax	#, tmp212
	call	matrix_free@PLT	#
# src/matmul.c:90:         return 1;
	mov	eax, 1	# _54,
	jmp	.L29	#
.L19:
# src/matmul.c:93:     double t_io_escrita_fim = obter_tempo_segundos();
	call	obter_tempo_segundos	#
	movq	rax, xmm0	# tmp213,
	mov	QWORD PTR -136[rbp], rax	# t_io_escrita_fim, tmp213
# src/matmul.c:95:     const double tempo_io   = (t_io_leitura_fim - t_io_inicio)
	movsd	xmm0, QWORD PTR -216[rbp]	# tmp214, t_io_leitura_fim
	movapd	xmm1, xmm0	# tmp214, tmp214
	subsd	xmm1, QWORD PTR -224[rbp]	# tmp214, t_io_inicio
# src/matmul.c:96:                             + (t_io_escrita_fim - t_io_escrita_inicio);
	movsd	xmm0, QWORD PTR -136[rbp]	# tmp215, t_io_escrita_fim
	subsd	xmm0, QWORD PTR -144[rbp]	# _41, t_io_escrita_inicio
# src/matmul.c:95:     const double tempo_io   = (t_io_leitura_fim - t_io_inicio)
	addsd	xmm0, xmm1	# tempo_io_93, _40
	movsd	QWORD PTR -128[rbp], xmm0	# tempo_io, tempo_io_93
# src/matmul.c:97:     const double tempo_comp = t_comp_fim - t_comp_inicio;
	movsd	xmm0, QWORD PTR -152[rbp]	# tmp218, t_comp_fim
	subsd	xmm0, QWORD PTR -160[rbp]	# tempo_comp_94, t_comp_inicio
	movsd	QWORD PTR -120[rbp], xmm0	# tempo_comp, tempo_comp_94
# src/matmul.c:100:         : 0.0;
	movsd	xmm0, QWORD PTR -120[rbp]	# tmp219, tempo_comp
	pxor	xmm1, xmm1	# tmp220
	comisd	xmm0, xmm1	# tmp219, tmp220
	jbe	.L32	#,
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	mov	rax, QWORD PTR -208[rbp]	# tmp221, M
	test	rax, rax	# tmp221
	js	.L22	#,
	pxor	xmm0, xmm0	# _42
	cvtsi2sd	xmm0, rax	# _42, tmp221
	jmp	.L23	#
.L22:
	mov	rdx, rax	# tmp223, tmp221
	shr	rdx	# tmp223
	and	eax, 1	# tmp224,
	or	rdx, rax	# tmp223, tmp224
	pxor	xmm0, xmm0	# tmp222
	cvtsi2sd	xmm0, rdx	# tmp222, tmp223
	addsd	xmm0, xmm0	# _42, tmp222
.L23:
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	movapd	xmm1, xmm0	# _42, _42
	addsd	xmm1, xmm0	# _42, _42
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	mov	rax, QWORD PTR -200[rbp]	# tmp225, K
	test	rax, rax	# tmp225
	js	.L24	#,
	pxor	xmm0, xmm0	# _44
	cvtsi2sd	xmm0, rax	# _44, tmp225
	jmp	.L25	#
.L24:
	mov	rdx, rax	# tmp227, tmp225
	shr	rdx	# tmp227
	and	eax, 1	# tmp228,
	or	rdx, rax	# tmp227, tmp228
	pxor	xmm0, xmm0	# tmp226
	cvtsi2sd	xmm0, rdx	# tmp226, tmp227
	addsd	xmm0, xmm0	# _44, tmp226
.L25:
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	mulsd	xmm1, xmm0	# _45, _44
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	mov	rax, QWORD PTR -192[rbp]	# tmp229, N
	test	rax, rax	# tmp229
	js	.L26	#,
	pxor	xmm0, xmm0	# _46
	cvtsi2sd	xmm0, rax	# _46, tmp229
	jmp	.L27	#
.L26:
	mov	rdx, rax	# tmp231, tmp229
	shr	rdx	# tmp231
	and	eax, 1	# tmp232,
	or	rdx, rax	# tmp231, tmp232
	pxor	xmm0, xmm0	# tmp230
	cvtsi2sd	xmm0, rdx	# tmp230, tmp231
	addsd	xmm0, xmm0	# _46, tmp230
.L27:
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	mulsd	xmm0, xmm1	# _47, _45
# src/matmul.c:99:         ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
	movsd	xmm2, QWORD PTR -120[rbp]	# tmp233, tempo_comp
	movsd	xmm1, QWORD PTR .LC6[rip]	# tmp234,
	mulsd	xmm1, xmm2	# _48, tmp233
# src/matmul.c:98:     const double gflops = tempo_comp > 0.0
	divsd	xmm0, xmm1	# gflops_96, _48
	movsd	QWORD PTR -232[rbp], xmm0	# gflops, gflops_96
	jmp	.L28	#
.L32:
	pxor	xmm0, xmm0	# tmp236
	movsd	QWORD PTR -232[rbp], xmm0	# gflops, tmp236
.L28:
# src/matmul.c:102:     printf("TEMPO_IO: %.6f | TEMPO_COMP: %.6f | GFLOPS: %.4f\n",
	movsd	xmm1, QWORD PTR -232[rbp]	# tmp237, gflops
	movsd	xmm0, QWORD PTR -120[rbp]	# tmp238, tempo_comp
	mov	rax, QWORD PTR -128[rbp]	# tmp239, tempo_io
	lea	rdx, .LC7[rip]	# tmp240,
	movapd	xmm2, xmm1	#, tmp237
	movapd	xmm1, xmm0	#, tmp238
	movq	xmm0, rax	#, tmp239
	mov	rdi, rdx	#, tmp240
	mov	eax, 3	#,
	call	printf@PLT	#
# src/matmul.c:105:     matrix_free(&A);
	lea	rax, -96[rbp]	# tmp241,
	mov	rdi, rax	#, tmp241
	call	matrix_free@PLT	#
# src/matmul.c:106:     matrix_free(&B);
	lea	rax, -64[rbp]	# tmp242,
	mov	rdi, rax	#, tmp242
	call	matrix_free@PLT	#
# src/matmul.c:107:     matrix_free(&C);
	lea	rax, -32[rbp]	# tmp243,
	mov	rdi, rax	#, tmp243
	call	matrix_free@PLT	#
# src/matmul.c:108:     return 0;
	mov	eax, 0	# _54,
.L29:
# src/matmul.c:109: }
	mov	rdx, QWORD PTR -8[rbp]	# tmp245, D.3595
	sub	rdx, QWORD PTR fs:40	# tmp245, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L30	#,
	call	__stack_chk_fail@PLT	#
.L30:
	leave	
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC0:
	.long	-400107883
	.long	1041313291
	.align 8
.LC6:
	.long	0
	.long	1104006501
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
