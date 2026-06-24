.global _main
.align 2

.data
.align 2
sisi1:      .word 0
sisi2:      .word 0
luas:       .word 0
kategori:   .word 0

.section __TEXT,__cstring,cstring_literals
.align 3
judul:          .asciz "=== PROGRAM LUAS BUJUR SANGKAR ===\n"
identitas:      .asciz "Vicky Adi Firmansyah - 103042500053\n"
petunjuk:       .asciz "Masukkan 1001 pada sisi 1 untuk keluar dari program.\n\n"
msg1:           .asciz "Masukkan sisi 1: "
msg2:           .asciz "Masukkan sisi 2: "
errPositif:     .asciz "Input harus bilangan positif lebih dari 0.\n\n"
errSama:        .asciz "Sisi 1 dan sisi 2 harus sama.\n\n"
hasilMsg:       .asciz "Luas bujur sangkar: %d\n"
kategoriMsg:    .asciz "Kategori bujur sangkar: "
kecil:          .asciz "BUJUR SANGKAR KECIL\n\n"
sedang:         .asciz "BUJUR SANGKAR SEDANG\n\n"
besar:          .asciz "BUJUR SANGKAR BESAR\n\n"
newline:        .asciz "\n"
fmt_scan:       .asciz "%d"

.text
_main:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    adrp x0, judul@PAGE
    add x0, x0, judul@PAGEOFF
    bl _printf

    adrp x0, identitas@PAGE
    add x0, x0, identitas@PAGEOFF
    bl _printf

    adrp x0, petunjuk@PAGE
    add x0, x0, petunjuk@PAGEOFF
    bl _printf

    mov x0, 0
    bl _fflush

ulang:
    bl MASUKAN
    cmp x0, 1
    b.eq selesai

    bl HITUNG
    bl KELUARAN
    b ulang

selesai:
    mov x0, 0
    ldp x29, x30, [sp], 16
    ret

MASUKAN:
    stp x29, x30, [sp, -48]!
    mov x29, sp
    stp x19, x20, [sp, 16]

    adrp x0, msg1@PAGE
    add x0, x0, msg1@PAGEOFF
    bl _printf
    mov x0, 0
    bl _fflush

    sub sp, sp, 16
    add x1, sp, 48
    str x1, [sp]
    adrp x0, fmt_scan@PAGE
    add x0, x0, fmt_scan@PAGEOFF
    bl _scanf
    add sp, sp, 16

    cmp w0, 1
    b.ne masukan_keluar

    ldr w19, [sp, 32]
    adrp x0, sisi1@PAGE
    add x0, x0, sisi1@PAGEOFF
    str w19, [x0]

    cmp w19, 1001
    b.eq masukan_keluar

    cmp w19, 0
    b.le masukan_error_positif

    adrp x0, msg2@PAGE
    add x0, x0, msg2@PAGEOFF
    bl _printf
    mov x0, 0
    bl _fflush

    sub sp, sp, 16
    add x1, sp, 48
    str x1, [sp]
    adrp x0, fmt_scan@PAGE
    add x0, x0, fmt_scan@PAGEOFF
    bl _scanf
    add sp, sp, 16

    cmp w0, 1
    b.ne masukan_keluar

    ldr w20, [sp, 32]
    adrp x0, sisi2@PAGE
    add x0, x0, sisi2@PAGEOFF
    str w20, [x0]

    cmp w20, 0
    b.le masukan_error_positif

    cmp w19, w20
    b.ne masukan_error_sama

    mov x0, 0
    ldp x19, x20, [sp, 16]
    ldp x29, x30, [sp], 48
    ret

masukan_keluar:
    mov x0, 1
    ldp x19, x20, [sp, 16]
    ldp x29, x30, [sp], 48
    ret

masukan_error_positif:
    adrp x0, errPositif@PAGE
    add x0, x0, errPositif@PAGEOFF
    bl _printf
    mov x0, 0
    bl _fflush
    ldp x19, x20, [sp, 16]
    ldp x29, x30, [sp], 48
    b ulang

masukan_error_sama:
    adrp x0, errSama@PAGE
    add x0, x0, errSama@PAGEOFF
    bl _printf
    mov x0, 0
    bl _fflush
    ldp x19, x20, [sp, 16]
    ldp x29, x30, [sp], 48
    b ulang

HITUNG:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    adrp x0, sisi1@PAGE
    add x0, x0, sisi1@PAGEOFF
    ldr w0, [x0]

    adrp x1, sisi2@PAGE
    add x1, x1, sisi2@PAGEOFF
    ldr w1, [x1]

    mov w2, 0
    mov w3, 0

loop_kali:
    cmp w3, w1
    b.eq simpan_hasil
    add w2, w2, w0
    add w3, w3, 1
    b loop_kali

simpan_hasil:
    adrp x0, luas@PAGE
    add x0, x0, luas@PAGEOFF
    str w2, [x0]

    cmp w2, 500
    b.lt set_kecil
    cmp w2, 1000
    b.lt set_sedang
    b set_besar

set_kecil:
    mov w4, 1
    b simpan_kategori

set_sedang:
    mov w4, 2
    b simpan_kategori

set_besar:
    mov w4, 3

simpan_kategori:
    adrp x0, kategori@PAGE
    add x0, x0, kategori@PAGEOFF
    str w4, [x0]

    ldp x29, x30, [sp], 16
    ret

KELUARAN:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    adrp x1, luas@PAGE
    add x1, x1, luas@PAGEOFF
    ldr w1, [x1]
    
    sub sp, sp, 16
    sxtw x2, w1
    str x2, [sp]
    adrp x0, hasilMsg@PAGE
    add x0, x0, hasilMsg@PAGEOFF
    bl _printf
    add sp, sp, 16

    adrp x0, kategoriMsg@PAGE
    add x0, x0, kategoriMsg@PAGEOFF
    bl _printf

    adrp x0, kategori@PAGE
    add x0, x0, kategori@PAGEOFF
    ldr w0, [x0]

    cmp w0, 1
    b.eq out_kecil
    cmp w0, 2
    b.eq out_sedang
    b out_besar

out_kecil:
    adrp x0, kecil@PAGE
    add x0, x0, kecil@PAGEOFF
    bl _printf
    b keluaran_done

out_sedang:
    adrp x0, sedang@PAGE
    add x0, x0, sedang@PAGEOFF
    bl _printf
    b keluaran_done

out_besar:
    adrp x0, besar@PAGE
    add x0, x0, besar@PAGEOFF
    bl _printf

keluaran_done:
    mov x0, 0
    bl _fflush
    ldp x29, x30, [sp], 16
    ret