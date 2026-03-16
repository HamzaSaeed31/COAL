INCLUDE Irvine32.inc
include macros.inc
INCLUDELIB user32.lib

.data
xPos db 24
yPos db 12

GPos_x1 db 2
GPos_y1 db 17

GPos_x2 db 6
GPos_y2 db 15

GPos_x3 db 10
GPos_y3 db 14


inputChar db ?
namestr db "Enter your name: ", 0
playername db "Hamza",0
strScore db "Score: ", 0
score db 0
strLives db "Lives: ", 0
lives db 3
strLevel db "Level: ", 0
level db 1
row db 51
dotsCollected db 0
dotsTotal db 0

menu1 db "-------------------------------------------------------------------------------------------------",0
menu2 db "|                                                                                               |",0
menu3 db "|             ---------------------------------------------------------------------             |",0
menu4 db "|                                                                                               |",0
menu5 db "|             ######                            ###      ###              ###    ##             |",0
menu6 db "|             #######     #         ####        ####    ####       #      ####   ##             |",0
menu7 db "|             ######     ###       ######       ##  ## ## ##      ###     ## ##  ##             |",0
menu8 db "|             ###       ## ##      ####    ###  ##   ###  ##     ## ##    ##  ## ##             |",0
menu9 db "|             ###      #######     ######       ##        ##    #######   ##   ####             |",0
menu10 db "|             ###     ##     ##     ####        ##        ##   ##     ##  ##    ###             |",0
menu11 db "|                                                                                               |",0
menu12 db "|             ------------------------------- MENU --------------------------------             |",0
menu13 db "|                                                                                               |",0
menu14 db "|                                 Press (S) To Start NEW GAME                                   |",0
menu15 db "|                                 Press (H) To View High Scores                                 |",0
menu16 db "|                                 Press (E) to Exit                                             |",0
menu17 db "|                                                                                               |",0
menu18 db "|             ---------------------------------------------------------------------             |",0
menu19 db "|                                                                                               |",0
menu20 db "|                   -- How To Play --          |        -- Instructions --                      |",0
menu21 db "|              Press (P) To Pause              |      Collect points                            |",0
menu22 db "|              Press UP Key to move up         |      Dodge the ghosts                          |",0
menu23 db "|              Press DOWN Key to move down     |      Collect fruits for bonus                  |",0
menu24 db "|              Press RIGHT Key to move Right   |      Eat all the dots to move to next Level    |",0
menu25 db "|              Press LEFT Key to move left     |                                                |",0
menu26 db "|                                              |                                                |",0
menu27 db "|                  -----------------           |        ------------------                      |",0
menu28 db "|                                                                                               |",0
menu29 db "|             ---------------------------------------------------------------------             |",0
menu30 db "|                                                                                               |",0
menu31 db "-------------------------------------------------------------------------------------------------",0

First   db "--------------------------------------------------", 0
         db "| . . . . . . . . . . . . . . . . . . . % . . . .|", 0
         db "| .  XXXXXXXX . . .  XXXXXXXX . . .  XXXXXXXX   .|", 0
         db "| . .   XX  . . . . . . . . . . . . .   XX    . .|", 0
    	 db "| . .   XX  . . . . . . . . . . . . .   XX    . .|", 0
         db "| . .   XX  G . . . . . XX  . . . . .   XX    . .|", 0
         db "| .  XXXXXXXX  . . . .  XX  . . . .  XXXXXXXX   .|", 0
         db "| . . . . . . . . . . . XX. . . . . . . . . . . .|", 0
         db "| . . . . . . . . . . . XX. . . . . . . . . . . .|", 0
         db "| .  XX . .  XXXXXXXXXXXXXXXXXXXXXXXX . .  XX  . |", 0
         db "| .  XX . . . . . . . . . . . . . . . . .  XX  . |", 0
         db "| .  XX . . % . . . . . . . . . . . . . .  XX  . |", 0
         db "| .  XX . . . . . . . . . . . . . . . . .  XX  . |", 0
         db "| .  XX  . . XXXXXXXXXX    XXXXXXXXXX  . . XX  . |", 0
         db "| .  . . . . . . . . . . . . . . . . . . . . . . |", 0
         db "| .  . . . . . . . . . . . . . . . . . . . . . . |", 0
         db "| .  XX . .  XXXXXXXXXX  . XXXXXXXXXX . .  XX  . |", 0
         db "| .  XX . . . . . . . . . . . . . . . . .  XX  . |", 0
         db "| . . . . . . . . . . . . % . . . . . . . . .  . |", 0
         db "|------------------------------------------------|", 0
	 


