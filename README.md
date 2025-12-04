[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/WdNVORgx)

# UFCFWK-15-2 Operating Systems — Worksheet 1
### An Echo of Assembler

**GitHub Repository:** [Operating-systems-task-1-1-](https://github.com/Dlyrock/Operating-systems-task-1-1-.git)


## Overview

This worksheet introduced low-level programming concepts using NASM assembler and C interoperability.  
Throughout the tasks, I learned to:
- Write and execute basic assembler programs.
- Call C functions from assembler and vice versa.
- Implement loops and conditionals in assembly.
- Automate builds using a `Makefile`.
- Document and version control the entire process with GitHub.

## Files Structure
- Its visible how organised files are on "figure 1" below.

![All files in src file](All_files_in_src_file.png)


- Its visible how Terminal showed files on "figure 2" below.

![All files on Terminal](All_Files_on_Terminal.png)





## Task 1 — Basic Assembler Program   

Goal:Implement a simple assembler program that adds two integers stored in memory and prints the result using the provided `asm_io` library.


How to Build:
```bash
nasm -f elf task1.asm -o task1.o
nasm -f elf asm_io.asm -o asm_io.o
gcc -m32 -c driver.c -o driver.o
gcc -m32 driver.o task1.o asm_io.o -o task1
./task1


Explanation:

asm_main performs the addition of two integers defined in .data.

print_int (from asm_io.inc) displays the result.

This task established the foundation for linking C and Assembly.

Example Output:

if numbers are 17 , 25 ;

The sum is: 42

- As you can see task1 output on terminal below.

![task1 output](task1.png)



## Task1 Part 2

For the second part of Task 1, I implemented the example from slide 22 in a new file called task1_2.asm. This program extends the first task by performing an additional arithmetic operation using global variables and printing the result with print_int.

The asm_main function loads the values from memory, carries out the calculation, prints the output, and returns the final value through eax, which is then displayed by driver.c.

Build & Run
nasm -f elf task1_2.asm -o task1_2.o
nasm -f elf asm_io.asm -o asm_io.o
gcc -m32 -c driver.c -o driver.o
gcc -m32 driver.o task1_2.o asm_io.o -o task1_2
./task1_2

Result

The program compiled successfully and printed the expected arithmetic result, which matched the return value from asm_main.

- As you can see task1_2 output on terminal below.

![task1_2 output](task1_2.png)




## Task 2 — Loops, Conditionals, and Arrays

Goal:
To practice translating C loops and conditionals into assembler.

Part 1 — Input and Validation

A program that:

Asks for the user’s name.

Prompts for a number of times to print a welcome message.

Validates that the number is between 50 and 100.

Displays either the welcome message or an error.


- The output is visible on figure below.

![task2 output](task2.png)


- The error handling is visible on figure below.

![task2 error handling](task2_error_handling.png)


Key Instructions Used:

cmp, jg, jl, jmp for conditions.

loop or dec/jnz for iteration.

Input and output handled through asm_io routines.


Part 2 — Summing an Array

A second assembler program:

Defines an array of 100 integers (1–100).

Calculates and prints their sum.

Extended Version:

Prompts the user to enter a valid range (e.g., 10–30).

Checks the range and sums only the selected section.

Core Logic (Pseudocode):

sum = 0
for i = start to end:
    sum = sum + array[i]


Example Output:

Enter start index: 10
Enter end index: 30
Sum of range = 420

- Its visible task2_2 output on terminal below.

![task2_2 output](task2_2.png)



## Task 2 – Range Sum Program (task2_3.asm)

For this part of Task 2, I implemented an assembly program that creates an array of 100 integers (1–100), asks the user to enter a start and end index, checks that the range is valid, and then calculates the sum of the selected elements.

The program:

Initializes the array with values 1 to 100

Prompts the user for a start and end position

Validates that 1 ≤ start ≤ end ≤ 100

Sums the elements within the given range

Prints either the sum or an error message

Build & Run
nasm -f elf task2_3.asm -o task2_3.o
nasm -f elf asm_io.asm -o asm_io.o
gcc -m32 -c driver.c -o driver.o
gcc -m32 driver.o task2_3.o asm_io.o -o task2_3
./task2_3


- Its visible task2_3 output and task2_3 error handling on terminal below.

![task2_3 output](task2_3.png)

![task2_3 error handling](task2_3_error_handling.png)


Result

When running the program, it correctly initializes the array, accepts the user’s range, and outputs the computed sum.
I also tested invalid ranges, and the program printed the expected error message.




## Task 3 — Automating with Makefile

Goal:
Automate the compilation and linking process for all tasks using GNU Make.

File: Makefile

Example Content:

# Build all programs
all: task1 task2_1 task2_2 task2_3

task1: driver.o task1.o asm_io.o
	gcc -m32 driver.o task1.o asm_io.o -o task1

task2_1: driver.o task2_1.o asm_io.o
	gcc -m32 driver.o task2_1.o asm_io.o -o task2_1

task2_2: driver.o task2_2.o asm_io.o
	gcc -m32 driver.o task2_2.o asm_io.o -o task2_2

task2_3: driver.o task2_3.o asm_io.o
	gcc -m32 driver.o task2_3.o asm_io.o -o task2_3

clean:
	rm -f *.o task1 task2_1 task2_2 task2_3



Explanation:

The all rule builds every executable at once.

Each task has a rule defining its dependencies.

clean removes all compiled binaries and object files.

Usage:

make        # Builds all programs
make clean  # Removes all compiled outputs








## Task 4 — Documentation and Submission

Goal:
Prepare the final documentation, including explanations, code snippets, and screenshots.

Repository Structure
Operating-systems-task-1-1-/
│
├── README.md
├── Makefile
└── src/
    ├── task_1
    ├── task_2
    ├── asm_io.asm
    ├── asm_io.inc
    ├── driver.c
    ├── task1.asm
    ├── task1_2.asm
    ├── task2_1.asm
    ├── task2_2.asm
    └── task2_3.asm
  

Git Commands Used
git add .
git commit -m "Completed Worksheet 1 tasks with documentation"
git push origin main






Reflections

Gained hands-on experience writing NASM assembler.

Learned how to use calling conventions to integrate assembler with C code.

Understood low-level control flow using jumps, comparisons, and stack operations.

Learned to automate repetitive compilation using Makefiles.

Developed a structured workflow using Git and GitHub for version control.



Conclusion

- This worksheet deepened my understanding of how programs interact with the CPU and memory at a low level.
- By implementing simple assembler programs, I practiced translating high-level logic into low-level instructions.
- The experience also strengthened my understanding of how C and Assembly collaborate in real-world systems programming.


Screenshots

![All files in src file](All_files_in_src_file.png)

![All files on Terminal](All_Files_on_Terminal.png)

![task1 output](task1.png)

![task1_2 output](task1_2.png)

![task2 output](task2.png)

![task2 error handeling](task2_error_handling.png)

![task2_2 output](task2_2.png)

![task2_3 output](task2_3.png)

![task2_3 error handling](task2_3_error_handling.png)