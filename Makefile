# Makefile for Worksheet 1
# Author: your name
# Date: 2025-11-11

ASM = nasm
CC = gcc
ASMFLAGS = -f elf -I src
CFLAGS = -m32 -c
LFLAGS = -m32

SRC = src
OBJ = $(SRC)/driver.o $(SRC)/asm_io.o

# Default rule - build everything
all: task1 task2 task2_2 task2_3

# --- Individual build rules ---

task1: $(OBJ) $(SRC)/task1.o
	$(CC) $(LFLAGS) $(OBJ) $(SRC)/task1.o -o $@

task2: $(OBJ) $(SRC)/task2.o
	$(CC) $(LFLAGS) $(OBJ) $(SRC)/task2.o -o $@

task2_2: $(OBJ) $(SRC)/task2_2.o
	$(CC) $(LFLAGS) $(OBJ) $(SRC)/task2_2.o -o $@

task2_3: $(OBJ) $(SRC)/task2_3.o
	$(CC) $(LFLAGS) $(OBJ) $(SRC)/task2_3.o -o $@

# --- Compilation rules ---

$(SRC)/driver.o: $(SRC)/driver.c
	$(CC) $(CFLAGS) $(SRC)/driver.c -o $@

$(SRC)/asm_io.o: $(SRC)/asm_io.asm
	$(ASM) $(ASMFLAGS) $(SRC)/asm_io.asm -o $@

$(SRC)/%.o: $(SRC)/%.asm
	$(ASM) $(ASMFLAGS) $< -o $@

# --- Utility rules ---
clean:
	rm -f $(SRC)/*.o task1 task2 task2_2 task2_3