Second  db "--LEVEL2------------------------------------------",0
        db "|. . . . . . . . . . . . . . . . . . . . . . . . |",0
        db "|. . XXXXXXX  .  XXXXXXXXXXXXXX . . XXXXXXXX   . |",0
        db "|. . . XX . . .  XX . . . . .XX . . . .XX . .  . |",0
        db "|. . . XX . . . . . .  XX  . . . . . . XX . .  . |",0
        db "|. . . XX . . . . . .  XX  . . . . . . XX . .  . |",0
        db "|. . XXXXXXXX . . XX . . . . .XX . . XXXXXXXX  . |",0
        db "|. . XX . . . . . XXXXXXXXXXXXXX . . . . . XX  . |",0
        db "|. . XX . . . . . . .  XX . . . . . . . .  XX  . |",0
        db "|. . . . . XXXX                    XXXX . . .  . |",0
        db "|. . XX  .   XX      XXXXXXXX      XX   .  XX  . |",0
        db "|. . XX  .   XX   %  XX    XX  %   XX   .  XX  . |",0
        db "|. . XX  .   XX      XX %% XX      XX   .  XX  . |",0
        db "|. . XX  .   XXXXXXXXXX    XXXXXXXXXX   .  XX  . |",0
        db "|. .     . . .  XX  . . . . . . XX  . . .      . |",0
        db "|. . XX  . . .  XX  . . . . . . XX  . . .  XX  . |",0
        db "|. . XX  . . .  XX  . . . . . . XX  . . .  XX  . |",0
        db "|. . XXXXXXXX    G   XXXXXXXX   G    XXXXXXXX  . |",0
        db "|. . . . . . . . . . . . . . . . . . . . . . . . |",0
        db "--------------------------------------------------",0

Third1  db "--LEVEL3------------------------------------------",0
Third2	db "|                                                |",0
Third3  db "|    XXXXXXXX     XXXXXXXXXXXXXX     XXXXXXXX    |",0
Third4  db "|       XX        XX          XX        XX       |",0
Third5  db "|       XX              XX              XX       |",0
Third6  db "|       XX              XX              XX       |",0
Third7  db "|    XXXXXXXX     XX          XX     XXXXXXXX    |",0
Third8  db "|    XX           XXXXXXXXXXXXXX           XX    |",0
Third9  db "|    XX                 XX                 XX    |",0
Third10 db "|          XXXX                    XXXX          |",0
Third11 db "|    XX      XX      XXXXXXXX      XX      XX    |",0
Third12 db "|    XX      XX      XX    XX      XX      XX    |",0
Third13 db "|    XX      XX      XX    XX      XX      XX    |",0
Third14 db "|    XX      XXXXXXXXXX    XXXXXXXXXX      XX    |",0
Third15 db "|                                                |",0
Third16 db "|               XX      XX      XX               |",0
Third17 db "|  XXXXXXXX     XX      XX      XX     XXXXXXXX  |",0
Third18 db "|        XX     XX      XX      XX     XX        |",0
Third19 db "|                                                |",0
Third20 db "--------------------------------------------------",0

END1 db "----------------------------------------",0
     db "                                        ",0
     db "                                        ",0
     db "             G A M E  O V E R           ",0
     db "                                        ",0
     db "                                        ",0
     db "----------------------------------------",0
     db "                                        ",0
     db "                                        ",0
     db "         NAME :                         ",0
     db "         SCORE:                         ",0
     db "                                        ",0
     db "                                        ",0
     db "----------------------------------------",0

.code
main PROC
	call game
    ;call menuu
	exit
main ENDP

game proc
	mov eax, 0
main_loop:
    mov eax,white
    call setTextColor
    call menuu
    mov eax, 0
    call ReadChar
    cmp al, 'E'
    je exit_program
    cmp al, 'S'
    je start_new_game
    cmp al, 'H'
    je view_high_scores
    jmp main_loop

view_high_scores:
    call clrscr
    jmp main_loop

start_new_game:
   
    ;call clrscr
    ;mov edx, OFFSET namestr
    ;call WriteString
    ;call readstring
    ;mov playername, al
    mov eax, 0
    mov esi, OFFSET First
    call clrscr
    call LVL1
    
game_loop:
    mov al, score
    cmp al, 250
    jl game2
    mov al, lives
    cmp al, 0
    je exit_program
    ;call Draw_Ghost
    call Update_Ghost
    call Draw_Ghost
    call DrawPlayer
    call check_collision1
    call check_collision2
    call check_collision3

    mov dl, 55
    mov dh, 1
    call Gotoxy
    mov edx, OFFSET strLevel
    call WriteString
    mov dl, 62
    mov dh, 1
    call Gotoxy
    mov al, level
    call WriteDec
    mov dl, 55
    mov dh, 2
    call Gotoxy
    mov edx, OFFSET strScore
    call WriteString
    mov dl, 55
    mov dh, 3
    call Gotoxy
    mov edx, OFFSET strLives
    call writestring

    mov dl, 62
    mov dh, 2
    call Gotoxy
    mov al,0
    mov al, score
    call WriteDec
    mov dl, 62
    mov dh, 3
    call Gotoxy
    mov al,0
    mov al, lives
    call WriteDec

    mov eax, 100
    call delay
    call ReadKey
    mov inputChar, al
    cmp eax, 4800h
    je moveUp
    cmp eax, 5000h
    je moveDown
    cmp eax, 4B00h
    je moveLeft
    cmp eax, 4D00h
    je moveRight
    jmp game_loop


moveUp:
    ; Check if yPos is greater than 0 to prevent moving off the top edge
    call checkabove
    cmp al, 'X'  ; Assuming 'X' is the ASCII code for the wall character
    je game_loop
    cmp al, '-'
    je game_loop
    call UpdatePlayer
    dec yPos
    call DrawPlayer
    call checkitem
    jmp game_loop

moveDown:
    ; Check if yPos is less than 29 to prevent moving off the bottom edge
    call checkbelow
    cmp al, 'X'  ; Assuming 'X' is the ASCII code for the wall character
    je game_loop
    cmp al, '-'
    je game_loop
    call UpdatePlayer
    inc yPos
    call DrawPlayer
    call checkitem
    jmp game_loop

moveLeft:
    ; Check if xPos is greater than 0 to prevent moving off the left edge
    call checkleft
    cmp al, 'X'  ; Assuming 'X' is the ASCII code for the wall character
    je game_loop
    cmp al, '|'
    je game_loop
    call UpdatePlayer
    dec xPos
    call DrawPlayer
    call checkitem
    jmp game_loop

moveRight:
    ; Check if xPos is less than 79 to prevent moving off the right edge
    call checkright
    cmp al, 'X'  ; Assuming 'X' is the ASCII code for the wall character
    je game_loop
    cmp al, '|'
    je game_loop
    call UpdatePlayer
    inc xPos
    call DrawPlayer
    call checkitem
    jmp game_loop

    jmp game_loop


game2:
    call clrscr
    call LVL2
game_loop2:
    mov al, lives
    cmp al, 0
    je exit_program
    ;call Draw_Ghost
    ;call Update_Ghost
    ;call Draw_Ghost
    call DrawPlayer
    ;call check_collision1
    ;call check_collision2
    ;call check_collision3

    mov dl, 55
    mov dh, 1
    call Gotoxy
    mov edx, OFFSET strLevel
    call WriteString
    mov dl, 62
    mov dh, 1
    call Gotoxy
    mov al, level
    call WriteDec
    mov dl, 55
    mov dh, 2
    call Gotoxy
    mov edx, OFFSET strScore
    call WriteString
    mov dl, 55
    mov dh, 3
    call Gotoxy
    mov edx, OFFSET strLives
    call writestring

    mov dl, 62
    mov dh, 2
    call Gotoxy
    mov al,0
    mov al, score
    call WriteDec
    mov dl, 62
    mov dh, 3
    call Gotoxy
    mov al,0
    mov al, lives
    call WriteDec

    mov eax, 100
    call delay
    call ReadKey
    mov inputChar, al
    cmp eax, 4800h
    je moveUp2
    cmp eax, 5000h
    je moveDown2
    cmp eax, 4B00h
    je moveLeft2
    cmp eax, 4D00h
    je moveRight2
    jmp game_loop2


moveUp2:
    ; Check if yPos is greater than 0 to prevent moving off the top edge
    call checkabove2
    cmp al, 'X'  ; Assuming 'X' is the ASCII code for the wall character
    je game_loop2
    cmp al, '-'
    je game_loop2
    call UpdatePlayer
    dec yPos
    call DrawPlayer
    call checkitem2
    jmp game_loop2

moveDown2:
    ; Check if yPos is less than 29 to prevent moving off the bottom edge
    call checkbelow2
    cmp al, 'X'  ; Assuming 'X' is the ASCII code for the wall character
    je game_loop2
    cmp al, '-'
    je game_loop2
    call UpdatePlayer
    inc yPos
    call DrawPlayer
    call checkitem2
    jmp game_loop2

moveLeft2:
    ; Check if xPos is greater than 0 to prevent moving off the left edge
    call checkleft2
    cmp al, 'X'  ; Assuming 'X' is the ASCII code for the wall character
    je game_loop2
    cmp al, '|'
    je game_loop2
    call UpdatePlayer
    dec xPos
    call DrawPlayer
    call checkitem2
    jmp game_loop2

moveRight2:
    ; Check if xPos is less than 79 to prevent moving off the right edge
    call checkright2
    cmp al, 'X'  ; Assuming 'X' is the ASCII code for the wall character
    je game_loop2
    cmp al, '|'
    je game_loop2
    call UpdatePlayer
    inc xPos
    call DrawPlayer
    call checkitem2
    jmp game_loop2

    jmp game_loop2
exit_program:
    call endscr
    ret
game endp

checkitem proc
    mov eax, 0
    mov ebx, 0
    mov al, yPos
    mov bl, 51  ; Number of columns in the map
    mul bl
    add al, xPos
    movzx eax, byte ptr First[eax]
    cmp al, '.'
    jne fruit
    add score, 5
fruit:
    cmp al, '%'
    jne ghost
    add score, 25
ghost:
    cmp al, 'G'
    jne skipp
    dec lives
   
skipp:
    ret
checkitem endp

checkabove proc
    mov eax, 0
    mov ebx, 0
    mov al, yPos
    dec al
    mov bl, 51  ; Number of columns in the map
    mul bl
    add al, xPos
    movzx eax, byte ptr First[eax]
    ret
checkabove endp

checkbelow proc
    mov eax, 0
    mov ebx, 0
    mov al, yPos
    inc al
    mov bl, 51  ; Number of columns in the map
    mul bl
    add al, xPos
    movzx eax, byte ptr First[eax]
    ret
checkbelow endp

checkleft proc
    mov eax, 0
    mov ebx, 0
    mov al, yPos
    mov bl, 51  ; Number of columns in the map
    mul bl
    add al, xPos
    dec al
    movzx eax, byte ptr First[eax]
    ret
checkleft endp

checkright proc
    mov eax, 0
    mov ebx, 0
    mov al, yPos
    mov bl, 51  ; Number of columns in the map
    mul bl
    add al, xPos
    inc al
    movzx eax, byte ptr First[eax]
    ret
checkright endp

checkitem2 proc
    mov eax, 0
    mov ebx, 0
    mov al, yPos
    mov bl, 51  ; Number of columns in the map
    mul bl
    add al, xPos
    movzx eax, byte ptr Second[eax]
    cmp al, '.'
    jne fruit
    add score, 5
fruit:
    cmp al, '%'
    jne ghost
    add score, 25
ghost:
    cmp al, 'G'
    jne skipp
    dec lives
   
skipp:
    ret
checkitem2 endp

checkabove2 proc
    mov eax, 0
    mov ebx, 0
    mov al, yPos
    dec al
    mov bl, 51  ; Number of columns in the map
    mul bl
    add al, xPos
    movzx eax, byte ptr Second[eax]
    ret
checkabove2 endp

checkbelow2 proc
    mov eax, 0
    mov ebx, 0
    mov al, yPos
    inc al
    mov bl, 51  ; Number of columns in the map
    mul bl
    add al, xPos
    movzx eax, byte ptr Second[eax]
    ret
checkbelow2 endp

checkleft2 proc
    mov eax, 0
    mov ebx, 0
    mov al, yPos
    mov bl, 51  ; Number of columns in the map
    mul bl
    add al, xPos
    dec al
    movzx eax, byte ptr Second[eax]
    ret
checkleft2 endp

checkright2 proc
    mov eax, 0
    mov ebx, 0
    mov al, yPos
    mov bl, 51  ; Number of columns in the map
    mul bl
    add al, xPos
    inc al
    movzx eax, byte ptr Second[eax]
    ret
checkright2 endp

check_collision1 proc
 mov al,xpos
    cmp al,Gpos_x1
    je checky
    ret

    checky:
    mov al,ypos
    cmp al,Gpos_y1
    je collision
    ret
    collision:
    dec lives
    mov xpos,24
    mov ypos,12
   ; call gotoxy
    call UpdatePlayer
    call DrawPlayer

ret
check_collision1 endp

check_collision3 proc
 mov al,xpos
    cmp al,Gpos_x3
    je checky
    ret

    checky:
    mov al,ypos
    cmp al,Gpos_y3
    je collision
    ret
    collision:
    dec lives
    mov xpos,24
    mov ypos,12
   ; call gotoxy
    call UpdatePlayer
    call DrawPlayer

ret
check_collision3 endp

check_collision2 proc
 mov al,xpos
    cmp al,Gpos_x2
    je checky
    ret

    checky:
    mov al,ypos
    cmp al,Gpos_y2
    je collision
    ret
    collision:
    dec lives
    mov xpos,24
    mov ypos,12
   ; call gotoxy
    call UpdatePlayer
    call DrawPlayer

ret
check_collision2 endp

DrawPlayer PROC
    Mov eax,yellow(black*16)
    Call setTextColor
	mov dl,xPos
	mov dh,yPos
	call Gotoxy
	mov al,"<"
	call WriteChar
	ret
DrawPlayer ENDP

UpdatePlayer PROC
	mov dl,xPos
	mov dh,yPos
	call Gotoxy
	mov al," "
	call WriteChar
	ret
UpdatePlayer ENDP

Draw_Ghost proc
    mov eax,red (black * 16)
	call SetTextColor
	mov dl,Gpos_x1
	mov dh,GPos_y1
	call Gotoxy
	mov al,"G"
	call WriteChar

    mov dl,Gpos_x2
	mov dh,GPos_y2
	call Gotoxy
	mov al,"G"
	call WriteChar

    mov dl,Gpos_x3
	mov dh,GPos_y3
	call Gotoxy
	mov al,"G"
	call WriteChar

ret
Draw_Ghost endp

Update_Ghost PROC
    

    cmp Gpos_x1,48
    je check_collision_x_2

    cmp Gpos_y1,19
    je check_collision_y_2

        cmp Gpos_x2,48
    je check_collision_x_2

    cmp Gpos_y2,19
    je check_collision_y_2

        cmp Gpos_x3,48
    je check_collision_x_2

    cmp Gpos_y3,19
    je check_collision_y_2

    mov dl,Gpos_x1
    mov dh,Gpos_y1
    call gotoxy
    mov eax,0
    call setTextColor
	mov al," "
	call WriteChar

        mov dl,Gpos_x2
    mov dh,Gpos_y2
    call gotoxy
    mov eax,0
    call setTextColor
	mov al," "
	call WriteChar

        mov dl,Gpos_x3
    mov dh,Gpos_y3
    call gotoxy
    mov eax,0
    call setTextColor
	mov al," "
	call WriteChar


    inc Gpos_x1
    inc Gpos_x2
    inc Gpos_x3
    ret

    check_collision_x_2:
    mov Gpos_x1,2
    mov Gpos_x2,2
    mov Gpos_x3,2
    ret

    check_collision_y_2:
    ;mov MPos_y,2
    dec Gpos_y1
    inc Gpos_x1
    ret

Update_Ghost ENDP


menuu proc
    mov eax, 0
    call clrscr
    mWriteString OFFSET menu1
    call crlf
    mWriteString OFFSET menu2
    call crlf
    mWriteString OFFSET menu3
    call crlf
    mWriteString OFFSET menu4
    call crlf
    mWriteString OFFSET menu5
    call crlf
    mWriteString OFFSET menu6
    call crlf
    mWriteString OFFSET menu7
    call crlf
    mWriteString OFFSET menu8
    call crlf
    mWriteString OFFSET menu9
    call crlf
    mWriteString OFFSET menu10
    call crlf
    mWriteString OFFSET menu11
    call crlf
    mWriteString OFFSET menu12
    call crlf
    mWriteString OFFSET menu13
    call crlf
    mWriteString OFFSET menu14
    call crlf
    mWriteString OFFSET menu15
    call crlf
    mWriteString OFFSET menu16
    call crlf
    mWriteString OFFSET menu17
    call crlf
    mWriteString OFFSET menu18
    call crlf
    mWriteString OFFSET menu19
    call crlf
    mWriteString OFFSET menu20
    call crlf
    mWriteString OFFSET menu21
    call crlf
    mWriteString OFFSET menu22
    call crlf
    mWriteString OFFSET menu23
    call crlf
    mWriteString OFFSET menu24
    call crlf
    mWriteString OFFSET menu25
    call crlf
    mWriteString OFFSET menu26
    call crlf
    mWriteString OFFSET menu27
    call crlf
    mWriteString OFFSET menu28
    call crlf
    mWriteString OFFSET menu29
    call crlf
    mWriteString OFFSET menu30
    call crlf
    mWriteString OFFSET menu31
    ret
menuu endp

LVL1 proc
    mov eax, 0
    ;Mov eax,yellow(black*16)
    ;Call setTextColor
    mov  edx,OFFSET First
    call WriteString
    call crlf
    mov ecx, 19
MAPLOOP:
    add edx, 51
    ;mov  edx,OFFSET First
    call WriteString
    call crlf
    loop  MAPLOOP
    ret
LVL1 endp

LVL2 proc
    mov eax, 0
    mov  edx,OFFSET Second
    call WriteString
    call crlf
    mov ecx, 19
MAPLOOP:
    add edx, 51
    ;mov  edx,OFFSET Second
    call WriteString
    call crlf
    loop  MAPLOOP
    ret
LVL2 endp

endscr proc
    call clrscr
    mov eax, 0
    mov  edx,OFFSET END1
    call WriteString
    call crlf
    mov ecx, 13
MAPLOOP:
    add edx, 41
    ;mov  edx,OFFSET Second
    call WriteString
    call crlf
    loop  MAPLOOP
    mov dl, 18
    mov dh, 9
    call Gotoxy
    mov al,0
    mov al, playername
    call WriteString
    mov dl, 18
    mov dh, 10
    call Gotoxy
    mov al,0
    mov al, score
    call WriteDec
    mov eax, 5000
    call delay
    exit
endscr endp
END main