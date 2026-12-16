/*
  PAUSE AI Tutor: course material
  Source: National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)
  Generated from supabase/curriculum/python_grade11_12.json by scripts/curriculum-to-sql.mjs. Do not edit by hand;
  edit the JSON and run the script again.

  Requires the migration 20261216090000_curriculum_sections.sql.
  Paste into Supabase -> SQL Editor -> New query and click Run. Safe to run again:
  existing sections are updated; sections no longer in the file are left alone.
*/
BEGIN;

INSERT INTO public.curriculum_sections
  (id, grade, unit, unit_title, section_number, title, sort_order, pdf_pages, content, source)
VALUES
($pause_text$g11-u3-intro$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$intro$pause_text$, $pause_text$Unit introduction and learning outcomes$pause_text$, 1, $pause_text$1-1$pause_text$, $pause_text$PROGRAMMING FUNDAMENTALS

ep

After completing this lesson, you will
be able to:

@®@0e@eo0080 6

understand the importance of computer programming and applications

write and execute simple programs in Python.

draw shapes using Turtle Graphics functions in Python

understand the need for libraries and learn the use of some simple libraries in Python.
translate simple algorithms that use sequence and repetition in Python.

decompose a problem into sub-problems and implement those sub-problems using
functions in Python

determine ways of debugging their code in Python$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.1$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.1$pause_text$, $pause_text$Computer Program$pause_text$, 2, $pause_text$2-3$pause_text$, $pause_text$3.1 Computer Program

Aset of well-defined instructions which a computer can execute to solve a problem is called a
computer program. The program interacts with the user for some input, then executes one
instruction at a time from set of instructions (called code) and delivers the result. In its simplest
form, the program requires one algorithm to build but large programs can contain multiple
algorithms for various tasks in a single program. When the program is executed, the program is
loaded into main memory from where one instruction at a time is fetched and provided to the
processor which executes it, as shown in Fig 3.1. Keep in mind that the program itself and the data
jt operates upon both are kept in the main memory for faster execution

Sub-program

1. instruction

2. instruction

3. instruction

4. instruction f
P ti

5. instruction a

6. instruction A S-

: Program is a Set of
Disk Memory Instructions Stored in the Processor CPU
Main Memory RAM

Fig.3.1 - Asystematic diagram showing how instruction stored on disk is forwarded to
processor for execution.

Generally, computer programs are categorized into interactive and batch programs. The former,
accepts some input which is either from a user or some other program, like a web browser.
Whereas the latter can be executed by user or an interactive program, where multiple commands
are bunched together which are processed sequentially and then halts. For example print jobs on
a printer lines up in a queue, processed one after the other and halts when no more jobs are in
queue, as shown in Fig 3.2.

Computer Programs are developed in =
programming languages which provide the a
development environment via set of rules and €
keywords to use. With the help of keywords, F _
you can create set of instructions (called code) aa. : — =
which need to follow the rules of syntax of the tp , roe
e

said programming language. Thereafter, when

you compile your code the compiler checks ig

whether the syntax is as per the rules and

converts your code into an object file, which Printer

comprises of binary data and is called machine Fig.3.2 - Print jobs queued up in a print server

99
language, as shown in Fig 3.3. The machine
language is understandable to the processor Aenievel
and executes your code. Examples of such Program
programming languages which use compiler
are C++, Java, Assembly Language, Fortran
etc. Apart from compiler, languages like
Python, JavaScript and Ruby use interpreter a
which are more flexible in a sense that the (tssembtr)
code written in high level language is ~ :
converted into machine language line-by-
line, as the code executes.

Fig.3.3 - Translation of High-level prograrn to Low-level
program$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.2$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.2$pause_text$, $pause_text$Python: An Overview$pause_text$, 3, $pause_text$3-4$pause_text$, $pause_text$3.2 Python: An Overview

One of the most popular and widely used programming languages today is Python. Python is used
for data analytics, machine learning, and software development. Python is a high-level, object-
oriented (data-driven), and human-friendly (easier to grasp) computer language. It was first
introduced in 1992 and is designed to be reasonably simple to write and comprehend. As a result,
it is the perfect coding language for individuals looking for rapid development. Python's
widespread use is due toa variety of factors, including:

© Python may be a great starting point for individuals who are unfamiliar with the art of
programming, due to it's simplicity.

© Python's syntax is quite similar to that of English, making it very simple to read and
comprehend. You can determine what each line of code does just by looking at it.

© Python is an open-source programming language, meaning anybody can use it and help is
available on different sites and platforms, as developers around the world share their
experiences.

Python allows you to program a wide range of applications. Data scientists frequently use Python,
which has a large number of machine learning and artificial intelligence tools and packages.
Python programming is used in the quickly evolving field of data analytics. People who can gather,
manage, and arrange information are needed at a time when we are producing higher quantities
of data like never before. Python is excellent for web development, mainly because there are
several Python website development frameworks available, like Django, Pyramid, and Flask.
Python may be used to create apps for graphic design as well, as show in Fig 3.4.

Python is also employed extensively in the creation of online educational materials and
programs. For novices, learning this programming language is simple since it has an English-like
syntax. It makes the learning process easier by providing a beginner with a standard library anda
number of resources to comprehend the language. This is probably the main reason that Python is
considered by novices as first choice to enter the programming paradigm. Last but not the least,
Python programming language may be used to make small games, making it a helpful tool for
quickly creating a prototype.

100
Ps lone

J

Fig.3.4 - Example of Python based Applications.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.3$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.3$pause_text$, $pause_text$Python Integrated Development Environments$pause_text$, 4, $pause_text$4-5$pause_text$, $pause_text$3.3 Python Integrated Development Environments

Python Integrated Development Environment (IDE) can be downloaded as IDLE from
https: //www. python. org/downloads. It has a simple command line interface with an interactive
console. This means you can give commands on the console prompt as well as write your whole
code in the form of a block, saveina file and run it.

Besides this, there are online IDEs available through which you can write and run your code,
without installing it on your computer. One of them is Replit, which also provides an interactive
console and easy to use environment, which are feasible for small blocks of code, especially for
beginners. You just create your login or you may use your Gmail account to log in. Create a REPL
(Read-Eval-Print-Loop) by pressing the ‘Create Repl’ button. Create a new project and assign a
name toit, else Replit will provide one by default.

Project name} [File name | 1 Run Button |
LD Se Playwithstrings + @ Q |&] @ vepcy| 0 @-
Search : ne
© Files ¢ | @define strng.py
# string Variables
® cefine_strings. py HU Pap orenies
3. var_name = “pythor
Packager files 4 print (var_name)
5
@ peeteplock 6 msg = “python, am | doing great?.”
® pyproject.toml 7 printimsg)
Ln 1, Colt History @|
x 4
? Tools 4
» OU RAM Storage
e o MiB
? Help
Output of the progra'

Fig 3.5 - Replit interface with sample code and output in console window

You can write code in the code area and then press the green button which runs the program. The
corresponding output is displayed in console area.

Asample code of two variables are assigned string data type values and printed in Replit out, as

101
shown in Fig 3.5. The filename is ‘define_strings.py’ and respective project is titled
‘PlaywithStrings’. Assigning such meaningful names to files, folders and projects is a good
practice. This way, even without opening the file, you will recall what the code in the file is all
about.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.4$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.4$pause_text$, $pause_text$Turtle Graphics$pause_text$, 5, $pause_text$5-6$pause_text$, $pause_text$3.4 TURTLE GRAPHICS

The turtle graphics is installed with Python and we have just to invoke it and use it. No need to
install anything to use it. It provides functions which can be easily used even from the shell
prompt. Through these functions we can design basic drawings and two dimensional geometrical
shapes. It is easy to use and provide interactive session and motivation for the novice.
Nevertheless, turtle provides advanced features which are quite useful for the development of
animations, simulations and computer games.

On the Shell, first statement needs to be “Import turtle”. This command will invoke the turtle
library and all the functions of the said library can now be used. The very next line as shown in
figure is “turtle.Screen”, which loads the canvas of the turtle graphics. As soon as, a white
canvas loads, you will be able to see a ‘>* which is the pen that will draw our lines and shapes. This
penis called turtle and correspondingly the name turtle graphics arose.

As line 3 highlights that we can resize the canvas and it's color. Keep in mind that all
measurements that are used in turtle graphics are in terms of pixel. To emphasize this, we printa
dot of blue color of size 10 pixels in line 4. Another important point to remember that every
instruction is executed from the point where the pen is currently located. Line 5, reflects that by
default the pen color is “Black”, as the circle () function is used and the circumference of the
circle is drawn in black. Additionally, the circle() function takes radius as input and draws the
resultant circle. To distinguish, we next change the pen color to “Blue” and draw another circle,
whose resulting circumference is of blue color, as shown in Fig 3.6.

Python Turtle Graphics “|

Import turtle

turtle.Screan()
turtle.screansize(200,150,"coral"}
turtle.dot(10,”Blue”)
turtle.circla(50)
turtle.pencolor{("Blue")
turtle.circla{-50)

Pos Poe hoe

Fig 3.6 - Drawing of 2 circles by changing color of the pen.

To drawa triangle, you need to play with angles. The drawing of first line with forward() function
is easy, as earlier. Thereafter, depending upon what type of triangle you want to draw, you will set
the angle and length of line accordingly. This way, you will be thankful to your school teachers
who taught you all the trigonometric formulae and the resultant shape of the triangle is visible on
screen, as shown in Fig 3.7.

102
turtle.reset()
turtle.forward(140)
turtle. left(135)
turtle.forward(100)
turtle.left(90)
turtle.forward(100)
turtle. left(45)

8. turtle.left(90)

ae ee» ob >

Fig 3.7 - Example of another linear shape drawing

To clear up the canvas, “turtle.reset()” is used and now you may have your next drawing. This
time, let's use the most basic line drawing functions of forward() and back(). These functions
take distance in pixels that how far you want to draw a line and in which direction. By now, it
should be obvious enough that forward() will draw in the direction of the pen and back() will draw
in the reverse direction of the pen. So, as the code shows, the forward() function with 100 pixels
is called which draws a line and thereafter, left() function is called which changes the direction of
pen. The functions left() and right() take input in terms of angles. Though, the standard of angles
is radian, but since degrees are the more frequent in use, therefore Python by default uses
degrees, but also provides the provision for radians. Hence, moving forward and rotating at 90
degree angles, we have created a basic layout of a car. To provide the car with tyres, let's use the
above example scenario and adjust the size of circle accordingly. After, the first tyre is drawn,
let's use the penup() function and relocate your pen. Next, pendown() function is called and the
pen is again ready to draw the second circle, as shown in Fig 3.8.

1, turtle.forward(100) 18. turtle.left(90)

2, turtle, laft(90) 19. turtle, forward(25)

3. turtle.forward(25) 20.turtle.pendown()

4, turtle, left(90) 21. turtle.cirele(-10)

5. turtle.forward(25) 22.turtle. penup()

6, turtle.right(90) 23.turtle,right(90)

7. turtle.forward(25) 24.turtle.forward(10)

8, turtle, left(90) 25.turtle.dot(5, "Blue”)

9. turtle.forward(50) 26.turtle.back(10)

10,turtle.left(90) 27. turtle. left(90)

11. turtle.forward(25) 28.turtle.forward(50)

12.turtle.right(90) 29, turtle. pendown()

13. turtle.forward(25) 30. turtle.circle(-10) (6)
14,turtle.left(90) 31. turtle, penup()

15.turtle.forward(25) 32. turtle.right(90)

16,turtle.pencolor(”Blue”) 33.,turtle.forward(10) Fig 3.8 - Drawing a shape, like a car,
17.turtle.penup() 34.turtle.dot(5, "Blue”) by lifting the pen in between.

Turtle graphics is easy to learn and simple to use. Later in the chapter, when we will explore
Selection and Iterations, using which you will be able to use better and complex shapes with
comparatively lesser number of lines of code.

103$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.5$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.5$pause_text$, $pause_text$Libraries$pause_text$, 6, $pause_text$7-7$pause_text$, $pause_text$3.5 Libraries

A set of code which are meant for a particular task more proficient, is called library. We can
produce result, with just one line of code via using a library, rather than writing our own tens of
lines of code. For example, as discussed earlier, the Turtle library is already available in Python,
which provides already written and tested functions that we can use. We simply have to import
library and use from the available functions, with the right set of arguments. For any additional
library, it can be downloaded and imported similarly.

By default date is not the type of data supported by Python, but ‘datetime’ library can be
downloaded and imported. This way, date and time in different formats can be accommodated.

Rather than manually installing a package and trace for missing dependencies by going through all
the required files one by one and later install them as well, package managers are quite useful.
Pip is a package manager for installing Python packages which is simple to use and assures that all
dependencies of the said package are also installed.

For example, if you want to install “datetime” package to avail various options to display date in
Python, simply type in command prompt:
>pip install datetime

So, let's consider the first example which displays the current date and time. The date returns
year, month, day of the week along with the time till millisecond as shown in Fig 3.9 (a).

import datetime {a import datetime (b) import datetime (c)
x = datetime. datetime.now()| |x = datetime. datetime.now(2018,6,1)} | x = datetime.datetime.now()
print(x) print(x.strftime(”%B”) print(x. year)
print(x.strftime(”%A”)
2023-09-13

2023
11:31:46.409063 | | Output June Output Wednesday

Output

Fig 3.9 - Sample outputs of datetime library. (a) standard output (b) Month only (c) Year and the day

Second example in Fig 3.9 (b) shows how to extract Table -3.1- Sample list of arguments
year from the date, in line 3. Line 4 is of special available for use in the library
consideration, which uses ‘strftime()’ function and [asked Descripdion Eeampls
formats according to the argument. The strftime() Hh _|Mesksiny version bliald
% a 3 *B Month name, full version | August
function takes the previous example'’s output and %¢ | Century i$
treats it as a string. This way, based on the argument, wa Day of month 01-31 yy
the function is able to extract the particular output. In &H | Houroo-zs 18
the Fig 3.9 (c) argument "%A' returns the day. Similarly, %I Hour 00-12 03
“‘%B’ argument returns the name of the month, only. %S Second 00-59 48
The most common arguments used for date-time %Y ‘| Year, full version 2023

format, are listed in Table 3.1.

104$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.6$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.6$pause_text$, $pause_text$Python Variables$pause_text$, 7, $pause_text$8-9$pause_text$, $pause_text$3.6 Python Variables

A variable stores some information which when allocated in the program, can be used later on.
For example, rather than solving the same equation which is used multiple times in a program, we
just store the resultant in a variable, and use it without recalculating the formula. A good
programing practice is to keep meaningful variable name.

The name of a variable:

© can be alphanumeric i.e. combination of alphabets and numbers, but cannot start with a
number.

© are Case Sensitive, i.e. ‘Num’ and ‘num are treated as two separate variables.

© cannot contain spaces, so a good technique is to use underscore ("_"), like ‘Temp_var' which
reflects a meaningful message that the value assigned to this variable is temporary.

Generally, instructions are written in the order they are supposed to execute, in all
programming language. This way, it is easier to apply the logic which is meant to be implemented
via those instructions. So, if for some reason, the sequence of instructions changes, it may result
in undesirable results. And when you look again at your code the syntax of the code seems all right
but the instructions are not behaving according to your expectations. Such a scenario is called
Logical Bug or Bug. Bug is hard to detect just by looking at the code and this capability comes with
experience. But the simplest method is to Dry-Run your code.

Let's write a code to swap the values of two variables, namely ‘x’ and 'y’, with the help of a
temporary variable ‘temp’, as shown in Fig 3.10.For some reason, if the sequence changes like as
follows, then the corresponding output will change too. Hence, both x and y will have same
values. In other words, if the sequence of instructions are not carefully structured and placed,
the desired output is not likely to happen and data may be lost.

A variable needs to be defined as what type of data it can hold and thus programming language
needs to define support for various data types.

Python also provides support for different data types x=5
by default. Numbers are stored in numeric data y=3
temp = 0

types, like int, float. Sequence of characters are

: : print (‘Values of x: ’,x, ‘and y: ’,y )
handled by string data type. To maoeuvre a series of

print (“Lets’s Swap the value of x & y”)

SR 98 SHS OF gees ly

similar values, list can be used represented by temp = x
"[L_._]". Tuple is identical to list, but are immutable, x=y
i.e. once defined the values in a tuple cannot be y = temp

changed. Atuple holds the values in "(_,_)". Rete (VIM OF 928s Se 2“)

Activity 1 } Output Values of x: 5 and y: 3

Let’s Swap the values of x & y

In context of Fig 3.10, rewrite code to swap Values of x: 3 and y: 5
the values of 2 variables without using
temporary variable. Fig 3.10 - Code to swap the values of 2 variables

105
x=5
y=3

temp = 0 Output

rint (‘Values of x: ’,x, ‘and y: ’,
2 ( vy) Values of x: 5 and y: 3

Let’s Swap the values of x &y
Values of x:@)and y:

print (“Lets’s Swap the value of x & y”)
temp = x

y=temp <9

x=y

print (‘Values of x: ’,x, ‘and y: ’,y )

wie See SP PS

Fig 3.11 - Sample code having a bug

So, let's try to fix the code of Fig 3.11 by Dry-Run, as shown in — Table able showing the values
. _of variables during a Dry-Run

Table 3.2. Dry-Run is where you execute your program on

paper, and keep track of the variables. Initially, we break down

our code. First 3 lines are variable initialization. Line 4 and 5 Line

are print commands and so is the last line. Thus, we are left |REvyarars

with lines 6-8 which need to be focused on and examined.

Variables

In view of that before executing line 6, the values of the three
variables are the same as initialized. In line 6, value of temp
gets updated to 5. As soon as, we check line 7, we are able to
highlight that value of y updates to 5, which though is the
desired one but all other variables have the same values, as well. Hence, value of ‘3’ is lost and
cannot be assigned tox.

As aresult, we now know where the problem lies, and we can fix it.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.7$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.7$pause_text$, $pause_text$Python Input/Output (I/O)$pause_text$, 8, $pause_text$9-10$pause_text$, $pause_text$3.7 Python Input/Output (I/O)

The Python Shell is interactive and accepts

commands. So, result of arithmetic operations |'- °°? Print(’! Love Pakistan! 11")
and desired output using the print functioncan |2 | Love Pakistan!!! ‘ eater
be used. Parenthesis followed by print, i.e. icici
print() function instructs Python to output ano
a: x nad 5. >>> print(| Love Pakistan 1!!"}

whatever is inside the parenthesis, within ;

. 6. |Love Pakistan 11! + Output
quotes. Following are 3 outputs shown to —
emphasize that even if a space is entered “ -
betere anaftenthe Senhencesithin Shequates, 9. >>> print(’ | Love Pakistan!!!") Crore
it will be displayed as itis; asshown inFig3.12. | 49, LLOve:Pakictanttt <=
Computer Programs are meant to be processed _ | |Fig'3)42//3/Coitimiands to print from the console and
while taking some input and generating corresponding outputs

106
corresponding output. User can enter data through input() function, via which data will be stored
in a variable. This way, the same input does not need to enter again and again by the user and
whenever the data is required, the corresponding variable is used. In the following example, a
variable named ‘country’ takes the input in the form of character-string and the same variable is
displayed using the print() function, in the next line. Steps are show in Fig 3.13.

1. country = input ( ‘Enter the name of your country: *) on

2. print (‘I love’, country) Enter the name of your country : Pakistan
| love Pakistan

Fig 3.13 - Command to take input from the console and respective output —

Python provides basic variable types as char, integer, float, boolean, etc. The input() function
treats the entered data as a set of characters. Hence, if a numeral is entered, it needs to be
converted to number, explicitly using the eval() function and can be used in conjunction with
input(). Fig 3.14 highlights the importance of eval() function while dealing with numbers. In
Python, eval() function evaluates expressions which are generally mathematical in nature.
However, it also assesses strings/ set of characters and responds with an integral value, as
highlighted in Fig 3.14 where with eval() the input is treated as integer. Note that the first output
shows that when two variables are added, while the values are characters the add function joins
the values rather than adding them up. The respective terminology is ‘concatenation’ of two
strings or characters to merge them up.

num = input (“Enter a Number: ”) Output
print ( “Double of the said number is”,num+num)

Enter a Number: 123
Double of the said number is: 123123

num=eval (input(“Enter a number:”))

ee

print (“Double of the said number is”,num+num)

Enter a Number: 123
Double of the said number is: 246

Fig 3.14 - Code highlighting how Python treats input

C4 | Activity 2 )

>
Take three inputs as day, month & year, e.g. your date of birth, store in three variables and print in
the form of:

© 13-09-2023
@ 09-13-2023

© 2023-09-13
nl

107$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.8$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.8$pause_text$, $pause_text$Operators in Python (arithmetic, bitwise, membership)$pause_text$, 9, $pause_text$11-11$pause_text$, $pause_text$3.8 Operators in Python
3.8.1 Arithmetic Operators

Other than the assignment operator (=) and normal
arithmetic operators i.e. addition (+), subtraction
(-), multiplication(*) and division (/); as shown in mateication( ()) @pwsien
Fig 3.15, Python provides the option of:

Floor division

3 Subt i jati
© Modulo operator (%) which returns remainder of i. rraction(()) (@)exroneneation
adivision. e.g. 5/4=1.25 but result of 5%4=1.
Addition (9) Qpressius
© Integer division (//), e.g. 5//4 will return 1,
only integral value and will discard the decimal Fig.3.15 Arithmetic Operators
portion. :

@ ‘*', which is used for exponentiation.

Python considers operator precedence in the sequence of: *,/,//,%,+,-. Operators having same
precedence are evaluated from left to right. However, parentheses have the highest precedence
and will be evaluated first.

The assignment operator can be used in Python with arithmetic operators, as well. e.g. i=i+1 can
also be written as i+=1, i=i-2 as i-=2, i=i*3 as i*=3, etc.
3.8.2 Bitwise Operators

Python provides operators for bitwise operations, which are used for comparison purposes of
binary numbers. An overview of these is already discussed in chapter 1, under the heading of
‘Basic Logic Gates’.

© AND (&)- Bit is fixed to 1 if both comparing bits are foundas 1.

© OR(|)- Bitis fixed to 1 if at least one of the comparing bits is found as 1.
© XOR (*) - Bitis fixed to 1 if only one of the comparing bits is found as 1.
6

NOT (-) - Flips all the bits, i.e. Os are flipped to 1s and vice versa. It is a single operand
operator.

© Left Shift (<<) - Shifts all the bits one place to the left, while the left most bit is discarded and
right most bit is set toa 0.

© Right Shift (>>) - Shifts all the bits one place to the right, while the right most bit is discarded
and left most bit is set toa 0.
3.8.3 Membership Operators

Membership operators in Python are used to check whether a specified value either exists in an
Object or not. The operators are ‘in’ and ‘not in’ and return true if a value is present and not
present, respectively.

108$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.8.4$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.8.4$pause_text$, $pause_text$Comparison and Logical Operators$pause_text$, 10, $pause_text$12-12$pause_text$, $pause_text$3.8.4Com parison Operators Table 3.3 - List of Comparison Operators

Consider the scenario, where you need to log in to your yee jeu EXaeS
system/ cell phone and you enter password. If the |_“=_|*eau@! a
password matches, you will be logged in else it will ask 15 [fs not equal a9
you to re-enter the password. Similar is the case with > __|Greater than ay
the programs, we develop. Ina normal execution of the ‘ Less than ats
program, the instructions are executed one-by-one in on __|| Seeater gn or -equak ee xeey
a top-down manner and the program should terminate = _|besa than or-ecnual sy:

Properly. But, there may be scenarios where the program has to make a selection based on some
conditions. For someone reason, if the program is unable to execute the next instruction, the
program will reach state of ‘hang’ and will not terminate properly.

In the system log in scenario, if you have setup the password as 1234 but while logging in a typing
error occurs and the password you entered is 1123. So, what should the log-in program do?
Obviously it should compare the typed-in password with that of saved one, if it does not matches
it should ask the user to re-enter the password. Alternatively, it should allow the user to log-in
anyways. What do you think?

3.8.5 Logical Operators

The flow of the program is controlled via conditional statements which rely mainly on the
comparison statements, the result of which either positive or negative will glide the program in
respective direction. However, there are scenarios where more than one comparisons needs to be
placed in a single conditional statement. For example, checking of a value for lower and upper
limits, like mathematical constraint of (1<x<10) can be incorporated in a program code like (x>1)
and (x<10).So, to incorporate such multiple constraints in a single conditional statement, logical
operators are used. Python provides the support of 3 types of logical operators, as:

© and -all conditions needs to be met, for a true outcome.
© or-anyone condition needs to be met, fora true outcome.
© not - negates the outcome, i.e. opposite of the outcome will be the result.

The code in Fig 3.16 initializes three variables and in the following lines checks each of the
variables whether their respective conditions are met in terms of the three logical operators. This
way, the use of operator and corresponding outputs are highlighted for better understanding.

2 ow,
@#:=sS 0 ($F Teacher’s Guide

y = 58 Output For quick reference or checking output of
z = -500 a code-block, online Python interpreters
print(x > 1 and x < 10) hee can be used, like:
wan ox ; ae se True ® www.online-python.com
® www.onecompiler.com/python
\Fig 3.16 - Use of logical operators and outputs: © www.pythononlinecompiler.com

109$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.8.6$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.8.6$pause_text$, $pause_text$Conditional Statements$pause_text$, 11, $pause_text$13-14$pause_text$, $pause_text$3.8.6 Conditional Statements

Let us consider another example, where we take a number, input from the user and we have to
determine whether the entered number is even or odd. So, we apply comparison with the help of
‘if statement and based on the result of the condition/ comparison, we will display our result to
the user. For such comparisons, Python provides us with the six comparison operators, as shown
in table 3-3.

Now, we can write a program as shown in Fig 3.17, to determine whether a number is even or odd.

1. num=eval (input(“Enter a Number: ”))| Run-1 Run-2

2. if(num%2==0):

3: print(“Entered Number Is Even. ”) wins aii

4. if(num%2==1): Enter a Number : 7 Enter a Number: 4

5. print(“Entered Number Is Odd. ”)

Entered a Number is Odd.| | Entered a Number is Even.

Fig 3.17 - multiple if statements.

The first line of program is same, as the last example program. Next, we put an ‘if condition’
where we compare two values, i.e. if remainder of the number when divided by two is zero, then
it is an even number. Remember to put a “:” after the condition, in an ‘if statement. Then we
repeat the same process to check whether the number is odd. Let's run the program twice and by
entering an even and odd number, check whether the conditions are working. This way, we know
now that both if conditions are working. Additionally, we also learnt that if the condition does not
matches, the corresponding ‘if statement’ is not executed.

IF-ELSE 1. num=eval (input(“Enter a Number: ”))
| d d choi . h dei 2. if(num%2==0):
nstead, a good choice to write the same co ets as 3: print(“Entered Number Is Even. ”)
follows, where we check for a condition in ‘if Ao dlses
statement’ and the altemas condition is handled by 5, _print(“Entered Number ts Odd. *)
an ‘else:' statement, which handles any other
. ate Fig 3.18 - ‘if-else’ statement.
possible outcomes, as shown in Fig 3.18.
IF-ELIF-ELSE 1. num=eval (input(“Enter a Number: ”))
Let's take a step ahead. Some people treat Zero || 2° in(num%2=0):
neither as even nor odd. It means, now we have 3 || 2! Print(“Entered Number Is Zero. ”)
possibilities. The last program will treat zero as || * ss paca
even integer. So, let's change it by incorporating Bs Sprinkrentered Number.tsOed"™)
‘elif’ which is short of ‘else-if statement’. We || & oe 7 ; ; ,
changed the above program and tried to fx _ RAR Eriberrmsl Nuenioer Fy ew")
incorporate all possible outcomes of the program Output Enter a Number: 0
by using ‘if-elif-else’, as shown in Fig 3.19. Entered Number is Even.
Fig 3.19 - ‘if-elif-else’ statement,
which does not provide the desired result.

110
However, it did not work, and the following outcome was displayed. What could have gone
wrong? Let's discuss. We checked the condition if remainder is 0, then it is even. But since our
number is zero, so is its remainder. And hence, this highlights that in ‘if-elif-else’ statement. If all
other fail, only then the last part executes. Let's change our program accordingly where we check
first if the input from user is zero, else-if the remainder is 1 for odd, otherwise it will be an even
number; as shown in Fig.3.20.Corresponding output after running the program thrice, to check
for all possible answers:

. num=eval (input(“Enter a Number: ”))| Output
. if(num==0):
print(“Entered Number Is Zero. ”)

ie ‘ Entered Number is Zero.
.elif(num%2==1)2 ee cee cen nee = ete ns
print(“Entered Number Is Odd. ”) Enter a Number: 6

else: Entered NumBegi@even.

print(“Entered Number Is Even. ”) Enter a Number 7
Entered Number is Odd.

Enter a Number: 0

N Qo wn os

Fig 3.20 - Code represts ‘if-elif-else’ statement, after tuning.

Alternate method is to use logical operators ‘&&' (and) ‘| |‘ (or) and ‘!=' (not), to combine multiple
conditions in ‘if-else’ statement. This we leave as an activity for practice.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.9$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.9$pause_text$, $pause_text$Iteration and Loop$pause_text$, 12, $pause_text$14-16$pause_text$, $pause_text$3.9 Iteration and Loop

Computer programs are the most useful in daily life where same task is to be executed in
iterative fashion. Rather than write code for every part of same iteration, incorporate iterations
in the programming language, to write small code for iterations and execute effectively. The
most commonly used is the ‘for loop’.

In ‘for loop’, we need to assign the starting point and the terminating condition, and the loop will
execute the instruction(s) for the defined range. For example, you want to display your name five
times. So, rather than writing the print() function with a subject name five times, better
alternative is to place the print() function once within the for loop and define the range to be
five; as shown in Fig 3.21.

Output |9 - - Computer Science ! ! !

1 -- Computer Science ! ! !

- 2 - - Computer Science ! ! !
sisi ! m reer Br ' : 3 - - Computer Science ! ! |
2. print (i, ‘--Computer Science ! ! !’ ) a - <CoNpURerSenmneel 4 |

Fig 3.21 - Asample for-loop

111
The output reflects that by default, the index (i) of the for loop starts with 0 with step of 1.
Alternatively, we can define the starting point and terminating condition along with the step-size
for a ‘for loop’. Here another important aspect to note is the indentation of the code, which not
only provides better readability and visibility of the code as the lines of code increases but also
helps in outline the composition of the code and ultimately the overall program. It is quite critical
to follow the ‘indentation rules’ in Python, as the line/ lines of code if not correctly indented can
result in logical bugs and unforeseen outcome of the program. The’: after the for loop statement
shows that the lines of code that follow are to be executed in the loop; and hence need to be
indented for the understanding of Python interpreter.

The program in Fig 3.22 starts the loop index from 11, terminating value is provided to be 15 with
astep-size of 1.

Output
1. fori in range (11,15,1): 11 -- Computer Science ! ! !
2. print (i, ‘--Computer Science ! ! !’ ) 12 - - Computer Science ! ! !

13 -- Computer Science ! ! !
14 - - Computer Science ! ! !

Fig 3.22 - Adjusting ‘range’ values in for-loop

When the terminating condition in a loop met, the
loop stop. In other words, the value we provide for | |1. fori in range (10,20,2):

terminating condition of the loop is not inclusive. As | |2. print (i, ‘--Computer Science ! | !’ )
far as the step-size is concerned, we can provide any

non-zero value, according to which the index value | output | 10 - - Computer Science ! ! !
will update itself. Fig 3.23 shows a for loop with 12 - - Computer Science ! | !
step-size 2. 14 - - Computer Science ! ! |
For the sake of practice, you may explore for-loops 16 - - Computer Science | | !
further, by assigning a negative value to step-size, in 18 - - Computer Science ! | !

range function. Thus, for any series and sequence,
the value of range can be set accordingly.

Fig 3.23 - Adjusting step-size in for-loop

After understanding the syntax and corresponding outputs, let's explore in what other ways, we
canutilize ‘for loop’.

1. sum =0
_ Output
2. foriin range (10);
3. sum = sum+(i+1) The sum of first ten positive numbers
4. print(‘The sum of first positive number is:’, sum)} Jis: 55

Fig 3.24 - Sum of first 10 numbers using for-loop

112
In the Fig 3.24, first, we initialized a variable namely ‘sum’ to 0. Next, we set the range of the for-
loop and with a single statement; we were able to sum-up the first 10 positive integers. Just,
change the range value to 100 and the same program of 4 lines of code, will calculate the sum of
first 100 positive integers.

To emphasize, how to use index effectively, programs in Fig 3.25 & 3.26 use a character which is
displayed, based on the index number in iterations. The range value defines the height of the
triangles in both these figures which will execute 5 times. Since, the index starts with 0, therefore
index is incremented before multiplying with character to be displayed as ‘i+1’. Otherwise, the
first Line would have been blank as index value of 0 multiplied by anything will result in nothing.
Consequently, the same print statement reflects an additional character in each line, specially in
first and last line while using descending index. So, in the latter, ‘i+1’ is not required.

1. foriin range(5): || + 1. for fin range(5,0,-1):|{ aay { tf Activity 3)
2. print ((i#1) * 4°)| | ++ 2. print ((i) * 4") +ee+
+++ ae Activity: Take input from
Output ined Ourput|** the user which determines
+ the height of the diamond
Fig 3.25 - Printing characters Fig 3.26 - Printing characters and prints: @ bellow
using for-loop with ascending using for-loop with descending diamond (©).
index index$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.10$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.10$pause_text$, $pause_text$List$pause_text$, 13, $pause_text$16-18$pause_text$, $pause_text$3.10. List

Now that we have a pretty good idea about variables and how to use them for I/O, let's take things
to the next level. Assuming that in a class of 25 students, the teacher takes a test and marks are
entered in a computer program. So 25 variables are required to store the numbers of each student
in the program. In case of increase in number of students, additional variables need to be created
and rememberd. Though, it is correct but now effective specially how many variable names can
we create and keep track of? Python provides a data type of ‘List’, which is alterable and can
contain many values.

Alist is defined with a name assigned with ‘[]’, later we can assign the values. Alternatively, itis
a good idea to initialize the list at the time of creation; if user input is not desired to run the
program. For example,

Sngl_Dgt_Odd_Nums=[1,3,5,7,9]

Printing the list is simply straight forward, we have to pass the name of the list to print() and the
whole list will be displayed. However, if a particular value needs to be accessed or displayed, the
corresponding index of the list can be directly accessed and needs to be assigned like:

Print(Sngl_Dgt_Odd_Nums[2])
and the output will be ‘5’, which is the value on 2nd index where index value starts from 0.

Another aspect of using list is that it provides some basic functions via which handling and
manipulating a list is fun to learn and use. The len() function provides with the total number of

113
elements in a list. The min() and max() functions can be used to extract the smallest and largest
element of the list, respectively. While sum() function when applied to the list, sums up all the
elements of the list and result is displayed as shown in Fig 3.27.

List element number
List element number

li 1
. Sng|_Dgt_Odd_Nums = [1,3,5,7,9] l 2
List element number 3:
li 4
li

. fori in range (len (Sngl_Dgt_Odd_Nums)):

. Print(‘List element number’ ,i+1, ‘:’,Sngl_Dgt_Odd_Nums[i])

. print(‘Sum of all element of List: ’,sum(Sngl_Dgt_Odd_Nums))
. print(‘Smallest number in the List ’,min(Sngl_Dgt_Odd_Nums))
. print(‘Largest number in the List: ’,max(Sng|_Dgt_Odd_Nums))

“aN ow =

List element number
List element number 5: 9
Sum of all elements of List: 25
Smallest number in the List: 1
Largest number in the List: 9

ambhwn =

Fig 3.27 - List Function Utilization

Another useful function is insert(), which inserts an element in the list, as shown in Fig 3.28.

1. Sngl_Det_Odd_Nums = [1,3,5,7,9] Output
2. Sng|_Dgt_Odd_Nums. insert (2,5) :
3. print(‘List: *,Sngl_Dgt_Odd_Nums) EISEiS [Napisy |

First 5 is found on index: 2

4. print(‘First 5 is found on index: ’, Sngl_Dgt_Odd_Nums. index(5))

Fig 3.28 - Inserting of a number in a list

Alist can have duplicate values, too. If we insert another value of 5, other than the one at index
number 2, let’s say at the end of the list; the list will now hold more than one values of 5, i.e. on
index numbers 2 and 5. In Fig 3.28 the index() function on the last line returns the position of a
number in the list. In case of multiple occurrences of the said number, the placement of first
match is returned.

Next, let's introduce some dynamicity in our code by introducing random numbers, as shown in
the first line of the following code. Among the modules that Python provides for convenience, is
the random module which consists of many inbuilt functions like randint() and can be used by
importing in the code, with the ‘import’ keyword. Once defined in the start of the program, the
function can be used anywhere in the program to generate a random number, in the given range.
Like in line 4 which is inside a for-loop that will be executed 10 times where in every iteration the
randint() function will generate a number between 1 and 99.

Activity 4 )

Take a random 2 digit number.
Subtract it from 100.

Calculate the difference.

Print the difference (magnitude only).

Tip

abs( ) function returns the value/magnitude
of an integer only and discards “-ve” sign.
This means that abs({) will always returns a
positive number

0o060

114
So, initially an empty list is defined and with the help of for loop, the list is populated with 10
random numbers. The outputs of running the same code shows different randomly generated
values in each execution, as shown in Fig 3.29.

1. from random import randint Output
2. Rnums = [ ]

3. for iin range (10):
4

5

[ 66, 1, 6, 15, 83, 8, 73, 15, 30, 7]

Rnums.append(randint(1,99))
. print(Rnums)

[ 79, 36, 92, 53, 86, 94, 36, 68, 34, 29]

Fig 3.29 - Code for Generating random numbers and adding to the! st

Let us extend the same code, where we initially populate random numbers and later, try to finda
particular number in the list. The two possible outcomes are either the number is in the list or
not. In Fig 3.30 shown is the code along with the both possible outcomes.

As discussed earlier, the membership
operators can be used for checking whether
a particular element exists in an object, like
list. For better understanding, in Fig 3.31, a
list is defined in the line 1 which consists of
some members. In line 2, we check for
whether the value 5 is in the list and
corresponding result of either true / false
gets printed. The last 2 lines are
commented using ‘#’ and are highlighted in
a different color by the IDE. Since, the value
of 5 exists in the list, therefore the output

1. from random import randint
2. numseek = 7
3. temp = 0
4. Rnum = [ ]
5. fori in range (10):

6 Rnums.append(randint(1,99))
7 print(Rnums)

8.

9.for iin range (len (Rnums)):

10. if{(numseek == Rnums[i]):

Ths temp= temp + 1

fl ‘True’. Th bSTShi 12. if temp >0:
~~ oa REO: VME BEBE 13. print( “7 is on index: ”. Rnums.index(7))
are quite useful to control the flow of the 4. lee:

program, dynamically by incorporating
respective logic based on the values.

1.L = [4, 3, 5, 7]

15 print(‘7 is not in the list’)

2.print(5 in L) Output |[ 27, 20, 34, 56, 36, 48, 47, 13, 9, 12]
3.# should return True 7 is not in the list
4.# because value 5 is in the list|}[ Jee
Output [7, 81, 77, 83, 41, 67, 58, 75, 65, 97]

7 is on index: 0

Fig 3.31 - Membership operators in list Fig 3.30 - Code for Searching a number in the list

115$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.11$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.11$pause_text$, $pause_text$Functions in Python (arguments, return values)$pause_text$, 14, $pause_text$19-21$pause_text$, $pause_text$3.11 Functions in Python

So far, as you have experienced throughout this chapter that we started from a single line of code
and now can develop tens of it. Additionally, via conditions and iterations we are able to not only
write it effectively but also control the flow of the program. However, as the code lengthens it is
hard to keep track of the logic you have applied, especially in case of if multiple algorithms co-

exist.

So, the solution is to divide the code into segments through with which it becomes handy to
retain and understand large program. Each segment does a separate task and can be called upon
to fulfill that particular task, if required from the main program or another segment. Such
segments are called functions. In Python ‘def’ is used to define a function with a unique name
given to each function, followed by':". For example,

1. Def my_first_func():

2. print( This line is printed, when my_first_func() is called’)

So, let's consider another simple example where we want to
draw a line on the screen, which is required to be done
frequently and hence we define a draw_line() function.

However, if we want to extend it further and divide the
drawing of vertical lines too, we will define another
function and change the names of the functions, such that
they are meaningful and easy to portray about their
respective working. Example code and corresponding

output is as , as shown in Fig 3.32.

As anext step, let's adjust the number of vertical lines to be two, such that one is in the start and
other in the end of the horizontal line and place them just under the horizontal line. Since, the

1. def draw_line ():
2. print( ‘_’* 10)

. def draw_hline ():
print( ‘_’ * 10)
def draw_vline ():

ak wn

print( ‘_’)
. draw_hline
. draw_vline

to draw a line on console

Fig 3.32 - A sample function definition

functionality of the function changed, so we may change the name of the functions as well, as

reflected in the Fig 3.33.

Here, the draw_v_parallel_line() function
for drawing vertical lines is called 4
times. The functionality is defined once in
the function and the same result is
obtained, every time. The draw_h_line()
function is called in lines 5 and 10.

C4] Activity 5 }

Take a number as input from the
user, using a function, print a
mathematical table.

def draw_h_line ():
print( “_’ * 10)
draw_h_line()

l
draw_v_parallel_l
l
l

5 YP SSS Ss Ye om

0.draw_h_lines()

def draw_v_parallel_line ():
print( ‘|’, “’, *26, ‘|”)

draw_v_parallel_lines()

draw_v_parallel_lines()
draw_v_parallel_lines() |

ines() Output
tS
i
|

Fig 3.33 - Multiple Functions in Program

116

3.11.1 Arguments of Function

The beauty of defining function is that, the same functionality can be achieved for different
values. This is done by passing arguments to the function. The function needs to be defined in
such a way, that it accepts a value and stores it in a variable and uses it inside the function. The
point to remember is that, the variable defined inside the function, does not exist outside the
function and is called local variable; as its scope is limited to the function itself. And that is the
very reason; to test a variable inside the function is easy as compared to the variables in the main
program, called global variables.

. def draw_hline {n):
print( ‘_’ * 10)

. def draw_v_parallel_line (m)
print “7 **,“m, *|”)

So, let us define an argument in each of the functions, as shown :
3
4.
5. draw_hline(10)
6
7.
8
9
1

in Fig 3.34. Arguments are variables and we can name them
anyway we want, as per the rules defined by Python. As you
might have observed that whenever the function is called,
rather than a variable, a value is being passed. This way, the
value is assigned to that argument in the function and is used
inside the function. The output is same as that of Fig 3.33. Try it
and experience it yourself.

. draw_v_parallel_lines(26)
. draw_v_parallel_lines(26)
. draw_v_parallel_lines(26)
. draw_v_parallel_lines({26)
To make our functions more dynamic, why not use the argument | 10.draw_hlines()

portion of a function, to its potential. Let's extend the number Fig 3.34 - Function with Single
of arguments and also allow the functionality to print the Argument
character which is also passed in the argument. This way, each

function now, accepts a character and a number and the function will display accordingly, as
shown in Fig 3.35.

Note that, in both the functions, the argument sequence is not the same. This is to emphasize
that sequence of arguments is the choice of the developer. But, good programming technique is to
stick to the same sequence this way; fewer errors are encountered and are easier to call the
function without referring to the function, again and again. The important aspect is the order of
arguments defined in the function, should be the same while calling the function.

1. def draw_hline (n,o):
2. print(o*n)
3. def draw_v_parallel_lines (l,m):
: ae ; 1. Lof_num = [7,8,9,10,11]
4. print( St’, © *,*m, |”) 5. def lict .
5. draw_hline(10, ‘’) ‘9 GEES —
6. draw_v_parallel_lines( ‘| |’,24) 4, { if niget5)
4 or lin range 4
7. draw_v_parallel_lines(‘| |’,24) | Output ERS ‘Output
. , 5 sum += L_of_num [I] P
8. draw_v_parallel_lines(‘| |’,24) —————— 6 2 ari
a return
9. draw_v_parallel_lines(‘| |’,24) i Hl a i : e
10.draw_hlines(10, ‘=’) ee 2 AMELIE Sump s))
Fig 3.35 - Sample code and output of functions with Fig 3.36 - Sample code and output of
multiple arguments functions with multiple arguments

117
3.11.2 Function Returns Result

Function is not always, about displaying or printing. Functions are also used to solve an equation
and return the result. This is done by using ‘return’. For example, the function in the Fig 3.36
sums up the elements of a list and returns the value, which is printed in the main program. The
point to note is that a function can return a single value only. A good practice is to enclose the
variable or value in ‘()’ after return.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u3-3.12$pause_text$, 11, 3, $pause_text$Programming Fundamentals$pause_text$, $pause_text$3.12$pause_text$, $pause_text$Debugging$pause_text$, 15, $pause_text$21-26$pause_text$, $pause_text$3.12 Debugging

Bug, is an unanticipated error which is generally logical in nature. Some are simple, as we
discussed earlier in the example where we swapped the values of 2 variables. And to fix it we dry
ran the code. However, for complex ones which exist in a code having large number of lines of
code and many variables of various data types, manual dry-run will be tedious and hard. Hence,
the solution is to debug the code.

Debugger in IDE

In the Python IDLE menu, locate the Debug and select ‘Debugger’. Correspondingly, you will
notice a ‘Debug On’ message on the shell prompt before the cursor. Next, run your program anda
window titled ‘Debug Control’ will pop-up as shown in Fig 3.37 which allows you to monitor and
examine the defined variables and the corresponding values, after each instruction. The pop-up
window comprises of some buttons that will help you in debugging the code.

© Step button is the one that you will use initially, quite frequently; as it allows you to execute
the code line-by-line. Every time you press it, the next line of code will execute.

© Go button allows you to jump to the breakpoint directly. And after that you can press step

iteratively to seek the bug. aos
@ Over button is used when there is a | |stp|ove|ou|out

function call and you want to avoid it | cirtpy« <modsero

completely. This way, the function is fully

fod rund, ine $78: exec(ord, = locals) <j
executed and value is returned but the
debugger skips it.

© Out button is used, when you have

reached in a function and are examining it s
in debugger, but wants to skip the toeals at
remaining portion of the function and ie eee ‘builtins’ (built-in)>
come out of it. ae TANEy onesyeaae 4-1.py’
Besides this, there are some checkboxes as same? ah rrr

well. ‘Globals’ and ‘Locals’ reflect the global Pes Ree

and local data respectively. ‘Source’ is the file, | {°"? i

currently running in the debugger. Lastly, | * 3 J

‘Stack’ highlights the function currently
executed in the debugger.

Fig 3.37 - ADebug Control

118
1. x=5

2. y=3

3. temp =0

4. print (‘Values of x: ’,x,‘and y:’,y)

5. print (“Lets’s Swap the value of x & y”)
6. temp =x

7. y =temp

8. x=y

9.

print (‘Values of x: ’,x,‘and y: ’,y)

Fig 3.38 - Breakpoint in code of Fig.3.11

The most important element, we have
kept for the end, the Breakpoint. A
breakpoint is the line in the code which
needs close examination, so the debugger
will make a stopover there definitely.
Although there may be multiple
breakpoints, and debugger will make a
stopover on each one of them. To assign a
breakpoint is quite easy. After activating
the debugger, just right click on the line of

code, you want to set as a breakpoint and
select ‘Set Breakpoint’. The said line will
be highlighted yellow and is now marked as
a breakpoint. For every breakpoint, you

LT (5 xi

I Stack I~ Source
| swo|ove lot] ost| socts IF Guba

¢11-Lpy:9: <module>()

Locals
_annotations_ {}
_builtins_ <module ‘builtins’ (built-in)>
_doc_ None
_file_ ‘C:\\W\Python\37-32\\\\c 11-1 .py’
_laoder_ <class '_fozen_importlib.Builtinimporter’>
_name_ “main”
_Ppackage_ None
_spec_ None
temp 5
x 5
y 5

iat

Values of x: 5 and y: 3
Lets’s Swap the values of x &y

Fig 3.39 - Values of variables ina Debug Control
Window at defined breakpoint

want to set, repeat the same process on the lines of codes, you want to examine. Next, run and
debug your code. To clear the breakpoint, right click on the highlighted line and select ‘Clear

Breakpoint’.

For better understanding, let’s revisit the earlier code of example Fig 3.11 as an example
scenario. Here, we set the breakpoint on the line, where we doubt the values are not as expected
and need to examine it for confirmationi.e. line 7, as shown in Fig 3.38.

As soon as we run and start to step-over the code, the values of the variables are initialized and

are shown in the Fig 3.37.

However, when we reach the breakpoint, we observe the values of the variables and get a
confirmation about the bug, as shown in Fig 3.39. The corresponding output on the shell is also

visible.

Python Debugger (pdb)

Python provides a debugger library namely Python Debugger (pdb). From the command prompt,
you may execute the program with ‘pdb’ parameter, by giving the command:

119

> Python-m pdb swap_var. py

Adding '-m switch’ allows python to
run the imported module as script.
Thereafter, you can execute through
the code line by line using ‘step’ or
‘next’ command, as shown in Fig 40.

You may assign breakpoints via ‘break
“line_number” ', like break 7 can be
typed in to inspect line 7, in our
example. Subsequently, if ‘continue’
command is used, the debugger will
go directly to the breakpoint. For
convenience and clarity, ‘list’
command is used in Fig 41, such that
defined breakpoint and effect of Fig 3.40 - Executing code from Command Prompt
continue command can be shown
along with the code, simultaneously.

(Pdb) break 7 «=
Breakpoint 1 at c:\python37-32\swap_var.py:7
(Pdb) list =
iL x= 5
y =
-> temp = @
print( "Values of x: ",x," and y: ‘,y)
print("Let's Swap the value of x & y")
temp = x
y = temp
x= ¥
print('Values of x: *,x," and y: ‘,y)

10
11
(Pdb) continue «
Values of x: 5 andy: 3
Let's Swap the value of x & y
> c:\python37-32\swap_var.py(7)<module>()
= temp

Fig 3.41 - Break point set from Command Prompt

120
Alternatively, Python also gives the option to import pdb in the code, as the first line of the
program. When the program executes, the debugger stops at the first line. Next, ‘step’ command

can beused.

You may assign breakpoints in the code, using ‘pdb.set_trace()' instruction. As soon as the
program executes, it stops on the very first line after ‘pdb.set_trace()' instruction allowing the
code to be inspected and executed line-by-line, as shown in Fig 42.

Thereafter, you may type in ‘step’ on the shell to execute the code line by line. Fig 43 shows the
similar sequence of commands that were executed from command prompt, as reflected in Fig 41.

Fig 3.42 - Sample code having pdb in code

Values of x:
Let's Swap the
> c:\python37-32\swa ule>()
-> temp = x
(Pdb) lis
3 y-3
4 temp = 0
5 print ("Values of x: ',x,' and y: ',y)
6 print ("Let's Swap the value of x & y")
7 ree ()
g >
9 %
10 x= ¥
11 print ("Values of x: ',x,' and y: ',y)
(EOF)
(Pdb) next
> G:\python37-32\swap_var.py (9) <module> ()
-> y= temp

&] Ip Fig 3.43 - Debugging code in Python Shell

~

Debugging via print statements

While writing a program, the first statement you will learn is how to print and if used adequately is

the easiest way to debug a

program. By placing ]||* 7
multiple print statements (24 =0
thoughtfully, a smooth bprint ("value f£ x: ',x,' and y: ',y)

wee print ("Let' Swap the value f x & y")
traceability of any bug can | Sem) aa
be achieved. In Fig.44, we |||print (‘value ',x,' and y: ',y,' and temp: ', temp)
have placed multiple print }|/¥ = "emp Wg ; .

4 print ('Values of x: ',x, and y: ',y,' and temp: ', temp)

statements to display the ||/x = y
x, y and temp variables, |print ("Values of x: ',x,' and y: ',y,' and temp: ', temp)

after each statement
where we are assigning Output
new values to any of the
said variables. The
corresponding output
allows us to identify the
bug.

Values of x: 5 andy:
Let's Swap the value of x & y
Values of x: 5 and y: 3 and temp: 5
V:
¥

on

Values of x: 5 and 5 and temp:
Values of x: 5 and 5 and temp: 5

Fig 3.44 - Debug using print statements

121
Python also provides ‘assert’ keyword which just like a boolean checks for a condition and returns
True or False. If the assert statement is True, the staement will execute normally otherwise an
‘AssertionError’ is returned. Mainly, assert is used to locate logical bugs in code, or any illogical
suppositions are taken into consideration. For example, if there isa typing error or miscalculation
of multiplying the number with a negative number, in the code as shown in Fig. 45; then using
assert before output can help in pinpointing the error.

x= 5 # initialize
x = 5 * -1 # may be typing error

Output assert x> 0
AssertionError

Fig 3.45 - An Assert example

Tip

You can type in ‘help’ on the shell prompt, at any point in time and a list of available debugging
commands will be available. You may type in specifically the ‘help “command_name” ' for further

guidance. Like help step’.
(Pdb) _help. step
s(tep)

Take input from the user which
determines the height of the diamond
and print a filled diamond (#).

Execute the current line, stop at the first possible occasion
(either in a function that is called or in the current

function).
{ ind Activity 7)

Write a turtle graphics code to
draw a Tic-Tac-Toe board.

| Activity 9 )

Take an odd number as input from the
user and draw aX’ with the help of a
character like '+'. The input number
defines the size of X' to be displayed.

Write a program to calculate how many
iterations it takes to subtract a small
number from a larger one, where both
the numbers are positive integrals.

h

122

e Aset of well-defined instructions which a computer can execute to solve a
problem is called a computer program.

When the program is executed, the program is loaded into main memory from
where one instruction at a time is fetched and provided to the processor which
executes it.

Computer Programs are developed in programming languages which provide the
development environment via set of rules and keywords to use.

Python is an open-source progractions are provided in code with the help of
conditional statements like 'if-elif-else’ statements.

To implement an iterative task, Python provides loops like the for-loop to
accomplish the said task effectively and efficiently with lesser lines of code.

Turtle graphics provides functions to design basic drawings and two dimensional
geometrical shapes.

> With the help of a library we can produce result, with just one line of code,
rather than writing our own tens of lines of code.

Functions help in separating the code which is frequently occurring, this way the
written function can be called in a single statement, rather than writing the
same code again and again.

The variable inside a function is a local variable and its scope is limited inside the
function only, whereas variables in the main program are global variables and its
scope covers the whole program.

© Arguments can be passed to functions for more dynamicity of the functionality.

Function can return the result of the task it performed in a single value.

Python provides a data type of List, which is alterable and can contain many
values.

Bug, is an unanticipated error which is generally logical in nature.

Debugger allows examining the defined variables and the corresponding values,
after each instruction.

A breakpoint is the line in the code which needs close examination, so the
debugger will make a stopover there definitely.

123$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u4-intro$pause_text$, 11, 4, $pause_text$Data and Analysis$pause_text$, $pause_text$intro$pause_text$, $pause_text$Unit introduction and learning outcomes$pause_text$, 16, $pause_text$30-31$pause_text$, $pause_text$Data and Analysis

cl After completing this lesson, you will
\ be able to:

© relate the role and importance of model building with their real-world applications.

© understand and explain experimental design in data science.
© analyze pre-existing datasets to create summary statistics and data visuals (such as bar
charts, pie charts, line graphs, etc.)

127
UNIT INTRODUCTION

Data analysis is a process, where data is cleaned, explored, and summarized, providing insights
and information for the construction of statistical models to make predictions or draw inferences
about real-world phenomena. The procedure helps to reduce the risks inherent in decision-
making by providing useful insights and statistics. It is often presented in the form of charts,
images, tables, and graphs.

Asimple example of data analysis is whenever we decide in our daily lives by evaluating what has
happened in the past or what will happen in the future if we make the decision in the same way?
Basically, this is the process of analyzing the past or future and making a decision based on that
analysis.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u4-4.1$pause_text$, 11, 4, $pause_text$Data and Analysis$pause_text$, $pause_text$4.1$pause_text$, $pause_text$Statistical Modeling$pause_text$, 17, $pause_text$31-35$pause_text$, $pause_text$4.1 Statistical Modeling

Statistical modeling is the use of mathematical
models and statistical assumptions to generate
sample data and make predictions about the real
world. A statistical model is a collection of
probability distributions on a set of all possible
outcomes of an experiment. Data in a model has a
relationship between two or more variables. For
example, in a science experiment you collect
some data about the height and weight of some
specific group of students. You represent the
students’ weight by variable x and students’
height be variable y. After plotting the values, Students’ weight
you find the relationship y = 5x + 2. It shows that Fig 4.1 - Statistical Modeling
variable y is a dependent variable because it is
dependent on variable x. Figure 4.1 shows this
relationship graphically.

Students’ height

Statistical modeling is described as the mathematical relationship between random and non-
random variables

4.1.1 Use cases for statistical modeling

Ause case is a methodology used in system analysis to identify, clarify, and organize a system. A
data science use case is a concrete real-world task to be solved using the available data. A use
case is a description of how the users who use the system will perform tasks or achieve the goal.
In the framework of a particular company, many variables are analyzed using data science
techniques in the context of the company's specific industry. Data science use cases can be a
problem to be resolved, a hypothesis to be checked, or a question to be answered. Essentially,
doing data science means solving real-world use cases.

128
Although the content of each use case will likely be very different, there are some common things
to always keep in mind:

© Data science use case planning is outlining a clear goal and expected outcomes, understanding
the scope of work, assessing available resources, providing required data, evaluating risks, and
defining KP I(key performance indicators) as a measure of success.

© The most common approaches to solve data science use cases are forecasting, classification,
pattern and anomaly detection, recommendations, and image recognition.

@ Some data science use cases represent typical tasks across different fields, and you can rely on
similar approaches to solve them, such as customer churn rate prediction, customer
segmentation, fraud detection, recommendation systems, and price optimization.

4.1.2 How to Solve a Data Science Case Study?

The answer to this question varies from case to case. It depends on the company's business
strategy, and on the core of the case study itself. However, the following points can be helpful to
outline a general roadmap to follow with any data science use case:

1. Formulating the right question: This first step is reviewing available literature.
2. Data collection: At this step, we conduct a data inventory and gathering process.

3. Data wrangling: The data is cleaned, preprocessed, transformed, manipulated, and mapped
from its raw form into a more suitable format.

4. Data analysis and modeling: The cleaned data is analyzed from the standpoint of its current
status, then fit intoa selected predictive statistical model.

5. Result communication: It includes sharing the most important findings and ultimate
conclusions with management, shareholders, and any other involved parties.

Some examples from the real life asa case study areas follows:

@ Record of Production Goods and Services: Production analysis may help in improving the
quality.

© Stock Market Data Analysis: Investors and consumers can get help from predictive analysis of
existing data of stock market.

@ Weather Forecasting: It could be helpful for aviation, agriculture, mountaineering, and
businesses.

@ Medical Records: Data obtained and analyzed at healthcare organizations could be helpful for
medical research and timely diagnosis of diseases.

@ Sales Tracking: A good data analysis helps to plan next strategy model to prevent loss and get
profit.

© Population Record: The analysis of population data is helpful for government and other
organizations for better planning and distribution of resources.

129
© Educational Data: It helps in better planning of educational resources for students and
teachers.

© Natural Disaster Prediction: It helps the people to take preventive measures against
earthquakes, floods, landslides, snowfall, cyclones, and other natural disasters.

@ Pandemic Analysis: It helps in controlling the pandemic and taking preventive measures
timely.

Asample case study about weather forecasting:

Weather conditions play significant role in our daily life, from dressing to travelling, planning
activities and events etc. Unfavourable weather conditions can cause damage to life and
properties. The following are steps that how predictive analysis about weather forecast can be
performed and would be helpful in our real life.

1. Formulating the right question: The existing data about the comparable
weather situations will be analyzed and reviewed. You can observe from your past
experiences that which weather conditions are likely to occur before a rainy day, a
sunny day or otherwise.

2. Data collection: In this step you can collect data about temperature, amount
of rainfall, wind speed and direction, and barometric pressure. You can collect
this data by yourself for learning purposes, by using the thermometer, rain gauge,
compass, and barometer. For accurate data collection an existing data from
meteorological department is acquired.

8 ,| 3- Data wrangling: At this stage the collected data will be rearranged, processed,
ag @% and grouped for the next stage. The data will be cleaned by removing duplicate
values, impute missing values etc. 2

4. Data analysis and modeling: The cleaned data will be fitted to some statistical
model for analysis.

5. Result communication: The accuracy of our results obtained

from the statistical model will determine its reliability. Such models are trained
on sample data and can be used to predict the weather condition. For example,
when we give some new data about temperature, amount of rainfall, wind speed
and direction, atmospheric pressure to this model, it will give us the prediction that how likely be
the weather considering this new data.

4.1.3 Statistical modeling techniques

Data gathering is the foundation of statistical modeling. The data may come from the cloud,
spreadsheets, databases, or other sources. There are two categories of statistical modeling
methods used in data analysis: Supervised learning and unsupervised learning.

130
Supervised machine learning Unsupervised machine learning

Fruit

a
Fruit

© @s:
ee
(Supervised Predictive

= =>
wo =
Not —5 [Unsupervices] _,
Fruit learning

Not ai

Ce
a> rt et
Fig 4.2 - Supervised and Unsupervised machine learning

Ge

Supervised learning

In the supervised learning model, the algorithm uses a labeled dataset for learning, with an
answer key the algorithm uses to determine accuracy as it trains on the data. For example, if you
give a dataset of fruit and vegetables with labels “Fruit” and “Not Fruit”. The model will learn
from the input data and labels that how does a fruit or vegetable should look like. Then if you give
it some fruit or vegetable without label, it will recognize it and assign it the correct label.
Supervised learning techniques in statistical modeling include regression model and classification
model.

Regression model:if the result, label, or outcome of a model is continuous value then it will be
called regression. The most common regression model is a linear model. A linear regression model
is a mathematical equation that allows us to predict a response for a given predictor value. The
variable which is used for prediction is known as independent variable(x) and the variable to be
predicted based on the value of variable x is known as dependent variable(y). In simple linear
regression the equation of the line is y = mx + b, where mis the slope and bis the y intercept. If the
values of independent variable is plotted along the x-axis and the values of dependent variable
are plotted along the y-axis and a line is drawn then the intercept and slope will be as follows:

Intercept: It is the point where the graph line meets the y-axis. It is also called y-intercept.

Slope: It is calculated by the term rise/run where rise is the distance from the x-axis to the y-
intercept, andthe run is the distance from y-axis to the y-intercept.

y-axis

y-intercepty, | pe
> x-axis

Fig 4.3 - Slope and Intercept

131
Classification model: If the result, label, or outcome of a model is a discrete value then it will
be called classification. For example, if we predict that will a certain employ get raise in salary or
not then it will be classification example. But if we make a prediction that how much salary raise
an employee will get, based on some statistical data, it will be regression model.

PREDICTION
CAT

Labeled Data INPUT

BT

bos

wY

) € Ee}

Fig 4.4 - Supervised learning

Unsupervised learning

In the unsupervised learning model, the algorithm is given unlabeled data and attempts to
extract features and determine patterns independently. Clustering algorithms and association
rules are examples of unsupervised learning. K-mean clustering algorithms and reinforcement
learning algorithms are used in unsupervised learning. The term clustering means the group of
data items with maximum similarities. For example, to reduce the churn rate of customer a
telecom company observes the customers’ usage and divide them into three clusters, the
customers with long call duration, the customers with heavy internet usage, and the customers
with short calls and average internet usage. Now the company will give economical call rates to
the cluster of having long calls, and attractive internet packages to the customer with heavy
internet usage. The term association means how likely is to do second action if first action is done.
For example, in a supermarket customer 1 buys bread, milk, tea and tissues. Customer 2 buys
bread, milk, coffee, and eggs. Now if the customer 3 buys bread, then there are more chances
that he will also buy milk. In this example an association between bread and milk has been found.

K-means clustering: a
. 2 A A a»

The algorithm combines a Peay —> . ar
specified number of data points = on & £2
into specific groupings based on ) P HH? ® = SS
similarities. An example based on a. ss ——p> = —_> Oo r] |
the image could be a machine ® Oo, ‘ __ a Th
learning algorithm that instead of — O Algorithm
classifying by known labels

ying y Raw Data > a) ©
separates data into groups where oes i
members are similar as possible
SSH AT Mn Epa. Fig 4.5 - Unsupervised learning model

132$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u4-4.1.4$pause_text$, 11, 4, $pause_text$Data and Analysis$pause_text$, $pause_text$4.1.4$pause_text$, $pause_text$Build a statistical model using Python$pause_text$, 18, $pause_text$36-37$pause_text$, $pause_text$4.1.4 Build a statistical model using Python

You can build statistical models to
perform predictive analysis. Several
tools are available for this task such as
MS-Excel, Weka, R Studio and Python.
Many datasets are available on the Google Colaboratory
internet. _www.kagsle.com and
https://github.com/ are the most
popular platform to download various
datasets. However, to create your
experimental statistical model you d

don't need to download any dataset. Fig 4.6- Build a statistical model using Python
You can create your own dataset by
generating some random numbers by using python code. We will plot these numbers on a linear
graph by using correlation coefficients y= mx +c (y =3x +4, where x will also be generated
randomly) using slope and intercept. You could write python code in your favorite IDE if you
already had installed any, else you can open browser on the computer and type the URL
https://colab.google/ and press enter key. The online compiler for Python will open, click on
“Qpen Colab” button on the top right corner of the browser window ( See Figure 4.6)

« > @ 23) colab.research.google.com/dnve/1 Y¥MobOUebOuiete aoe ounuo:ia®d
& Tios Datasets
co : El comment 2% Share Cm)
File Edit View Insert Runtime Tools Help» All’changes saved
nAM
= cod: Text ~ | @colabat
= files ci «| + cog Y pink  Colal a
tipscav x mnist te --*
Q tf B o @ rene as
nd aad Sinntnie tant iin fom 1 to 10 of 244 (rie) (0
wy ® entries eaeess) Ue
oe total_bill tip sox smol
7 o 1699 101 Tamale No
Fy mm cample_data 10.34 1.86 Mae No
= B tps.csv 21.01 3.b Male No
2368 331 Mae No
24.59 3.51 Female No
2529 471|Male No
8.77 2 Mas ‘No
2688 312 Male No
<> 45.04 196|Mae Nu
1478 3.23 Mac No
1} yi r
Show[10_~] per page
=) Disk a 81.41 GB avaliable | ss ay Ee z
~ Connected to Python 3 Google Compute Engine backenc ® x
Fig 4.7 - Google Colab Notebook to execute Python code online

To explore more tools to build statistical model using python following are some useful links to download
Weka and R Studio:
https: //www.weka.io

https: //www.rstudio.com/tags/rstudio-ide

133
Type the following code in the browser window:

. #|lmport necessary libraries

. import numpy as np

. from sklearn.linear_model import LinearRegression
. import matplotlib.pyplot as pit

1

2

3

4

5. #Generateasmall dataset
6. np.random.seed(42)
7. X=2*np.random.rand({100, 1)

8. y=4+3%*X+np.random.randn(100, 1)

9. #Create and fit the linear regression model

10. model = LinearRegression()

11. model. fit (X, y)

12. # Make predictions on new data points

13. X_new =np.array([[0], [2]])

14. y_pred =model.predict(X_new)

15. # Plot the original data and the linear regression line
16. plt.scatter(X, y, label="Original data’)

17. plt.plot(X_new, y_pred, 'r-', label='Linear regression line’)
18. plt.xlabel(X’)

19. plt.ylabel('y’)

20. pit. legend()

21. plt.show()

Click the Run button or press Ctr+E keys, the linear regression graph will be fitted on newly
generated data set. See Figure 4.8.

Output 114/ @ Orginal data e
Linear regression line) s

0.00 025 0.50 0.75 1.00 1.25 0.25 1.75 2.00

Fig 4.8 - Linear regression graph

134$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u4-4.2$pause_text$, 11, 4, $pause_text$Data and Analysis$pause_text$, $pause_text$4.2$pause_text$, $pause_text$Experimental Design in Data Science$pause_text$, 19, $pause_text$38-44$pause_text$, $pause_text$4.2 Experimental Design in Data Science

Experimental design is about precise planning and design to ensure that you have the appropriate
data and design for your analysis or studies so that erroneous conclusions can be prevented.

4.2.1 Experimentation in data science as a tool

Experimental design is a tool or technique used to organize, conduct, and clarify the results of an
experiment efficiently. It leads to the important factors that must be investigated. An experiment
will produce precise and trustworthy results if you select the right sample size and plan it
carefully. Experimental design is used in many disciplines like engineering, psychology,
agriculture, and medicine.

Experimental Design Flow

In data science, the experimental design flow often adheres to a standardized procedure to
guarantee careful preparation, execution, and evaluation of experiments. Here is a general
description of the data science experimental design flow. It will indicate what the research
question is. Clearly define the research topic or problem statement that your experiment will
§ttempt to solve. This will serve as the design's compass throughout.

+ Develop Hypotheses: The first step is developing hypotheses which will clarify the differences
© and correlations between various variables involved inthe experiment.

+ Find the variables: In this step you must decide which variables will be fixed and which will be
changed. The fixed variables will be called independent variables. The values that will change
according to fixed variable will be called dependent variables. For example, if the salary of the
person will be higher for the employees with more work experience, then years of experience
will be independent variable and salary will be dependent variable. You should also consider
other potential confounding factors that might need to be taken into consideration in this case
the skill type of an employee can also affect the salary. For example, employees having C++
programming skills might be paid higher than employees having Java programming skills.

+ Determine the Experimental Design: Choose an appropriate experimental design according
to the nature of research and available resources. Factorial designs, randomized block
designs, totally randomized designs, and more are examples of common designs. Each design
has its own benefits and factors to consider. (The details of these experimental designs is
beyond the scope of this book.)

+ Calculating the Needed Sample Size: Calculate the necessary sample size to generate
appropriate statistical results and identify their significant effects.

* Random Assignment and Selection: To produce more accurate results choose random
samples. It ensures that groups are identical in there is no bias. It will ensure that any change in
dependent variable is purely based on the change in independent variable.

+ Carry out the experiment: After taking careful sample size follow the instructions and gather
the data. While collecting data about the samples, you should strictly follow the defined

135
methodology.

Fig 4.9- Experimentation in data science as a tooll

« Data Analysis: Use the collected data for appropriate statistical analysis to evaluate the
hypotheses and develop conclusions. Depending on the experimental design and research
issue, this may require different procedures including hypothesis testing, regression analysis,
ANOVA, and other statistical methods. ANOVA (analysis of variance) is a statistical test for
detecting differences in the group means, when there is one dependent variable and one or

© more independent variable.

+ Interpreting and Drawing Conclusions: After data analysis you will reach to the conclusion.
© Observe the results carefully and consider any practical factors which might affect the results.

+ Discuss and Report: Give a clear and concise presentation of the design of the experiment,
methodology, findings, and conclusions. To enable reproducibility and transparency, the
experiment should be thoroughly documented. In this way if the same experiment is repeated
by different group of data scientists, it will produce more or less the same results.

Principles of Experimental Design

The fundamentals of this design determine whether an experiment is successful. These principles
of experimental design consist of:

Principle of Randomization: According to this principle you divide the people into various
treatment groups randomly. The randomization technique ensures that there is no bias or
preplanned grouping for example some groups might have people with one capability and others
might have some other strengths or weaknesses, such grouping cannot provide accurate results.
Therefore, groups should be decided randomly. For example, if we conduct an experiment about
the effectiveness of a new medicine for asthma. There are 100 patients. The principle of
randomization means we must randomly make the two groups of patients. 50 patients will be in
each group. Some people in the first group might have sever asthmatic problem while the other
might have less chronic condition.

Principle of local Control: Acontrol group is a group that has not received any treatment; hencea
control group is used to compare the treatment group's findings to its outcomes. This approach
guarantees that the treatment is the reason that any other factors are to blame for the outcomes.
In our example we will add the new medicine to one group and the other group will be treated

136
with their regular medication. The group which will not be given the new medicine is called
control group.

Principle of Blocking: Grouping participants according to a particular trait that could have an
impact on the results is known as blocking. This principle makes sure that the results aren't
affected by group differences. For example, the patients belongs to two different genders, male
and female. So we can make two blocks, one for women and other for men. Suppose there are 56
women and 44 men, we will make two groups of women 28 each and two groups of men 22 each.
One group of 28 women and 22 men will be treated with new medicine while the other group of 28
women and 22 men will be treated with their regular medicines.

Principle of Replication: If you repeat the experiment again and again, it is called replication.
The replication ensures that results are reliable. This principle ensures that experimental
outcomes are not coincident, erroneous or a result of some randomness. In above example if we
get the results that new medicine is more effective than the previously used medicines, then
different data scientists should repeat this test for new medicine, before finally declaring it
effective. Because there might be some coincidence, or patients taking the new medicine might
have some psychological impact of taking new medicine. Therefore, for principle of replication
ensures that these experiments should be repeated with different group of patients, may be from
some other demographic background. If the medicine gives the same results repeatedly then we
can declare that the new medicine is more effective.

4.2.2 Correlation and causation

Correlation describes an association between different Rune OLREF Battery
types of variables. It is a statistical measure of the degree
to which changes to value of one variable predicts the "4 ™
change in the value of other variable. It is a statistical sian causation
indicator of the relationship between variables. These
variables change together which means they co-vary. But
this covariation is not necessarily due toa direct or indirect
causal link. a
‘ : « . Computer shuts Video player won’t

Causation means that changes in one variable brings about work
changes in the other. There is a cause-and-effect

8 . . . Fig 4.10 - Correlation and causation
relationship between variables. The two variables are

correlated with each other and there is also a causal link
between them. Acorrelation does not imply causation, but causation always implies correlation.

For example , a smart phone user complains, “Whenever | try to send text message, my phone
lags..” Aquick look at the smartphone confirmed that there were five game apps open at the same
time plus Facebook and YouTube. The act of trying to send a text message wasn't causing the
lagging, the lack of RAM was causing the phone to lag. But the user immediately connected it with
the last action she was doing before the lags. She was implying a causation where there was onlya
correlation.

137
4.2.3 Population and Random Sample

Population and random sample are the terms used in
statistics. Population is a complete collection or set of
similar items or events, which are of interest or under
consideration regarding some problem or experiment.
Therefore, a population is a complete set of people
with a specialized set of characteristics.

Whereas, a random sample is a subset of population.
each member of the population has an equal chance of Population

being selected as a sample. A population and random | Fig 4.11 - Population and Random Sample
sample is shown in Figure 4.11.

4.2.4 Parameter and Statistic

Parameter is a number or quantity in statistical population, that describes an aspect of entire
population. While a statistic isa number or quantity that describes characteristics or an aspect of
a sample. Parameters are the key things we want to learn about, they are usually unknown.
Sample’s statistics give us estimates for parameters. There will always be some uncertainty about
how accurate estimates are. More certainty gives us more useful knowledge. For every parameter
we want to learn about we can get a sample and calculate a sample statistic, which gives us an
estimate of the parameter. Some Important Examples are:

Table 4.1 - Parameter and Statistic

Parameters Statistics

Average income for Pakistan. Average income for government
employees in Pakistan.

Mean weight of Persian cats. Mean weight of 100 Persian cats.

Proportion of all people who prefer soft | Proportion of random sample of 500

drinks. persons who prefer soft drinks.

Standard deviation of all the Standard deviation of a random sample

transaction times in the state bank. of 1000 transaction times in the state
bank.

Tip

A parameter is a fixed, unknown numerical value, while the statistic is a known number and a
variable which depends on the portion of the population.

138
Figure 4.12 shows the difference between PARAMETERS STATISTICS
parameters and statistics.

Mean, median and mode are different types Data collected from Data collected from a sample
entire population of the group being studied

of averages used to represent typical
values in a population. Therefore you can
say that the mean value of a population is
parameter while the mean value of a
sample is statistics. Some examples of
parameters and statistics are as follows:

The typical age of people in a country

The typical profits of a company

The typical range of an electric car

4.2.5 Data collection methods

Data collection is the process of collecting, measuring and analyzing different types of
information using a set of standard validated techniques. The main objective of data collection is
to gather information-rich and reliable data, and analyze them to make critical business
decisions. Once the data is collected, it goes through a rigorous process of data cleaning and data
processing to make this data truly useful for businesses. There are two main methods of data
collection in research based on the information that is required, namely:

© Primary Data Collection
@ Secondary Data Collection
Primary Data Collection Methods

Primary data refers to data collected from firsthand experience directly from the main source. It
refers to data that has never been used in the past. Here are some of the most common primary
data collection methods:

Interviews

Interviews are a direct method of data collection. It is simply a process in which
the interviewer asks questions, and the interviewee responds to them. It
provides a high degree of flexibility because questions can be adjusted and
changed anytime according to the situation.

Observations

In this method, researchers observe a situation around them and record the
findings. It can be used to evaluate the behavior of different people in controlled
(everyone knows they are being observed) and uncontrolled (no one knows they
are being observed) situations. This method is highly effective because it is
straightforward and not directly dependent on other participants. For example,

139
a person looks at random people that walk their pets on a busy street, and then uses this data to
decide whether or not to open a pet food store in that area.

Surveys and Questionnaires

Surveys and questionnaires provide a broad perspective from large groups of
people. They can be conducted face-to-face, mailed, or even posted on the
Internet to get respondents from anywhere in the world. The answers can be yes
or no, true or false, multiple choice, and even open-ended questions.

Focus Groups

A focus group is similar to an interview, but it is conducted with a group of people
who all have something in common. The data collected is similar to in-person
interviews, but they offer a better understanding of why a certain group of
people thinks ina particular way. However, some drawbacks of this method are lack of privacy and
domination of the interview by one or two participants. Focus groups can also be time-consuming
and challenging, but they help reveal some of the best information for complex situations.

Oral Histories

Oral histories also involve asking questions like interviews and focus groups.
However, it is defined more precisely, and the data collected is linked toa single
phenomenon. It involves collecting the opinions and personal experiences of
people ina particular event that they were involved in. For example, it can help
in studying the effect of a new product in a particular community.

Secondary Data Collection Methods

Secondary data refers to data that has already been collected by someone else. It is much more
inexpensive and easier to collect than primary data. While primary data collection provides more
authentic and original data, there are numerous instances where secondary data collection
provides great value to organizations.

Here are some of the most common secondary data collection methods:

Internet

The use of the Internet has become one of the most popular secondary data ->
collection methods in recent times. There is a large pool of free and paid
research resources that can be easily accessed on the Internet. While this
method is a fast and easy way of data collection, you should only source from
authentic sites while collecting information.

Government Archives

»— | There is lots of data available from government archives that you can make use
E24 of. The most important advantage is that the data in government archives are
authentic and verifiable. The challenge, however, is that data is not always

readily available due to several factors. For example, criminal records can come

140
under classified information and are difficult for anyone to have access to them.
Libraries

Most researchers donate several copies of their academic research to libraries.
You can collect important and authentic information based on different
research contexts. Libraries also serve as a storehouse for business directories, NING Al
annual reports and other similar documents that help businesses in their Ua Tat
research.

Dt ANTS

4.2.6 Real world experimentation examples

Facebook A/B testing: A/B testing, also known as split testing, is a method used by companies like
Facebook to compare two versions of something to figure out which one performs better. In the
context of Facebook or other online platforms, this often involves testing different versions of a
webpage, app feature, or advertisement to see which one leads to better results.

AirBnB uses data science to help renters set their prices: Airbnb uses statistical
experimentation, such as A/B testing, to enhance its platform and user experience. For instance,
when testing a new feature like a redesigned booking flow ora different search algorithm, Airbnb
would create two versions (A and B) and randomly assign users to each group. By collecting and
analyzing data on user interactions, conversion rates, or other relevant metrics, Airbnb can
determine which version performs better.

This data-driven approach allows Airbnb to make informed decisions about implementing
changes that positively impact user satisfaction, booking rates, or other key performance
indicators. Through ongoing experimentation, Airbnb continuously refines its platform, ensuring
that updates are based on empirical evidence rather than assumptions, ultimately contributing
toa more effective and user-friendly service.

YouTube and statistical experimentations: YouTube utilizes statistical experimentation to
improve user engagement, content discovery, and overall user experience. A/B testing is one of
the key methodologies they use. For example, when introducing a new recommendation
algorithm or modifying the layout of the platform, YouTube may create two versions (Aand B) and
randomly assign users to each group. YouTube collects data on user interactions, such as click-
through rates, watch time, and user feedback, to evaluate the performance of each version. By
comparing metrics between the control group (A) and the experimental group (B), YouTube can
make data-driven decisions about the effectiveness of the changes. This iterative process allows
them to fine-tune algorithms, recommend more relevant content to users, and optimize features
to enhance overall satisfaction.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u4-4.3$pause_text$, 11, 4, $pause_text$Data and Analysis$pause_text$, $pause_text$4.3$pause_text$, $pause_text$Summary statistics and data visuals$pause_text$, 20, $pause_text$44-46$pause_text$, $pause_text$4.3 Analyze pre-existing datasets to create summary statistics and data
visuals. (bar charts, pie charts, line graphs, etc.)

To analyze a dataset a series of steps is involved. By following all those steps, you can extract
meaningful insight and information from the data. These steps include:

141
© Data exploration

© Data cleaning

You can eliminate unwanted data to get more
meaningful insight. Summary statistics are calculated
to understand the tendency(how closely similar is data)
and dispersion(how scatter is the data). After
computing, mean, median, mode you will calculate
count and frequently etc. After all these steps of data
exploration, data cleaning, calculation of summary
statistics, data will be ready for visualization. Various
diagrams/tools are used for data visualization like
charts, graphs, boxplots etc. various graphs are shown
in Figure 4.13.

Fig 4.13 - Bar charts, Pie charts,
Line graphs

4.3.1 Data products (charts, graphs, statistics)

Adata product is a tool that uses data to help businesses to improve their decisions and business
processes. Data products, in turn, leverage the results of data analysis to automate processes,
provide real-time recommendations, or deliver data-driven services to users or organizations.

In simple words, data analysis is the process of deriving insights and knowledge from data, while
data products are the applications or tools that use those insights to deliver value to users.
Together, they form the core of data science, enabling organizations to harness the power of data
for decision-making and innovation.

ln oe | |e
eee |! el

Gat

Fig 4.14. Various charts and graphs

4.3.2 Data Visualization

Data visualization is the graphical representation of information and data. By using visual
elements like charts, graphs, and maps, data visualization tools provide an accessible way to see

142
and understand trends, outliers, and patterns in data.
Additionally, it provides an excellent way for employees or
business owners to present data to non-technical audiences
without confusion.

In the world of Big Data, data visualization tools and
technologies are essential to analyze massive amounts of

information and make data-driven decisions.
Fig 4.15 - Charts, Graphs, Maps$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g11-u4-4.3.3$pause_text$, 11, 4, $pause_text$Data and Analysis$pause_text$, $pause_text$4.3.3$pause_text$, $pause_text$Data analysis through Python$pause_text$, 21, $pause_text$46-53$pause_text$, $pause_text$4.3.3 Data analysis through Python

In today's world, a lot of data is being generated daily. And sometimes ee, See

to analyze this data for certain trends, patterns may become difficult Python

if the data is in its raw format. To overcome this data visualization

comes into play. Data visualization provides a good, organized ce

pictorial representation of the data which makes it easier to

understand, observe, and analyze data. Python provides various

libraries that come with different features for visualizing data. All | Fig 4-16 - Data analysis
these can support various types of graphs. through Python __]

Dataset of Tips in arestaurant (Tips.csv)

Tips database is the record of the tip given by the customers in a restaurant for
two anda half months in the early 1990s. It contains 6 columns such as total bill,
tip, male/female, smoker, day, time, size.

You can download the tips database from the Internet (https://www.mongodb.com_or
https: //www.kaggle.com/datasets/jsphyg/tipping) To analyze dataset or database in Python
you need to install certain libraries. Pandas is the most important library to install for data
analysis. Ton install pandas library the following is the command:

pip install pandas

To run the Python code you can use google colab as mention earlier in this unit. However, this time
you need to upload the dataset “tips.csv” to your google drive, so that Python code in colab
notebook can access it directly. You can see the dataset in the left pane of the browser in Figure
4.17.

Example Python Code is as following:
import pandas as pd

# reading the database

data = pd.read_csv("tips.csv")

# printing the top 10 rows
display(data.head(10))

143
fe: & Tips.Csv Dataset

Disk mr 81.45 GB avaliable

Output Fie Fat View insert Runtime Tools
= Files O x
e AGE ®
) » ae date
ce OR tioscsy
o
<>
&
=]

Help Cannot save change:

~ code + jen

© Lopyto Ome

total_pill

tip

° 16.99 1,01
1 10.94 1.66
2 21.01 3.50
3 28 3
4 2489 361
5 2529 471
6 a7T 200
4 2688 312
8 15.04 1,96
9 14.78 3.23

sex
Female
Male
Male
Male
Femaic
Male
Male
Male
Male

Male

smoker

No

$&s 8 6&5 8 EE

Fig 4.17 - Reading “Tips.csv” in google colab notebook

a
s

Roswe o ®
Feed Scola | a
* esgbouit
rine size fl
n Dine = 2
Diener 3
Dinner 3
vener 2
Dinner 4
Diener 4
Dinner 2
Diener 4
Dinner 2
Diener 2

Matplotlib: Matplotlib is an easy-to-use, low-level data visualization library that is built on
NumPy arrays. It consists of various plots like scatter plot, line plot, histogram, etc. Matplotlib
provides a lot of flexibility. To install this type the below command in the terminal.

Scatter Plot: Scatter plots are used to observe relationships between variables and uses dots to
represent the relationship between them. The scatter() method in the matplotlib library is used
to draw a scatter plot. In the browser window click on + Code button to type new piece of code
given below:

. import pandas as pd

. #reading the database

. #Scatter plot with day against tip

. #Adding Title to the Plot

SPN Xow Fw rnd =

9:
10. plt.xlabel(‘Day’)
11.
12. plt.show()

import matplotlib. pyplot as plt

data = pd.read_csv("tips.csv")

plt.scatter(data['day’], data['tip’])

pit. title("Scatter Plot")
#Setting the X and Y labels

plt.ylabel(Tip’)

Output
Scatter Plot
105
®
8 ry
® + 4 e
e 64 $ e e
8 @
44 3 3
24 3
&
&

Sun

Sat

Thur
Day

Fig 4.18 - Python Code

144

Line Chart: Line Chart is used to represent a relationship between two data X and Y ona
different axis. It is plotted using the plot() function. You can use the following code to make line
chart.

import pandas as pd Line Chart
import matplotlib.pyplot as pit OutpHE 01
# reading the database
data = pd.read_csv("tips.csv") 3
# Scatter plot with day against tip
plt.plot(data['tip’])
plt.plot(data['size’])

# Adding Title to the Plot
plt.title("Scatter Plot") 4]
10. # Setting the X and Y labels
11. plt.xlabel (‘Day’)

12. plt.ylabel( Tip’)

13. plt.show()

BSS Oe aS

50 400 150 200
Day

Fig 4.19 -PythonCode

Bar Chart: Abar plot or bar chart isa graph that represents the category of data with rectangular
bars with lengths and heights that is proportional to the values which they represent. It can be
created using the bar() method.

1. import pandas as pd —_

2. import matplotlib. pyplot as plt Bar Chart

3. #reading the database 10-

4. data =pd.read_csv("tips. csv")

5. #Bar chart with day against tip a

6. plt.bar(data['day'], data['tip’])

7. plt.title("Bar Chart”) a]

8. #Setting the X and Y labels ~ mn

9. plt.xlabel('Day’)

10.plt.ylabel( Tip’) 24

11.#Adding the legends

12.plt.show() 0 ae
Kay

Fig 4.20 - Bar Chart

Histogram: A histogram is basically used to represent data in the form of some groups. It isa type
of bar plot where the X-axis represents the bin ranges while the Y-axis gives information about
frequency. The hist() function is used to compute and create a histogram. In histogram, if we pass

145
categorical data then it will automatically compute the frequency of that data i.e. how often
each value occurred.

Histogram

1. import pandas as pd 70+
2. import matplotlib. pyplot as pit 60
3. #reading the database

4. data =pd.read_csv("tips. csv") 30)
5. #histogram of total_bills 405
6. plt.hist(data[total_bill’]) 30+
7. plt.title("Histogram") 20-
8. #Adding the legends

9. plt.show() e

0

Fig 4.21 - Histogram 4)"

Boxplot: A boxplot, also known as a box-and-whisker plot, is used to represent distribution of a
dataset. It provides a summary of key statistical measures, allowing you to visualize the central
tendency, spread, and identify potential outliers in the data. The boxplot() function is used to
compute aboxplot

Boxpolt

1. import pandas as pd Output 7
2. import matplotlib. pyplot as ple ;
3. # reading the database «0 +
4. data =pd.read_csv("tips. csv")
5. # boxplot of total_bills

6. plt.boxplot(data['total_bill’]) 204
7. plt.title("Boxplot”)
8. #Adding the legends
9. plt.show()

Fig 4.22- Boxplot

Pie Chart: A pie chart is a circular statistical chart, which is divided into sectors to illustrate
numerical proportion. Givena set of categories or groups with their corresponding values you can
make use of the pie function from matplotlib to create a pie chart in Python. By default, the area
of the slices will be calculated as each value divided by the sum of values. With pyplot, you can
use the pie() function to draw pie charts.

146
. import pandas as pd

. import matplotlib. pyplot as plt
. #reading the database

. data = pd. read_csv("tips. csv")

. # Pie chart of tips on various days

au kh WN =

. plt.pie(data[‘day’]. value_counts(),
autopct="%.1f%%", radius=1,
labels=['Sat’, ‘Sun’, Thur’, 'Fri’])

7. #Adding the legends
8. pit. title("Pie Chart")
9. plt.show()

Output
Pie Chart

Sat

Sun

Fri

Fig 4

Pie Chart 2

=

Note: you can display more than one graph in a single instance of code, according to the
need of data representation. Here, only one graph in each piece of code is shown for
simplicity and better understanding of the students.

=

147
Data analysis: is the primary step, where data is cleaned, explored, and summarized,
providing insights and information for the construction of statistical models to make
predictions or draw inferences about real-world phenomena.

Statistical modeling: is the use of mathematical models and statistical assumptions to
generate sample data and make predictions about the real world.

Statistical model: is a collection of probability distributions on a set of all possible
outcomes of an experiment.

Use case: is a methodology used in system analysis to identify, clarify, and organize a
system. A use case is a description of how the users will perform tasks or achieve the
goal.

Supervised learning model: uses a labeled dataset for learning, with an answer key to
determine accuracy as it trains on the data.

Regression model: is predictive model designed to analyze the relationship between
independent and dependent variables.

Linear regression model: is a mathematical equation that allows us to predict a
response for a given predictor value.

Classification model: analyzes and classifies a large and complex set of data points.
Common models include decision trees, Naive Bayes, the nearest neighbor, random
forests, and neural networking models.

Unsupervised learning: is given unlabeled data and attempts to extract features and
determine patterns independently.

K-means clustering: combines a specified number of data points into specific groupings
based onsimilarities.

Reinforcement learning: involves training the algorithm to iterate over many attempts
using deep learning.

Experimental design: is about precise planning and design to ensure that you have the
appropriate data and design for your analysis or studies so that erroneous conclusions
can be prevented.

Randomization: is the technique of dividing people into various treatment groups at
random. This approach guarantees that prejudice or innate variations between the
groups did not affect the outcomes.

Control group: is a group that has not received any treatment, hence a control group is
used to compare the treatment group's findings to its outcomes. This approach
guarantees that the treatment is the reason that any other factors are to blame for the
outcomes.

148
Blocking: is grouping the participants according to a particular trait that could have an
impact on the results. This principle makes sure that the results aren't affected by group
differences.

Correlation: describes an association between types of variables.

Causation means that changes in one variable bring about changes in the other variable.
Population is a complete set of people with a specialized set of characteristics.

Sample: is a subset of the population.

Parameter: is number that describes something (usually mean) about the whole
population

Statistics: are number that describes something (usually mean) about the sample or
describe properties of sample.

Mean, MEDIAN AND Mode are different types of averages used to represent typical
values in a population.

Data collection: is the process of collecting, measuring, and analyzing different types of
information using a set of standard validated techniques.

Primary data: refers to data collected from firsthand experience directly from the main
source. It refers to data that has never been used in the past. Here are some of the most
common primary data collection methods:

Interviews: are a direct method of data collection.

Observations: is the method, in which researchers observe a situation around them and
record the findings.

Surveys and Questionnaires: provide a broad perspective from large groups of people.

Focus Groups: is similar to an interview, but it is conducted with a group of people who
all have something in common.

Oral Histories: involve asking questions like interviews and focus groups. However, it is
defined more precisely, and the data collected is linked to a single phenomenon.

Secondary data: refers to data that has already been collected by someone else. It is
much more inexpensive and easier to collect than primary data.:

Internet: is one of the most popular secondary data collection methods in recent times.
Government Archives: contains a lot of authentic and verifiable data.

Libraries: are important and authentic sources of information based on different
research contexts.

Data visualization: is the graphical representation of information and data. By using
visual elements like charts, graphs, and maps, data visualization tools provide a

149
accessible way to see and understand trends, outliers, and patterns in data.

Tips database: is the record of the tip given by the customers in a restaurant for two and
a half months in the early 1990s. It contains 6 columns such as total bill, tip, sex, smoker,
day, time, size.

Matplotlib: is an easy-to-use, low-level data visualization library that is built on NumPy

arrays. It consists of various plots like scatter plot, line plot, histogram, etc. Matplotlib
provides a lot of flexibility.

Scatter Plot: Scatter plots are used to observe relationships between variables and uses
dots to represent the relationship between them.

Line Chart: is used to represent a relationship between two data X and Y ona different
axis.

Bar Chart is a graph that represents the category of data with rectangular bars with
lengths and heights that is proportional to the values which they represent.

Histogram: is used to represent data in the form of groups. It is a type of bar plot where
the X-axis represents the binary ranges while the Y-axis gives information about
frequency.

Boxplot: is used to represent distribution of a dataset. It provides a summary of key
statistical measures, allowing you to visualize the central tendency, spread, and
identify potential outliers in the data.

150$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-intro$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$intro$pause_text$, $pause_text$Unit introduction and learning outcomes$pause_text$, 22, $pause_text$57-57$pause_text$, $pause_text$te] Learning | Outcomes — } —
7 1

At the end of this unit students will be able to:
understand and evaluate applications of various programming paradigms.

handling (disk 10 to write to storage), and databases in Python.
implement complex algorithms that use lists etc. in Python
breakpat 5,

“

i

|

use more advanced programming constructs such as data structures (lists etc.), file

determine more advanced techniques (unit tests watches) for testing | ®

and debugging their codei in Pyth en

§

CF KR KY NY AR CE {NNN NY Dee) NA CR GN GN dD MR (AR NAR CA) SAR So A AN) WR$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-3.1$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$3.1$pause_text$, $pause_text$The Programming Paradigm (functional and object-oriented)$pause_text$, 23, $pause_text$58-61$pause_text$, $pause_text$3.1 The Programming Paradigm \\ YIBY

The term" programming pa adighn’\ describes a a vital process for creating and organizing computer
program code, «lt helps i the structure of code, program flow and managing of data for
programmers. In other words it can be termed as a particular methodology to use programming
language for problem solving. Although programmers can design their own unique structures and
functions inside a language, these can't be termed as a paradigm, as it is the programming
language that specifies and provides guidelines and functions in terms of what and how to
develop. Thus, a programming language paradigm offers a particular way to arrange various
functionalities in order to accomplish specified objectives. Additionally, it facilitates the
developers with standard tools and implementation techniques that are used commonly for
effective problem-solving which helps developers to focus on the specific task in hand and design
solution effectively. The most commonly used programming languages include Python, Java, SQL,
etc.

3.1.1 Functional Programming

Functional programming is the paradigm of software- |
development which was and is followed by many, especially\ \ oe
for small applications where \the ‘ode’ \«

functions based on fun tion ity \The’ developers in
functional Preece és more on ‘what' is to be
achieved rather ‘than ‘how’ to address the problem. The
solution of the problem in hand is divided into segments and
each segment is typically addressed in functions. This way,
every step of the solution is mapped in a group of functions as
shown in Fig. 3. 1.

rat —
;

' Sinipler code. Not Guay tor bapa? Needs practice Se bah

| Codes easier to track for logic and debug. May involve with overhead especially when

| handling large data structures.

| Functions are easier to test and run. Complex algorithms pb be eh te express,

often requicing histet tder

Naturally supports — and concukrent Requires) careful. Waning of data sharing and

| programming. ~n\\ \ ‘synchronization for efficient execution. :

aaa May be less efficient in performance-critical

[hence more concis¢ boxe, Y scenarios. 4 eT SSS
an oe

So, if the flow is clear how to achieve the solution, it becomes easier in functional programming.
This way, updating the code for any changes becomes simpler as only that particular functions(s)
need to be modified and whole program does not need to be read and understood

3.1.2 Object Oriented Programming. AN IA\ Co

Object Oriented Programming (OOP) i is) software Jaden: Liaigi based on the data and
objects, which include functions, (methods) that define the behavior and data (attributes) to
indicate the properties of} objects. These are the program's building blocks to regenerate the
actual objects and their functionalities, in code. The programs designed using OOP paradigm
represents the physical attributes of the objects from real world and therefore developers have a
more natural understanding of the problem to be solved by devising the program around objects
and their actions.

The main advantage of using OOP paradigm is that the emphasis in problem solving is on objects
and not the logic. The program reflects real-world objects like car, fruit, etc, This approach
makes it easier to understand the problem, design solution and change the code if needed. OOP is
implemented through classes which allow defining initially the object and their functionalities
and later physical instances are created on spot when need to be used in the program. This is
quite useful for complex systems where developers can map objects and their associations to be
realistic and handle them more efficiently. OOP limits aed access {9 Ate for safety and
reliability of data and programs. a afl, \ (or

May result in complex designs if not implemented

Simplifies comp syenns by breaking them into

‘smaller reusable components. thoughtfully.
Hides implementation details, hence improving _| At times code is harder to understand and debug
code maintainability and security. due to encapsulation.
Establishes hierarchical relationships between Rigid design due to inheritance may reduce
classes. flexibility.
. Objects of different types are treated as if they | Polymorphism increases complexity, making code
| were of the same type. harder to understand and reason about. .
' Represents real-world objects and their May not be well-suited for certain problems, such
| relationships effectively. as computationally intensive tasks.
Key Concepts aaa \ Ifo. ae

Aclass is an object creation stencil or ect) It Yelites a Lollection of methods (functions)
and attributes (variables or properties) that its objects will hold. You are creating an instance of a
class when yi create an object from it. Although each object has a distinct set of data (attribute
values), they all‘use the same class-defined methods. You may effectively express and control
complicated data structures and behaviors in your program with this paradigm.

An object is an instance of a class that denotes a physical thing, such a person, a car or a bank
account. Every object has distinct properties (attributes) and behaviors (methods). For instance,
each home (object) constructed from a class that specifies the structure of a house has particular

$$$ a

Dee be Be A LS LS a TS eS eS AS eS Se Ga

properties, such as size, color or humber ‘of! rooms. All objects have the same basic structure as
defined by the class, apartits ownspecific characteristics. Objects in a program interact with one
another to imitate real- orld situations and improve the organization and modularity of the
code.

The ‘Stationaryltem’ class (as shown in table) acts as the stencil for all stationary items in the
bookstore. Individual goods developed by this session include pens, pencils and notebooks. Each
item has unique values for attributes such as name, price and color, The methods of the class
allow you to retrieve or change these attributes which allows managing of information about
various stationary items easily.

Class: Stationaryitem WS —— ane
Attributes: : Object 1: blue XYZ pen. Object 2: Ared ABC pencl.
name (e.g., Pen”, "Pencil", "Notebook") name; “Pen* name: “Pencil”

price price: 200 a) price: yo(c

color (e.g., Blue”, "Black", “Red”, "Green”) ; color: Blue" \\ | ii \\ \\\ {\i yi color: "Red"

brand (¢.g., "XYZ", ABC’, DEF) C)\\ brands “xyz a brand: “ABC”

kcan have method te i 6 re san erie of ee, a re to dh the pr of he wd

SEIN
--

Encapsulation is the process of information hiding by combining data (attributes) and the
methods that operate on the data into a single entity, i.e. a class. The main concept is to keep
together the data and methods that are relevant. Encapsulation does not allow direct access to
some components but via some designated methods provided by the object. This way internal
working of an object is hidden. Encapsulation protects data from unwanted access or cha nges and
also improves code to be written in modules and easy to read and understand.

For instance, in a bank, the account holder's name, account number and balance are critical .
information. Rather than changing the balance directly, deposit(amount) method will add the

amount to the balance while withdraw(amount) method will subtract the said amount from the
balance. Further, get_balance() method will retrieve current balance without changing the
balance figures. This way, critical information are encapsulated and cannot be modified, directly.

Abstraction simplifies creating complicated scenarios by showing only the necessary information
and usefulness, It provides only essential information about' the! data to others, hiding the
background details or implementation; Consider a-vehicle for example, where we are mainly
concerned with common Speen suchas start, stop and accelerate. But the underlying
mechanism of how engine rns fuel and shifting of gears, etc. are kept hidden.

Inheritance RNIN you to create new classes (subclasses or derived classes) from existing parent
classes. Subclasses inherit the attributes and methods of their parent class, helping in reducing
repetition of codes. This idea promotes the efficient extension of existing structures. In general

terms, a ‘Vehicle’ may) have: aitrbutes: ‘such as ee “color, wheels and operations like
accelerate() and brake() ifwe Specify it further for a'Car’ whichis a type of Vehicle’, so we do not
need to define thelabove stated attributes and operations again because ‘Car’ inherited these
. from ‘Vehicte’ being a derived/sub class and automatically owns these properties and functions of

‘Vehicle’. However, ‘Car’ may have its own additional properties like ‘seatingCapacity' and
operation like openSunroof().

Polymorphism allows objects from various classes to be considered as instances of a common
type, though the implementation of the common type differs among the various classes in their
own unique way. This allows writing generic code that can deal with a wide variety of objects.
Polymorphism makes it easier to modify object behavior.

For example, the common type ‘Shape’ can be a triangle, rectangle or circle. Though all three are
shapes but have their own distinct properties and operations like draw, resize, calculate-area,
etc. Polymorphism is useful in such scenarios where a common operation applies for all but
implementation differs based on the type of shape. In context of specific shapes, triangle needs
base and height, rectangle uses length and width while citdle: requires radius to calculate the
area. Instead of writing three separate specific calculatesarea methods (which may increase the
more shapes we take into consideration), via polymorphism we can send a simple instruction to
different objects such as, raw-yourself and each object will perform the operation in its own
prescribed way on Basis of type of shape.

3.2 Programming Constructs in Python$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-3.2.1$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$3.2.1$pause_text$, $pause_text$Lists$pause_text$, 24, $pause_text$61-62$pause_text$, $pause_text$3.2.1 List

List is a basic data structure in Python that holds groups of elements in a sequential manner. This
flexibility allows list to store elements of various data types such as boolean, integers, etc. The
order that things are added is maintained by lists. Index 0 will have the first item inserted, index 1
will have the second, and so on. This arrangement is essential for retrieving elements based on
their location. Different data types can be stored as elements in the same list. List sizes are
dynamic, i.e, elements can be added or removed as required.

In Fig.3.2, let's utilize the common functions of adding and removing items from the list. Initially,
on line 1 we defined a list namely ‘student_grades’ with 5 elements, init, to, store grades of a
student for instance. On line 3, we inserted an additional grade of 90-in the list on index 2, using
the insert() function. Alternative\ to insert any other, value is by using the append() function,
which we used in line 5. and inserted: another value of 100 which was added at the end of the list.
Thereafter, on line the value. of-78 from the list was deleted using remove() function. Another
way to remove any ‘element from the list is using the pop() function, such that index number
needs tobe mentioned. This way, we can remove an element from the list either if the element or
its index number is known. ‘

eel rT ah el

eee

Ls:

student_grades = LBS) \92, \ 78; “95, 82]

student_grades [insert] abeckhe, 90)

print ("Grades after adding a new grade: ", student_grades)
student_grades fappend\100)
print("Grades after adding ancther new gxade:", student_grades)

Ou He wne

student_grades .remove (78)

print ("Grades after removing a grade:", student_grades)

lowest_grade = student_grades .pop (2)

Print ("Grades after removing the grade on index 2:", student_grades)

~~
wnrow

if 86 in student grades:
student_grades .Femove (88)
else:
print ("Grades33 not found in the list")

eee ee
Oa HAs

average _grade = [sum|(student_ grades) / [len|(student_. eee) -
print ("Average grade:", {average | geese) AO\\\\\

~
wo

~ 1 \
ia

Grades after adding a new grade: \[85;\92,-90, 78, 95, 82]

Grades after adding another new) grade: [85, 92, 90, 78, 95, 82, 100)
Grades after removing) a grade: [85, 92, 90, 95, 82, 100]

Grades after, ‘the grade on index 2: (85, 92, 95, 82, 100]
Grade 88 not’ found in the list

Average grade: (90.8)

Extend the program of Fig.3.2 to search for all odd numbers in the list and remove them. |

— — -

Moreover, there are scenarios, where a particular value is not in the list but you intend to remove
it and results in an error. So, a good programming practice is to use conditional (if-else) statement
as we have used in lines 13-16. This way, if the number is in the list, it will be deleted otherwise it
won't abnormally terminate the program rather a message is printed that the said number is not
found, or something like this. Lastly, using the sum() and lend functions, we calculated the
average grade of the student without — any loop. \{\$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-3.2.2$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$3.2.2$pause_text$, $pause_text$Tuples$pause_text$, 25, $pause_text$62-63$pause_text$, $pause_text$3.2.2 Tuples

In Python, tuples are represented ding ey and are a special type of list having one feature
that they are immutableie: a tuple’s contents cannot be updated once it has been created. We
can view the objects and their arrangements but we cannot add, remove or rearrange them.
Tuples are used when a set of values must remain in order and unchanging throughout the
program. For example the days of the week (("Monday’, “Tuesday”, "Wednesday*)) or geographical
coordinates (latitude and longitude), etc.
l grades = (85, 92\78) \92,..85, 95)

2 print (grades), ub

3 print() "First grade: *, grades[0])

. 4 print(*Third grade:", grades[2])
5 if 92 in grades:

6| print("Student got 92”)

‘ 7 print (grades .count (92) )

8 new_grades = grades + (88, 90)

9| print (new_grades)

Output

(85, 92, 78, 92, 85, 95)
First grade: 85
Third grade: 78
Student got 92
2 oae\
(85, 92, 78, 92> 85;(95,; 88. 90)

On line 1 we create a tuple’ todent grades namely idee and initialize it with some sample
grades and print it inj Wie next line which shows duplicate values as well. However, individual
grades are atdessed by specifying the index (which starts from 0) on line 3 and 4. To check if a
specific grade exists in the tuple the ‘in’ operator can also be used with tuples as we used in line
5. Additionally, to find the number of occurrences of a grade ‘count()’ method returns the
number of times a specific value appears in the tuple as shown in line 7. Line 8 shows that we can
create a new tuple by concatenating existing tuples using the ‘+ * operator.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-3.2.3$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$3.2.3$pause_text$, $pause_text$Sets$pause_text$, 26, $pause_text$63-64$pause_text$, $pause_text$3.2.3 Sets

Sets in Python are represented using ‘{_,_,_}' and are collections of unique and unordered
elements i.e. a set cannot comprise of duplicate values. Aset will only hold one instance even if
the same value is added to it more than once. Sets can be used to store a list of unique usernames,
: product IDs, etc. Using the ‘in’ operator it is quite easy to check whether a particular element
exists in aset or not.
| Initially on line 1 a set of student grades is created namely ‘grades’ ands, initialized with some
| sample grades. Notice that duplicate grades, (85 and 92) exist in the initiat assigned values. Since
| sets only store unique values, the duplicates will be automatically removed. Line 2 prints the set
‘grades’, demonstrating that the duplicates haVe been removed.
Next, we add a.newsgrade, to ‘the set i.e. 88 on line 3 using the ‘add()' method. Line 4 prints the
set again showing the updated values. To check if a specific grade exists in the set, the ‘in’
operator is used. Inline 5, if 92 is found in the set, then a message is printed.

| :
EEE
‘

0 a am so CS iy
eee eS See eS eS = Sess:
PE ES A ES YC PD FY SO DO WB 7 FO PE BP

pana

8 a PS BP ey ee Pees Pee vem

ijgrades = rrTAN) 92, “78, 92, 85, 95}
2| print (grades)
3| grades. add (88)
4| print (grades)
5)if 92 in grades:
6 print("student has 92 among the grades.")

{92, 85, 78, 95}
{78, 85, 88, 92, 95}

Student has 92 among the grades.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-3.2.4$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$3.2.4$pause_text$, $pause_text$Dictionary$pause_text$, 27, $pause_text$64-66$pause_text$, $pause_text$3.2.4 Dictionary

Dictionary Store Key-Value Pairs

Dictionary is an essential data‘ Structure in Python that is \ eed to nore and arrange data in an
organized way using key-value pairs: such that each key represents a distinct value, i.e. each key
isassociated with a particular Value. List have index while in dictionary it can be of any data type,
For example, ina phone book where the phone number (value) and the person's name (key) are
associated with each other. By searching for the matching name, we may quickly get the phone
number. Because of this fundamental idea, dictionaries may be used for storing and retrieving
information by associating unique keys with values.

In order for keys to be used for searching, they must be unchangeable types of data like strings,
integers or tuples. Values may store complicated data structures with flexibility since they can be
any data type including texts, integers, lists and even other dictionaries. By design dictionaries
avoid duplicate keys such that every key acts as a unique label hence avoiding reshuffling of data.
Dictionaries maintain an ordered link among keys and their corresponding values, like keeping
track of passwords and usernames, etc.

The Python code in Fig.3.5 shows how to add, create and retrieve entries from a dictionary.
Initially a dictionary is initialized with 3 student records where student names being the key and
their respective marks are the values associated with the keys: inimediately. after that on line 7
and 8 using for loop, we print the dictionary. -Ontine 10), we add/another student ‘Zaid’ in the
dictionary, which is added at the end of the {ist A similarstatement for ‘Bilal is written, since it is
already in the dictionary, its’ value will be updated. On line 13, we removed ‘Dilawar’ from the
dictionary. For confirmation, inthe next 4 lines using conditional statements (if-else) we checked
for ‘Dilawar’ in the dictionary. Lastly, final dictionary is printed again. Point to note here is that if
we comment line 13, record of ‘Dilawar’ will not be deleted, The corresponding outputs of the said
Program and after commenting line 13, both are shown for better understanding.

Next, we modify the code such that an empty dictionary is created and thereafter, name of

__ nn Oe
students and their respective test numbers from the’ \iser are takeni ht; as covet in Fig.3.6. Lastly,
the student name is asked ) Pr searched in athe dictionary and corresponding search result is

calayet. av

student Tyrades” = t s
‘amir': 90,

'Bilal': 85,

‘Dilawar’: 92

Bt
2
3
4
|)
6}
7| for student, grade in student_grades. items () :
8 print (f"(student}: {grade}")

9

10] student_grades['Zaid'] = 88

11) student_grades['Bilal'] = 87

12
13/de1 student_grades['Dilawar'] CACM C re Ream eeedeseteaacenetdatuececcanacsectencaaesestenes
14
15) if 'Dilawar' in student_grades:

16 print (£”\n Dilawar’s grade: " ’ aeaneee yc Diiiabal?; "\n")
17| else:

18) print ("student Rilever' not teund) \ar)

19)
20| for student, grade La biddend grades. items ():

2i| pede (fr (atudent): {grade} ”)

Le ee ee

mks: 90 amir: 90 wath
Shienne : i inet Bilal: 85 One 13
Dilawar: 92
Output Dilawar’s grade: 92 Student Dilawar not found
ri be Confirmation Amir: 90 | Confirmation
‘ Dilawar: 92 ba Bilal: 8 ping
panna Zaid: 88

Extend the program of Fig 3.5 in sucha way that, if \the searched item is not found in the
dictionary, ask the user if it needs tobe added: If user presses ‘y for yes, then the key and
respective value (tobe taken input) aretobe added.

ce”
== } Ft ft _f{ {+} } jj 7} { fff {jj} jt} jf
eure . a [T. a = — es om i
1|student_test_number = {}. © -!\(\\\\(\\\/ ~~

2|while True: aH VAN OVE #

3 same = tent (Bh) Es student | : ‘q' to quit): ")

4) if name.1 \ 4-

5 break/\ ae

6| grade = Float (input ("Enter Test-Number for ({}: ".format(name)) ) .
7| student_test_number[name] = grade

8

9)mame = input("Enter student name to view test-number: ") bd
10/if name in student_test_number:

ie print (f"{name}'s test-number: {student_test_number([name]}")

l2jelse: :

13) print (E"Student '{name}' not found.")

Enter student name (or ‘q' to quit): Amir
Enter Test-Number for Amir: 90

Enter Student name (or 'q' to quit): Bilal
Enter Test-Number for Bilal: 87

Enter Student name (or 'q' to qait)*\ Dilawar

Output | Enter Test-Number for Dilawar 92-

ANI Enter ‘student name to view test amnier: Bilal

Enter student nae \ tor\ tq’ to quit): Zaid
Enter Ttest-Number for Zaid: 88
Enter\ student name (or 'q' to quit):

| Bilal’s test-number: 87.0

Og TH Sear oy way

Note that, it takes significantly less time to find a value in a dictionary than it does to search a list
in Python. This is the reason because in lists we need to go through each item individually in order
to locate what you're searching for whereas in dictionaries using the key-value pair, we can locate
the searching item quickly.

Finding a Value in a Dictionary v/s List

For the sake of better understanding, a program was written where a list and dictionary were

randomly populated with 1 lakh entries. Such that a list of strings of 4-characters was setup while

for every 4-character in the dictionary a corresponding key value was randomly arranged. Next 1
random element was searched in both the programming constructs and their times were noted.
The difference of time clearly shows the searching in dictionary is’ faster.as compared to the list,
as shown in Fig.3.7. Sample of populateridateyn dictionary and list are shown in first two lines.

>

Dictionary

Search results tionary): (20145: *dlei'}

Search results| st) : [‘uiib*)

ahs time: 1.000166 msec

List search time: 3.000259 msec

Difference of time: Dictionary Time - List Time: -2.000093 msec

z
yey

woe

 Fig.3.7: Difference of time to Search in dictionary v/s list.”

ey cI Ah i

> Unit 3: Programming Fundame

2 ch sk
bat} Pt nf tt : J} 4 4 {| |

8 1 ee a ee FR OE SN Fa eet$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-3.2.5$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$3.2.5$pause_text$, $pause_text$Nested List and List as a Value in Dictionary$pause_text$, 28, $pause_text$67-70$pause_text$, $pause_text$3.2.5NestedList 57 _~-\VZ\\(O\e ">

A nested list is a list of. ts such that the inner lists or sub-lists can further contain list as

elements. Nested listis quite useful in handling complex data like matrices. So, to explore nested

list let's try to create a matrix and print it. First, we define a 3x3 matrix. This is achieved using a

nested-list such that every element of the list is itself a list and contains row-wise data. As shown

‘ in Fig.3.8, we initialized a 3x3 matrix and thereafter on line 6 just by passing the matrix name as
an argument to the print() function, we can get it printed. The first line of the output clearly
distinguishes the multiple lists that exist in the list. Next, we print the matrix on line 8 using a for-
loop. Since, the list has only 3 members, the loop will execute thrice and in every iteration a row
gets printed, hence in the form of a matrix. Lastly, on line 11 we use nested loop, such that the
outer loop index is ‘row’ while the inner loop index is ‘col’. This way, for the first row, all columns
will be printed and then the same will be processed for second and third rows and the whole
matrix gets printed ina single line. To modify the code and get it printed in the form of a matrix, is
left as an activity for you. :

WORSEE

matrix = [ 4

{1, 2, 3],

(4, 5, 6),

(7, 8, 91,

+ siiniikente’ TNININE
AAI YS

Ynuvewan

for i in-matrix:

cy print(i) ((1, 2, 3), (4, 5, 6), (7, 8, |
10 (1, 2, 3]
11 for row in range(len(matrix)); 4, 5, 6)

12 for col in range(len(matrix) ): {7, 8, 9) ||

13 print(matrix[row] [col], end='. °)| |1, 2, 3, 4, 5, 6, 7, 8, 9,
LSPS Fi macnn aaa 2

In this code, a 3x3 matrix is defined, and its transpose is calculated and printed. In line 2-4, the
original matrix is given with numbers. In line 7, the code initializes an empty list to store the
transpose. Lines 9-12 iterate through each column of the original matrix and create rows for the
transpose. In line 13, each new row is appended to the transpose list. Finally, in lines 16-17, the
code prints the transposed matrix. The transpose swaps the rows and columns of the original
matrix. eek aA\\\\V

o

Thereafter, we extend the program to calculate the transpose of ‘the matrix and print it. For this
purpose, on line 10 of Fig.3.9.we initialized another matrix. On line 16, just like in the last
example, we placed anested loop a8 we know how to access the nested list contents one-by-one.
But, while assigning these values to the transpose matrix the rows should be converted into
columns and Vice versa. Therefore, note that the indices of the transpose matrix are reversed,
which will result in the element at row 1 and column 2 to be placed at column 1 and row 2, which
was the desired outcome. In lines 17-19, the output reflects successful creation of transpose
matrix of the given matrix.
@) Activity 3)
NIN

Tailor the code of Fig 3.8, such that for all odd values of the matrix the sign should be inverted
while for alleven values multiply it by 2. 7
——_.
ijmatrix = [
2 [3 2; 31; an
3 (4, 5, 6],
4 {7, 8, 9)
5}]
6|print (‘Matrix is: ', matrix)
7\for i in matrix:
8 print.(i)
10 trans = [
11 (0,0,0}, ;
12 [0,0,0}, 7 sent Chyr
+ £0,0,0) > A\\\\\(\\\] }Be etireful about the
ne } _ NVA OG \ indices as it may return the
16/£0E row in range (Lan (matrix) p> original mat
17] €or col in Kil aig er transpose of the matrix.
18 “ eeniateon) {row] = matrix[row] [col] *
19
20 iti Meanepene of the Matrix is: ',trans)
2\\}for 4 in trans:
22 print (j)
Matrix is: [[1, 2, 3], (4, 5, 6], [7, 8, 9]}
(1, 2, 3)
(4, 5, 6]
{7, 6, 9}
Transpose of the Matrix is: [(1, 4, 7], [2, 5, 8], [3, 6, 9]]
(1, 4, 7)
(2, 5, 8) j =
(3, 6, 9} 7
Matrix is: [[1, 2, 3], [4, 5, 6], [7, 8, 9}]
{1, 2, 3] .
4, 5, 6]
(7, 8, 9) 7 T\\
Transpose of the Matrix is: athe MP) \S 61, (7, 8 9)
1%. Ko arcane
(4, B, 6h a
\_ 7, 8,\/9) \ |

is Ketivity 4) os

A matrix ‘X’ is symmetric matrix, if X = (Transpose of X). Write code to determine whether
a given matrix is symmetric matrix or not.

(0 ER ams Pe enemies ee ad ee) RR ot RS” PR a ———_——

Sinn
a wes \ {Ow

3.2.6 List as a Value in Dictionary / A AWK \\ \\

Adictionary comprises oat al toe on) multiple values against a key can be stored in
the dictionary na i ahaa example, every record of a student can be stored in the
dictiona Botents name will act as the key while the registration number and

marks will e — To store multiple values, a list can be used.

- [ ‘students = | ={

“Sara”; ("345", 85, 90, 78],
} “Jamal": [("678", 75, 88, 92),
' “gaid"; ["912", B80, 79, 95]
y)

sara_reg num = students [* Sara”) [0]

‘jprint(* Sara's Reg. No.: “,sara_reg_ num)

\jamal_ marks = students ("Jamal") (1]—

\\)print("Jamal's Marks for first subject are: “,jamal_marks)
i
\¢| students ("Azra") = ["234", 78, 85, 90]
‘\print(students, "\n")

student name = "Agra"

\>| subject index = 2 TW

few mark = 100 A EO Ms

if tage np in students: vGeheta eX o
iy t dent name

) aa AG: Wier t index (subject_index} \n")
‘ijelse: XN
z2 print(” student ical

‘jfor ni nie items () :
ame : “tnenel” )
t(f*Registration Number: ", (details|0)})
Print (f"Marks: {", end=' ‘)
print (details[1) rod * details[2],' ,',Getails[3}, "}\n")

Sara's Reg. Wo.: 345 Ps

Jamal's Marks for firet subject are:

{'Sara': ['345', 85, 90, 78). ‘Jamal’: ['678', 75, 88, 92),
‘gaid': ['912', 80, 79, 95], ‘Azra’: ['234', 78, 85, 90})}

*** Marks updated for Azra at index 2
Name: Sara

Registration Number: {'345'} |
Marks: (85 , 90 , 78 J |

~ — Name: Jamal
[Output | [Registration Number: {'678'} _
Marks: [75 , 88 , 92] oan cou

Name: Zaid

aS eS es tA es |
SEs |
Fig 3.10 shows the code how to create a list in a dictionary. and. initialize t, “Such that the list
comprises of all the data related to student in every. Tow, Line’ 7 shows how to extract the
registration number from the\ list: ‘While tine 9-depicts how to select marks from the list.
Furthermore, on line 12 weringert anew record in the dictionary and print the whole dictionary in

the next line whi¢hs shows all the records in the dictionary. To understand how to access the list ‘
elements in the dictionary, let's assume that the second subject marks of the record that we just
inserted needs to be updated. In line 19, based on the key being the student's name, we update z

the marks of the second subject. Lastly, on line 24, using a for loop in terms of the key-value pair
we print all the items of the dictionary.

Aprimary school has subject teachers such that a teacher teaches only 2 subjects to a class.
Assuming, each class studies 8 subjects in total. Write a program using list as a value in
dictionary, so that ‘class’ becomes the key and respective ‘teachers’ are stored as values.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-3.2.7$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$3.2.7$pause_text$, $pause_text$Files in Python$pause_text$, 29, $pause_text$70-73$pause_text$, $pause_text$3.2.7 Files in Python

Importance of Disk I/O , \
Disk input/output (1/0) is vital, tor-effcient ih handling “a sr eeeatea system performance in
computers. Disk |/O_brid daes: between the CPU and HDD for information retrieval, such that
relevant data is|passed to the CPU for processing and later is stored back on permanent storage
devices. Almost all computer operations are supported by this continuous data interchange, from
launching of the programs, opening files and save changes made by user.

In Python, files are mainly of two types:

Text File:

Ina text file, data is stored through characters like .txt, .csv, etc. Point to note here is that a
special marker called End Of Line’ (EOL) generally ‘\n' is used to highlight completion of a line.
This way, Python knows that a newline is starting after EOL marker.

Binary File:

In a binary file data is stored in combination of Os and 1s, i.e. binary data. Binary files are not
meant for humans but rather for other programs to read information. Images (having extension
-JPg, -png), audio (.mp3), video (.mp4) and a Proscar FFE are all examples of binary
files. é )

File Handling Methods and Operations

Data in files from storage. ices is brought up in RAM, where functions like creation of new file,
reading and updating of atready existing file, closing the file, etc. can be performed on the files.

Python has file handling methods that let you work with files and you may interact with files in an
organized manner and create, read, write and modify their contents programmatically, using:

> The open() method is used to access a file such that it takes in 2 arguments, one is file name

—— —_——_——-- ——— ———

(with complete path) while the other. sigunent is s the Naver onde of operation (reading,
writing, appending, etc2)\ \ <4 \ *

> After the file is opened | ‘in\r ad nade, its contents can be extracted by using read() function
andthe complete contents of the file is obtained as astring.

> Write mode allows you to add new material or edit already-existing information to the file
using write() function.

> You may add new data at the end of an already-existing file without erasing its contents, by
using the append mode using the add() technique.

> Theclose() function must be used to close a file once you have completed working with it. This
guarantees data integrity and releases system memory that was in use by the file.

Example: Program To Create An Empty File And Write ContentiIn It.

For the code in Fig.3.11, in the first {ine a file named ‘abc. txt is created (if it already does not
exist) with open() function and returns a file handler. Thereafter, every operation uses this file
handler to operate on the file. For example, in the very next tine asentence 3s Written in the file,
using write() function using ‘new_file’ file handler, Th line 4) a ‘message for the user is displayed
such that the contents of the file cam bel checked) by opening’ it, as shown in the output. Lastly, for
every file that is opened, it needs to be explicitly closed before the program terminates, and that
is generally ANN ling of t the program.

1 new file = open("abc.txt", "w")

2}new_file.write ("The quick brown fox jumps over the lazy dog !!!")
3 5
4\print("File created and written to successfully!")
5|new_file.close()

The quick brown fox jumps over the lazy dog !!!

Alternatively, as shown in Fig. 3. 12, we can use the ‘with’ heer The benefit of ‘it ‘with’
keyword for opening file is that the file does not need to be closed explicitly and specially in case
of an error, it will automatically be closed. For the sake of clarity, as we are writing the same

sentence as of Fig 3.11, but without ‘I!!" at the end of the sentence, just to distinguish that new

text has been updated. When executed, the updated output of the same file is shown in the
output.

& National Book Foundation saan
Sh ES Ss es © ieee eee oe es boc 7 "he i

—

{with open ("abe taf) "w') as file:
file. write("the quick brown fox jumps over the lazy dog")

wn

4|print("Fiile created and written to successfully!”)

1 Ler.

Js Woe

he quick brown fox jumps over th

fe lazy dog

aE

Read Existing Files 7 Wan \UJbe U
Next, let's read the contents of an existing |file, like the file ‘abc.txt' that we just created and
saved. The file “abc. txt"-is opened intead mode ("r’) in the first line of Fig.3.13. An error message
will be displayed if the file is missing. As can be seenin line 2, using a for-loop the whole file is read
character-by-character and printed on the screen without adding a new line after each character.
Lastly, a confirmation message is displayed on line 4 that the file is successfully read, as shown in
the output.

ljwith open("abc.txt", "xr") as file:
2 for char in file. read():

3 print (char, end="")
4)print("\nFile read character by character successfully!")

Output The quick brown fox jumps over the lazy dog .
4|File read character by character successfully!

Errors May arise while dealing with files and may result ih abnormal termination of the program.
To avoid this, Try-except’ blocks are Used 'to-handle possible problems while accessing and
working with files. Typical issues include trying to open a nonexistent file, reading from a file or
running into issues when writing data. Alternative actions cari be implemented by enclosing file
operations in a-try block and addressing particular exceptions such as ‘FileNotFoundError’,
‘PermissionError’ or \OError’ in the except block as shown in Fig 3.14,

with open( “abe. txt (cr ) as’ ayy
for | char \in file. read():
ari \ \ \ perint(char, end="")

IN 1) print (* '\nFile read successfully")
except] FileNotFoundError:

print("Error: The file does not exist.")
except) 10Error:
| print(“Error: An issue occurred while reading the file.")

ir. Activity 6 )

Write a program to open the file ‘abc.txt’ in read-mode. Create another file ‘xyz.txt’ and
write the contents of abc.txt by reading character by character.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-3.2.8$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$3.2.8$pause_text$, $pause_text$GUI in Python$pause_text$, 30, $pause_text$73-79$pause_text$, $pause_text$3.2.8 GUI in Python

Graphical User linterface (GUI) improves the usability and: -mtceeioaty of applications as
compared to Command-Line Interface (OLI) Systems| which require users to write commands. In
GUI through components like menus, text fields; buttons etc., users may interact with the
program more smoothly, Python provides a ‘tibrary for developing GUIs and games namely ‘Tkinter
to handle common. tasks like user inputi.e. the steps to be taken when a button is clicked. Tkinter
is a built-in Python library used to create GUls. It allows programmers to create interactive
application components, like desktop Applications including word processors, media players and
basic utilities where all their interfaces can be made with Tkinter. Tkinter also can be used for
creating 2D games with simple graphics. Game elements and windows can be created and user
inputs like keyboard and mouse clicks can be controlled using functions provided by Tkinter.
Options provided by Tkinter, include:

> The basic components of the interface are called widgets which include checkboxes, buttons,
labels and text boxes. We can organize and modify widgets to make the layout as desired.

> Tkinter also is used for event handling like mouse clicks, key presses and window resizing. We
can use code tocreate responses to these events for interactive and dynamic applications.

The arrangement of GUI components and the underlying logic are generally kept separate in the
code. F

Simple Number Adder with GUI

Before moving on with the code, it is quite helpful to Se debttand the steps involved in creating a
GUI using Tkinter library, Letus create a simple Adder application which takes in two numbers as
input and when Re ‘Add! button is pressed, the result gets displayed. Major steps are:

ee ||)))LLlLlLlLlULlEeeeeeee
4: Firstofall, port the thinter library in Python code and
create the main application window which witt hold alt | -"PO"t tkinter as tk

Hn © ee

rh A Wn

—

oOonnuwnk wn re

—_ —

components and is created using tkinter, TK), oN
2.Next we define a function tg add numbers on the screen.
import tkinter as tk

v def add_numbers():
v try:
numl = float(entry1.get()) ,
num2 = float(entry2.get())
result_label.config(text=f"Sum: {int(num1 + num2)}")
except ValueError: ;
| result_label.config(text="Invalid input. Please enter numbers.”

wos KN Um & De

We take in the user input into the first and second boxes using get() function. Next we add the
numbers and update the result label to display the sum. If the user types something that’s not a
number like letters, etc. an error message is displayed.

3. Thereafter we defined another functiontoclearfields. |!)

11 v def clear_fields(); \
12 entry1. delete(o, tk. END):

13 entry2. salenstte) ‘tk END)
14 results labe. config(text="Result will be displayed here.")

To clear the contents of the first text entry box, we use the delete command, starting at the
‘position 0' and going all the way to the end, Next, we do the same thing for the second text entry
box, clearing its text as well. Finally, we reset the result label to its default message by
configuring its text to”...”. :

4.Create main window along with the title of the program should be the next step using:

16 root = tk.Tk()
17 ~— root .title("Simple Adder”)

5.As a next step we setup input fields: .

| 19  entry1 = tk.Entry(root, width=1@)
20 entryl.grid(row=@, column=@, padxes, padye5)°40)\\
22 entry2 = tk.Entry(root, width=10)

25 mistdasienicartns column=1, padx=5, pady=5)

We create a little text box mh ARS user to type in. The 'tk.Entry()' creates the box itself and we
have set it to be 40 characters wide. Then using ‘grid()' we put-it in the top left corner of our
window (row U ana cuiumi: 0 to be specific). We also added a little bit of space around it i.e. 5
pixels on all sides using padx and pady. Similarly for the second text box next to the first one, in
the same row (row 0) but one column over (column 1).

Ee

Ak A A Re A A AN A ered GN A mmm A me on mmm, RR
6.Subsequently buttons are added inthe screen. \\ { j | —

25 add_button =\tk\ Button(root, texte"Add", command=add_numbers)

26 add button. grid(rowe1, column=0, padx=5, pady=5)

27 WNIN

28 clear_button = tk.Button(root, text="Clear", command=clear_fields)
29 clear_button.grid(row=1, column=1, padx=5, pady=5)

We create an “Add” button which when clicked will call "add_numbers()" function. This button is
placed in the second row and the first column of our window with a little bit of space around it as
inthe last step. We also have a “Clear” button that when clicked will call “clear_fields()" function.

7.To display result, a label needs to be added. So, a label is created to show the results. Initially,
it says "Result will be displayed here.” This label is positioned on the grid in row 2, stretching
across both columns using the ‘columnspan’ attribute. We also add a little bit of padding around
the label to make it look nicer.

31 result_label = tk,Label(root, text="Result will be Adisplayed here.")
32 result_label.grid(row=2, column=, coluainsp NSA padx= 5, pady=5)

J

8.Lastly we run the GUI iin a continuous: manner. Without: it, the window will just flash and

disappear. This toop ensures: thet the \windows stays open and interactive.

iN Wo! i 34 root.mainloop()

The come Code will look like as shown in Fig 3.15.

1 import tkinter as tk

2

3 v def add_numbers():

av try:

5 | numi = float(entry1.get())

6 num2 = float(entry2.get())

7 _-pesult_label.config(text=f"Sum; (int(num1 + num2)}")
By except ValueError:

9 | result_label, config(text="Invalid input. Please enter numbers.°
19
11 v def clear_fields():
12 entryl.delete(@, tk. END) eee

13} entry2.delete(®, tk. END) VAAL ON |
14 result_ label cones eekiete Result wall ‘be asentapes here.”)
15 G
16 root - save.
17 root, title(" Simple Adder”)
18
19 entry1 = tk.Entry(root, width=10)
28 = entry1.grid(row=@, column=1, padx=5, pady=5)

21 \\ >

22 = entry2 = tk. Entry(root, widthe12) | \

23 entry2. grid(roweg, columnai,\ padx=5, pady=5)

24 aN NN ot

25 add_button = tk.Button(root, text="Add", command=add_numbers)
26 add_button.grid(row=1, column=@, padx=5, pady=5)

27

28  clear_button = tk,Button(root, text="Clear", command=clear_fields) .
29 clear_button.grid(row=1, columnsi, padx#5, pady=5)

38

31 ~=result_label = tk,Label(root, text="Result will be displayed here.”)
32 result_label.grid(row=2, column=®, columnspans=2, padx=5, pady=5)

33

34 root.mainloop()

¢ Simple Adder — Oo x

Developing Game using tkinter

In terms of GUI application, even games can be developed using tkinter. Let us create a simple
game of correctly identification of color such that the text color needs to be identfied and written
with correct spellings. The twist however is that the text show name of a different color to
confuse the player. Only right color input with correct spellings will be counted. —

Steps to create the color game:
1. Create a new Python file and import necessary libraries:
1, import tkinter as tk
2. import random
2. Set alist of colors:
colors = ["red”, “blue”, "green", Ysttow. ey beck, “grange”, utter, “brown"]
3. Sketch game logic WV YA -
> Initialize variables like NIRA 20.
> Outline ‘new. pound )’ function:
> Select arandom color from the colors list for ‘color_to_guess’.
> Select another random color for the text's display color ‘random_color’.

(Os
> Align the label with the ‘color Way deve kha aril: color’.
> Clear player's input f from theentry field, if any.
> For‘ check {answer( function:
> Acquire the user_input from the entry field and check if it matches the random_ color.
> If correct, increment the score and update the score_label.
> If incorrect, display a message showing incorrect answer.
> Call ‘new_round()’ to start the next round.
4. GUI
> Create the main window:
1. window = tk, Tk()
2. window. title("Color Game")
> GUlelements that weneed to place: ; _ oan
a) Add label ‘Display the word tobe guessed’. ant x WTA, \ (Go

27. label \=_tk: babel window, Fonte" arial”, 24))
28 label pack (patty=20)

NT OS

b) Input field for entering answer.

30 9 entry = tk.Entry(window, font=("Arial”, 18))
31 sentry, pack()

c) Adda button to check player's answer when pressed.

33 check_button = tk.Button(window, text="Check”, command=check answer) |
34 ~check_button, pack(pady=10) j

d) Displays the player's current score.
36 =©score_label = tk,Label(window, | textn\ Scare} e")
37 — score_label, pack( ) j
5. Starting the game
> Initially ‘new. round) function wit be called to start the first game round.
> Call ‘window: ainlsop(’ torunthe game.
The complete code is shown in Fig 3.16.

—_—_—_ iis ©
1|_ import tkinter as tk
2{ import random ¥\\ \\ 0 \\\\ >=
3 NUM i
4 window. > tk. Tk()
5 |. window.title("Color Game") '
6 ® score = @
7 colors = ["red", "blue", “green”, "yellow", "pink", “black",
“orange”, "purple", “brown"]
8
9] def new_round():
108 global score
11 global color_to_guess, random_color
42 color_to_guess = random.choice(colors)
13 random_color = random.choice(colors) _ (O\(\S\
14 label, config(text=color_ to LBUESS 5) “fgerandon_ Felon)
15 entry. dedere(t tk, Waal \WY L
16|® a1\\
17| def check ashes
18 global score
19 user_input = entry.get().lower() |
20 if user_input == random_color:
21 score += 1
22 score_label.config(text="Score: " + str(score))
23 @ else:
24 score_label.config(text="Score: " + str(score) + "
(Incorrect)")
25 new_round()
26
27, label = tk.Label(window, es Arial”, 20
28| label.pack(pady=2@)
29
39] entry = tk, Entry(window, éante(" Arial”, 18))
31 © entry. partan] Uv ;
32
33 check_button = tk.Button(window, text="Check”,
command=check_answer)
34| check_button.pack(pady=1@)

EEE Oe
35 3 SNS U
36/ score_label = tks abe) (indow Mente" Score: @")
37! score ST nickel

38 ; ¢ Color Game - ag *X
39 new_round() °
40 | ~ window.mainloop() pink$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-3.2.9$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$3.2.9$pause_text$, $pause_text$Databases in Python$pause_text$, 31, $pause_text$79-87$pause_text$, $pause_text$3.2.9 Databa:

Aset of data organized in a systematic manner, usually; ina computer AVS ‘s called a database,
A database stores, retrieves and handles\ large umber: ‘of records: for multiple users. Databases
allow users to locate specific information’ quickly and accurately. The central source of data for
every software program: ajdatabase. For instance, when a user logs in, shops online or makes a
transaction, a database system saves the relevant data so that it may be retrieved later, i.e. what
time the user logged in, which items the user purchased or the transaction to which account took
place, etc.

Databases remove redundancies and inconsistencies that are possible in manual record keeping
techniques by organizing data and ensuring its reliability. Databases also provide concurrent
access and changes which allows several users to work on the same data-set at the same time.
They also include security measures to safeguard sensitive information from unwanted access.
Databases provide effective information retrieval and help in data analysis.

Types of Databases

:> Most databases are relational. They organize data into rows and columns of a table such that
each table represents an individual entity (for example customers or items).

> NoSQL databases provide flexibility and can manage vast amounts of Gngtnictured or semi-
structured data. Unlike relational a they, el not yrs a fixed table structure.

Key Concepts involved in Gareptanae are:
> Table: ). )

Atableis the PENN Structure of a relational database and is made up of rows and columns.
Each row denotes a record, while each column represents a field.

> Record:

Arecord isa single table item with information about a specific entity. For example a client record
could include information like his orher name, address and telephone number.
> Field: a ae ANIZ\ Gor
Afield is a piece of data within a record, that Rlefines the A Mohideion road ina certain column,

For example, a Name field would tore’ text-data, whereas an Age field would store numerical
data, : NE Jue

> Data nag

Data integrity refers to the accuracy and consistency of data within a database. It ensures that
the data is accurate, dependable and appropriate for usage.

Primary & Secondary Keys

Keys are essential in creating database to uniquely identify records and create links among
tables. The most common types of keys used in normalization are:

~ Primary Key:

Aprimary key is a minimal set-of-attributes that is exclusively able to identify arecord. Itcanbea
single attribute or a combination of attributes.

> Candidate Key: 40

A candidate key is a single or a set- -of-attributes that, allow identitving ry a — uniquely.
Though there may be severat candidate ae only one is thosen to be the primary key. The rest

> Foreign Keyan) if
Aforeign key isa field in one table that creates a relationship with another table by referring to its
primary key.

> Composite Key:
Acomposite key is a combination of two or more attributes that distinctively identify a row ina
database table.

Data Normalization

Akey component of relational database management is data normalization, which focuses on
minimizing duplicate data. To ensure effective and consistent data storage and speed-up
database access, the contents are divided into smaller interlinked tables. Data redundancy or
duplicate storage of the same information is a common problem in databases, which causes
problems in maintaining consistency and increase chances-of| inaccuracies ‘during updating of
data. By dividing the data into more manageable and) inter-linked tables, normalization solves
these problems. Every table’ i ucnvaly a Separate entity with keys defining the relationships
among the entities.

> Without. RNIN databases fteeapeanty show inconsistencies and abnormalities during
updates or deletions. For example, a database containing customer information with several
addresses would require changes in many locations for every address change, increasing the
chances of mistakes. Normalized data addresses this by creating various tables for customers
and addresses, which are connected bya key like customer-ID,

Normalization steps for a database ore:
> First Normal Form (1NF);_ —,
In INF tables have atomich ; valuesatong with repeating groupings /multi-valued cells are removed.
> Second Nafmal Form (2NF):

2NF ensures that every non-key attribute is dependent on the whole Primary key.

> Third Normal Form (3NF):

In 3NF transitive dependencies, in which one non-key attribute relies upon another non-key
attribute, are eliminated. For example, while developing a small database for a laptop shop the
initial information may look like:

Fora laptop shop if we want to create a database, the steps willbe as follows:
Step 1:

Classify entities along with the attributes, which are:

> Customer: C_ID, C_Name, C_Address, C_Phone
»> raPtoP: L_ID, L_Name, L_Price, L_| sere

Step 2: :
Let usiniti ally create A'sing able to represent all the data: _
1 20-11-2024 | C1 | Qamar | Housert23. | 123-4567 | Lt | Dell x5 13 yo0000 | Delt 1
2 aieit20ra | cr | Mahub — | House: 456 | 987-6563 | 2 | MacBook air 9000 | Apple =| 2
3 22-14-2024 | 3 | Qamar | House:123 | 123-4567 | LI | HP Spectre x3so | 120000 | HP 1
4 23-11-2024 ce mahteb House: 456 | 987-6543 4 Dell XPS 13 100000 Dell 1
5 24-11-2024 | CS | Chaand =| House: 789 | 543-2109 | 15 | MacBook Air 90000 | Apple 2
Step 3;

To normalize to 1NF we need to findrepeating groups, whicharet B\ (COM

Customer information thatis repeated, for each order, \ReDy
Laptop information that is repeated for each ‘order.

So, let us create separate tables.as follows:

> Custoniat (CID, C_Name, C_Address, C_Phone)

> Laptop (L_ID, L_Name, L_Price, L_B8rand)

> Order (OrderlD, OrderDate, C_ID, L_ID, Quantity)

Hence, 1NF Tables are:

OS Fs A Ds sie ste kk eh

f js

20-11-2024

2 21-11-2024

2 | ata ai
Aces) et |
NINN NNO] 2 a4-t1-2004. | c3 | 2] 2
Step 4: we

To normalize to 2NF we need to detect partial dependencies, which come out to be:
OrderiD depends on OrderDate, but not on C_ID or L_ID.
As aresult, we need to create a new table:
OrderDetails (OrderID, OrderDate)
Asaresult, 2NF Tables are:
OrderDetails

Order

1 | 20-11-2024

2 21-11-2024

5 24-11-2024

(8 CED LE A eR A CE YD ES) eT NED VAR PREY RW rn A A A RS eo
Cy CS rs PS Py re ee ces

Step 5: \ | -
Lastly, to normalize, to ane We ought to identify transitive dependencies, i.e.:
L_ID in. the Order table depends on L_Name, L_Price, and L_Brand, which are attributes of the
Laptop table.
To remove transitive dependencies:
The Order table now only references the L_ID.
Thus, the 3NF Tables are:

C2 | Mahtab | House:456 | 987-6543 12 | MacBook Air | 90000 | Apple

~¢3 | Chand | House:789 | 543-2109 13 | HPSpectre x360 | 120000 | HP
Database Tools

Various database tools are available for data management, with Microsoft Access and SQLite
being two popular options. MS Access, part of the MS Office suite, is simple to install, easy to use,

‘ and offers a user-friendly drag-and-drop interface. It is commonly used by individuals and small
organizations for tasks like inventory, project management, and event planning. MS Access also
integrates well with other MS Office programs like Excel and Project SQlite | \is a lightweight
database system that stores data in a single fite. It is, ideal for a slications needing local storage
and is widely used in mobile apps and scenarios met do not require a large database server. SQLite
is simple, efficient, and ea ytou \\WS

Advantages of SQLite; 4
saLite occupies small space making it suitable for applications with limited resources.
It is easily integrated into applications, hence becomes easier for use and deployment.

SQLite has a serverless architecture which eliminates unnecessary dependencies.
The complete database is saved ina single file.

3.2.10 Create a Database _- { : Oe WW) \\\
1. Installation of SQLite ; f \\ Whee

To download and jnstall Shite ¢ on your Windows system, first go to the official OF io
SQLite website (https: //sqlitebrowser.org/dl/). Look for a Download" button and | p= 7
select the right download for your system. SQLite normally comes with already
compiled files. Select the version that matches your Windows operating system | I
and click the download link. The browser will prompt you tosave the file. Choose a

suitable location on your computer, such as the 'Downloads' folder. After the download is finished,
you will notice that the file is a compressed (e.g., aZIP) file. To access the SQLite files, right-click
the downloaded file and select “Extract All". This will create a new folder containing the SQLite
files which are ready tobe used.

To check whether the SQLite was successfully installed, launch the ‘Command Prompt’ by typing
“cmd" into the Windows search bar and click it. After opening the Command Prompt, use the ‘cd’
command to navigate to the folder where you extracted the SQLite files (for example, ‘cd
C:\Downloads\sqlite\’). Next type'sqlite3' and click Enter. If_the; installation. was successful,
SQLite's command prompt will appear = that it is ready foruse, |

+ © seremmencrengiey ral ~\ \ (Oe Fae ceuene 20

NON J
AN q
~ Downloads
(Please consider sponsoring us on Patreon @)

Windows
Our latest release (3.13.1) for Windows:

+ DB Browser for SQLite - Standard installer for 32-bit Windows
* DB Browser for SQLite - .zip (no installer) for 32-bit Windows .
+ DB Browser for SQLite - Standard installer for 64-bit Windows
© DB Browser for SQLite - zip (no installer) for 64-bit Windows

Free code signing provided by SignPath.io, certificate by SignPath Foundation.

2. Database Creation

To create anew SQLite database, launch the ants Cofrimiand:-Line interface (CLI). To access the
interactive SQLite shell: \)

> Open your terminal or ‘commandprompt hind type’ ne'sqlite3 and press Enter.

> Once inside the SQLite shell, use the command ‘.open NBF.db' to create a new database namely
'NBF.

This command creates a new file, ‘NBF.db’ in the current directory to store your database. And we
have successfully created a new SQLite database.

EE 0 a ——§

| Wc SN ED sR SB

aati

——

fe i Men Coe oe eee! elk ves \~* ' io
a amt tence toe tame mee eee Hoe : _ .
‘eakaatem Payre nel) \ ee
F ssentaendlll diamante wikia Paves ied - i-_ eS
t a tk tk a s =
aoe TN i — ]

‘Tatton A |

L all

a)

Tomer ie)

3. Creating a Table

As a next step, use the ‘CREATE TABLE’ command to construct a table in the database. This
command takes in the table's name, column names and data types. For example, we can create a
table called ‘Laptop’ with four columns: ‘L_ID' (an integer primary key), ‘L_Name' (text), 'L_Price’
(integer) and ‘L_Brand’ (text). So far only the schema is created and it does not contain any
record. ‘

TABLE Laptop (
L_ID TEXT PRIMARY KEY,
L_Name TEXT NOT NULL, | \
L_Price INTEGER | NOT NULL,
t Brand a Be oe

auelwn

Growse Dats «= EdtPragees = Exccuie SQ.

ible [Stapp PRS ot by AO) @ fe!

LUD tjteme Lprice i frend] ~ | Table Created

4. Adding Record(s)

Once the table is created we can use the INSERT INTO’ command to enter a single row in the table.
This command requires the table name, column names and values for the record we wish to add in
the table. Be careful touse the values according to the schema, sequence matters.

1 INSERT INTO Laptop (L_ID, L_Name, L_Price, L_Brand)
2. VALUES ('L1', ‘Dell XPS 13’, 100000, 'Dell')#,\

rate:{ Stipe ee ob DO ds AMO

AN le See Lpree —_L_Brand
INJ\ [rater Fater |Fiéter rites
1 fa Dell XPS 13 100000 Dell «—> | Single Record Added

ate bes Ml we

—

Rather than adding single record; we'can add ete: ealirs as well using a single ‘Insert Into’
command as shown in Fig3. 24..\ be

1 INSERT hero Txptop ({L_ID, L_Name, L_Price, L_Brand)
2 VALVES
3 ("L2', "MacBook Air’, 90000, ‘Apple'),
4 ('L3', "HP Spectre x360', 120000, 'HP');
5s |
Database Structre Browse Data Edit Pragmas
Table:[uaptp SBS IE
wd t_Name L Price \_Brand
[Ftter [Fiter |Ftter etter]
Li | Dell XPS 13 100000 Dell
Multiple Record Added « .
242 MacBook Air 90000 Apple

3.L3 HP .Spééere x960/120000 HP

Inthis fashion, we can create. additional tables and ‘ita the data.
5. QueryingRéeerds from Table using Select \

‘Select’ is the mostly used query to select records 1 sexect Ll wROM Customer;
from the table. An “ means all records in that || |
particular table. Alternatively, we can mention the
column names and only the specified columns will CD Chee hates C fran

* 1 Cl Camar Mew Address 123-4567
be displayed for all records. ig Scere mes
Though select query fetches all records from the " 3C3 Chaand Mouse: 789 543-2109
table but we can apply condition using where
clause to get matching records. The matching can Select AUR ;

be a single or multiple records satisfying the
condition, PRE22 rig microm Tab ig
[1 SELECT * FROM Customer WIAA

||] Activity 7

2 C_ID = 'cC2!';
3. OI \:

Populate data for tables ‘Customer’,
‘Order’ and ‘OrdreDetails’.

CJD Came = C_Address |e Phoe

12 Mantab House? 436) 507-6543

v

F output | Record with ID ‘C2’
Output

rep
boa

6. Update Record a7 i Customer
For updating a record of \a\particular | |2 C_Address = ‘Hew Address' -
column, ‘update’ command is used. A} |? Sa SEE?

good practice is to use select
Statement with where clause so that Detabese Struct Doenati eats e sq

the desired record is retrieved. —— i» Be i
> 0

Thereafter for the same condition use

the update command, =— he
[Fitter ]
coe
Update Record [=
7. Use of Order By Clause

There are scenarios where records should be displayed in a sorted order. For that reason ‘order by’
Clause is used in the query and the result will be displayed, in: ascending ‘erder, by default. An
additional 'DESC keywords is used with ‘order by’ clause: to display the results in descending order.

i SELECT * FROM Customer = [| SELECT * FROM Customer
2 |ORDER BY,C Name 2 ORDER BY C_Name|DEsc: |
3 fann = sl _

CD Care C_address C_frore
C. Name Address Phone
Dc c . t 1CL GQemar Mew Adcress 123-4567

1 C3 Chaand House: 789 543-2109

+

262 Wahtab House: 456 $57-6545
2 C2 Mahtab House: 456 987-6543 3.C3  Chasnd Mouse: 789 $43-2109

f}3 Cl Qamar New Address 123-4567 [-econdng |

a a rT
Rr

8. Deletion of Record(s)

You may delete a single or multiple entries from a table using ‘Delete’ command. However the
table structure will remain in the database. It works just like select statement with an ™ all
records will be deleted while using ‘where’ clause only the selected record(s) will be deleted.

1 DELETE FROM “Order” WHERE L ID IN (Li, *L2", 13) 1]

‘ep = __ Js 3\

QdeID C§D 42 Quantty$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-3.3$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$3.3$pause_text$, $pause_text$Techniques for Testing and Debugging$pause_text$, 32, $pause_text$88-92$pause_text$, $pause_text$3.3 Techniques for Tarte & Debueging |

3.3.1.Debugging | NT

Debugging is the process to SN iyne the code for bugs and errors and help in locating them, such

that when fixed error-free program can run smoothly and deliver desired results. The simplest of '
debugging involves adding multiple print statements in a program to get the idea whether the

program is behaving as expected or not. This does not mean that we should add print statements z
on each line or every second line. The idea is that wherever some formulae, expression or a

critical value update is in the code, using print statements it should be validated that particular

variable, line or block of code is behaving as desired.

To make the point clearer, let us refer the matrix transpose example as shown in Fig. 3.27. Here
on line 8, we have intentionally placed a bug, by switching the positions of the matrix indices.
Once we run it the output shows that matrix and transpose matrix are same. So, within the nested
loop, we have placed multiple print statements which we not only label the print statement for
identification purposes, but also print the values of different variables and data-structures. For
example, Print-1' on line 6 ensures that the ‘new_row’ gets always initialized whenever the outer
loop index updates. Similarly, ‘Print-3' on line 10; prints the wvalues' which will be appended in the
transpose matrix after completion of the: inner loop) Online 9, ‘Print-2' is placed inside the nested
for-loop to print the values of matrix indices and points out that the values of matrix are as it is
assigned to transposeand needs to be changed.

matrix = [[1, 2, 3],[4, 5, 6],[7, 8, 9]]
transpose = [}

1

2

3

4|}for col in range (len(matrix[0])):

5 new row = []

6 print('Printi-Outer Loop: * new _Fow)
7 for row in range (len (matrix

8 new_row. spendtustxiehestl [soap
9

print ('Print2-Inner Loop: row: ',zow,'- col: ', col)

19) print('Print3-Outer Loop: ',new_row) .
11 transpose append (new_row)

12) for row in transpose: i Peintl-Outer Loop:

13 print (row) Print2-Inner Loop: tow:

Print2-Inner Loop: -
Print2-Inner Loop: =
Print3-Outer Loop: as { FS}

Printl-Outer Loop:

Print2-Inner) Loop: tow: 0 = col: 1
~ \ \Pednt2-Inner Loop: row: 1 - col: 1
, |, |Print2-Inner Loop: row: 2- col: 1

[Output | Print3-Outer Loop: [4, 5, 6]

\\ TSS" | |Peintl-Outer Loop: []

VW WAL . Print2-Inner Loop: row: 0 - col: 2
INE iv Print2-Inner Loop: row: 1- col: 2
i 7 Print2-Inner a: row: 2= col: 2

(7, 8, 9}

tf an ile anes —-—y a (is oc ee a acam kal aoe oe ; é
ou eo tl ope BA i. ad eam ed ea a el = A ed RY ed a a
This code performs the transpose of a 3x3 matrix (swapping rows with Columns). Here's a simple

explanation: A we A\O\e3e

> Line 2-3: Initializes a matrix and an empty list transpose to store the result of the transposed
matrix. INNJobRe

> Line 5-8: The outer loop goes through each column in the original matrix. Inside this loop, a
new row (new_row) is created.

> Line 9-12: The inner loop iterates through each row of the matrix, appending the
corresponding column value to new_row.

>> Line 14-15: Once the inner loop finishes, the new_row (a transposed row) is added to
transpose.
>> Line 16-17: Finally, the code prints the transposed matrix by printing each row in transpose.

Advanced debugging involves more than basic print commands by using techniques like
breakpoints and watchpoints to identify and fix bugs and errors, Breakpoints are placed on the
line of code while watchpoints are set on variables and expressions or formulae. Multiple
breakpoints and watchpoints can be placed ina program. These methods aré especially useful for
handling complex issues. 5. Nana |! ce

The same code of Fig.3.27-can be ptaced in 'a\debug- mode in af IDE like Visual Studio.Net or an
online IDE like REPLIT which providela better GUI interface like selecting the line and setting the
breakpoint on the said lines When run in debug mode step by step, the debugger not only stops at
the breakpoint: but also provides the values of the different variables and data structures. This
helps in analyzing the data and overall behavior of the program. Fig. 3.28 shows the code while
the debugger is on, reflecting the different variable values and the corresponding breakpoint set
atline 6.

11 v for row in transpose:
12 print(row)
bB)

@mainpy «> Conole Di Debugger + @ mainpr Teoma [Dioeoaae =) QO:
nen? Debug main.py (debugpy) 7
1 matrix s ((1, 2) 3], [45 5, Oh, (7. Os 90)
; transpose = [] @rr»
4 tor col in range(len{matrix{6))):
5 new_row = [] Breakpoints
6 for tow tn range(Len(matr ia) >:
7 new_row append mate ixicot}{row]) nalrmizahd
8 print("row: %, col:wd", row, col) r
9 transpose. append( new_row) Variables
4@ print('\n")

col ANT

| mate bbs

\\ Vy newrow Gist:

Tow wits

> transpose Nistt

> spectal var lables C

.
If) 2. 3), [4 5% Oh D2, & ON
ul
é

SS SS SS LS NS PS EE PS SS SS a SS SN |

aim = SAR pt —

i

3:3.2 Python Unit tes

Python's built-in basin Inert is a tool that helps you check if your code works in the
desired way. Rather than manually testing your code by running it, unittest lets you write small
tests that check specific parts of your program. You may check it for some values to check
whether it is returning the desired and correct result. But as the lines of code increase the code
may become compilcated to test it manually. unittest is quite useful in such scenarios to write a
set of tests to ensure the function is executing correctly for various inputs.

So, for a written function that performs some operation, you would write another function (a test
function) to check if the first function gives the correct result. Use assertions to compare the
actual output with the expected output. For example, you have a function that adds two

numbers, like:
1 def add(a, b): - # Function to be tested
2 | return a+b me ORE
3 1FZ\ Co”
4 def test_add(): , Gt Test | function |
5 result = add(2, 3)\\ \ G Tests case 1: ‘Check if 2 + 3 equals 5
6 assert _resiy aa | \5, 3 Test failed: Expecte {result}
7 ANN] o ‘
8 hesult = add(@, 6) # Test case 2: Check if @ + @ equals @
9 assert result == 8, f° lest failed: ape oo* {result}
10
11 result = add(-1, 1) # Test case 3: Check if -1 +1 equals @
12 assert result == @, f’jest failed: & c {result}
13
14 print("All tests passed!")
15

16 ~=— test_add() # Run the test function

On line 1 the add() function adds two numbers. The test_add() function on line.4 tests the add()
function with different inputs, like as input parameters two positive numbers are provided on line
5, two null values on line 8 and a positive and negative humnber on line'11, The assert statement
checks if the output of add() matches tie expected value.-if hot; it raises an error with a custom
message. If all assertions pass, itprints “Alltests passed!” :

To have a better understanding y you may check ff for different values and results, As a next step,
we assume thatexpected result was 2 on line 12 and we oversaw the negative value on line 11. So,
definitely we would get the Test failed: ...' message. To investigate it we can debug the code by
applying breakpoints in the code:

1 def add(a, b): | © Function to be-tested
2 ] retur a be~ \\ * 4 ‘
4 def tet lad: # Test function
5) JY Nuresuit = add(2, 3) # Test case 1; Check if 2 + 3 equals 5
‘ A assert result == 5, floc! 1 pected {result}
7
8 result = add(@, @) t Test case 2: Shack if O+ 0 equals 8
¢ es: assert result == 6, f'lcst failk x ¢ bit ' {result}
1¢e
11 result = add(-1, 1) # Test case 3: Check Af -1 + 1 equals 6
@12 assert result == 6, f fost ‘0 i cot {result}
13
14 print(4! tsp ia |
15

16 —test_add() # Run the test function

Let's execute the code and debug it. We deployed 3 breakpoints on line 6, 9 and 12 to track the
values to be checked, As watchpoint we added Li easl pra ne the, (debugging starts and it
stops on first breakpoint, the result isas expected, \

vy VARIABLES Ci) Users > hp 2 Destibg/ ® \sitedt pi sa) ail
wv Locale 4\ \ def ade(ay\ bp: \\_ ‘
result « | {\ | keturn'a'+°
, NINN DY | OG def test_add():
WN result = add(2, |) st
& assert result == 5, FTest failed: Expected S but got {result}* result = 5
idioma a result = add(®, 8)
pesuls'S °° assert result ==), f*Test failed: Expected @ ‘put got {result}*
we
u result = add(-:, ate ' } robe
e212 assert result == °, f*Test failed: Expected @ but got {result}*
3
u print(*All tests passed!”)

‘ test _add

Same goes with the second breakpoint.

v VARIABLES e ) Users yhp ) Desktop > @ unittestt.py ) QB test ade
Locals 1 def add(a, b): ot '
result +e 2 return a+b :
ce 3
@ 4 = def test_add(): # Test
5 result = add(?, ()\ a ( Ne
«6 assert result s«—,\f*Test fated: crpecces 5 “but got {result}*
ral
ache De \ fe rresae = 2000)
ronalt. «0 \ 9 \] \ \assent result a= 0, F-test failed: Espected r but wot {result}* result = @

result = add(-1, 1) < 1
assert result == 9, f"Test failed: lepected r) bet gt {result}

print(“All tests passed!")

test_add() @ Run the test function

SS SS SS a SS A LY LS A SS LS LS CY NS eS CS AS CE RY ees es ey
> — — ¢ m2 > =e a ant

Ft9 oR = se

However, for the third breakpoint the result variable is flagged in the code and watchpoint shows
the mismatched value as compared to the expected value to track the bug.

> ARAL JN BC) ers > hp? Desktop > & unittest py >
~ bones def add(a, b): © Function to te sested
> special variebles 2 return a+b
rewul' 3 .
' — 4 def test_asd(): 2 Test function
, s result = add(2, 3) a Test case 1; Check if 2 ¢ 3 equals 5
e6 assert result «= 5, f*Test failed: Expected 5 but got {result)” %
7
s result + add(o, 6) # Test case 2: Check if @ + @ cquals @
es assert result == 2, f*Test failed: Expected @ but got {result}*
a 18
ron: 8 x ou result = add(-1, 1) # Test case 3: Check if -1 + 2 equals €
Bw assert Dresult «= 7, f Test failed: Expected © but got {result}™ result « @
B
“ print(*All tests passed!)
as
16 test_add() # Run the test fusetion

The same code is changed for multiptication and tests are adjusted accordingly, Will.all tests be
passed? Ifnot, which one will fail and why? Try debugging the coded | (©.

def multiply(a,.b):
return a * b\\ \\ \\ \\\

ani WN] Ee

deftest nultiply():

1

2

3

4

5 result = multiply(2, 3)
6

7

8

9

assert result == 6, f"Test failed: Expected 6 but got {result}"

result = multiply(4, @)
assert result == 1, f"Test failed: Expected 1 but got {result}"

18

11 result = multiply(-1, -1)

12 assert result == 1, f"Test failed: Expected 1 but got {result}"

13

14 print("All tests passed!") *
15

16 = test_multiply()

ry

;
is Gow eu bars tee hes eile po) Vu Sas
A SE GA 7 DW 2 — 5 RD SS RAR UD eA ERED 1 BG a = eC Ha$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u3-summary$pause_text$, 12, 3, $pause_text$Programming Paradigms and Advanced Python$pause_text$, $pause_text$summary$pause_text$, $pause_text$Unit summary$pause_text$, 33, $pause_text$93-93$pause_text$, $pause_text$Summary

* Programming Paradigm: Refers to different styles and methodologies of programming
used to sdive problems, making code more structured and easier to manage.

* Complexity Reduction: Helps to break down complex problems into simpler parts
resulting in easier to understand and solve.

: Functional Programming: programs are developed in the form of functions.
* Object-Oriented Programming (OOP): Revolves around the use of objects and classes to
represent real-world entities.

=> List in Python: A data structure that stores an ordered collection of items which can be
accessed by their index. Lists are mutable i.e, their contents can be changed.

>. Dictionary in Python: A key-value pair data structure used for mapping keys to values
such that every key in a dictionary is unique and values can be accessed using their

corresponding keys. -

* Files in Python: File handling allows Python programs to (cr fom and write to files and
store data Perea Comma operations include opening, reading, writing and
closing files,

> Databases: Astruetured comet of data used for efficient storage and retrieval. Tools
like MySQL, SQLite, and PostgreSQL are commonly used for managing databases.

> Data Normalization: A database design technique aimed at reducing redundancy and
dependency by organizing fields and tables of data.

® Primary Key: Is a unique identifier for records in a database table emphasizing each
record can be distinctly retrieved or updated.

5 GUI in Python: A graphical user interface that allows users to interact with applications
visually, using elements like buttons, text fields and windows, etc. Python's pygame
library is commonly used to create GUIs.

> Nested Lists: Lists within lists are nested lists that are used for storing and organizing
complex data structures like matrices. ;

© List as Value in Dictionary: Python allows the use of lists.as values jin ‘dictionaries such
that multiple items can be stored under a single key. ;

= Testing in Python: Testing ensures the correctness of code.

> Unit Test: Unititesting focuses on testing small, isolated units of functionality, such as
individual functions or methods.

>> Debugging: The process of identifying and fixing bugs or errors in a program. Techniques
include using print messages, where messages are printed to the console to help track the

flow of a program, and more sophisticated tools like debuggers that allow stepping
through the code line by line.

En Eo 0$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u4-intro$pause_text$, 12, 4, $pause_text$Machine Learning, Data Visualization and Hypothesis Testing$pause_text$, $pause_text$intro$pause_text$, $pause_text$Unit introduction and learning outcomes$pause_text$, 34, $pause_text$98-98$pause_text$, $pause_text$“te Learn ing Outeonies bm

At the ind of this unit ‘Peuserits will be sable to;

analyze data and identify key model performance metrics of real-world machine
learning models.

explain.and create a data visualization using data visualization software (for example,
Structured Query Language (SQL), Python, or R)

learn how to form hypotheses and perform hypothesis testing. Students will learn to
communicate f ndings using ¥ advanced data visuals and tie them back to hypotheses.

‘¥

RE oe

Machine Learning Process

p» sonaie — oF we Mil) — — IB

TRAINING
DATA Algorithm Learning Trained model Results

8 AD A QD EN > GN Se SD Fe FY AER SUN ee PSs$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u4-4.1$pause_text$, 12, 4, $pause_text$Machine Learning, Data Visualization and Hypothesis Testing$pause_text$, $pause_text$4.1$pause_text$, $pause_text$Machine Learning: data types, rule-based vs ML, model building$pause_text$, 35, $pause_text$99-105$pause_text$, $pause_text$a a a a es a ee a ee Se es es
v ia ‘ikke 3
; .. =
eS
Gata

7 hatroutiction

Machine Learning isa etna in which computers learn from existing data to make new decisions.
Acomputer learns from the predefined rules, which are provided at the time of training it. These
algorithms are designed carefully with the help of raw data and then transforming it into useful
models. These models are assessed based on their performance in various environments. During
these assessments, the models learn patterns and improve their performance. After attaining a
certain level of accuracy, these models are able to predict future values based on the past data
patterns. After analyzing the results obtained by such machine learning models, we can
understand cause and effect relationships in data. In this way, we can use data and computers to
visualize the future results based on existing data

Incoming Mails

Spam Filter

—__—

| Spam mail to a holding area Non-spam mail
(or to the trash ) to your inbox

We can understand it with the help of an example of Email Spam Filter, A spam filter learns from
past emails’ labels whether they are spam or not. When we mark some email in our inbox as spam
the machine learning model learns from the keywords used in that email. Next.time if we receive
an email that contains similar words, which were used in “previously marked'spam” email, it will
automatically send that email into spam folder. \ | ‘

4.1 Data Types

Data is a collection of. raw facts and figures collected from different sources. In data science and

machine learning data is categorized into various types. The following table provides a brief
description and example of some data types:

PT ee a er ee ee ———— — — ld

Numeral |i gama dts and used tw represent | Marks, Salary, Age
Categorical It is data which has discrete value. It is further | Nominal: Male, Female, Color Categorical:
divided into Nominal data and Ordinal Data, | Rank, High, Low, Small, Large. .
Boolean It has only two possible values Oor 1. True/False, Yes/No
Text Data It contains a sequence of characters. Description, Review, Feedback
TimeSeries | It is collected over a long period of time. Stock price, weather data
Image It is represented asa pixel value inthe image. | X-Ray, Ultrasound, Photographs
Audio It is in the form of sound waves. Speech, Music
Structured _| It is organized in the form of rows and columns | Spreadsheet, Database
(tables). ‘
Semi It is organized in some specific formats, but XML,JSONfites)\ (CO)
Structured | there is nofixedpattern/schema. © TWA |
Unstructured | It is without any ania structure ON ay Emails, Web Pages.

Introduction to, Wilchine e ; Learning

Before going into the core concepts of machine learning, it is important to understand the
foundational topics that make these systems work. These include understanding how models are
trained, evaluated, and improved using data, as well as learning the key metrics used to measure
the performance of these models. The following are some basic but important concepts about
Machine Learning. These are essential building blocks to understand Machine Learning models

and related topics.

4.1.1 Difference Between Machine Learning and Rule-based Algorithms

Machine learning models learn from data to make decisions. They adapt and improve over time as
they process more data. Whereas rule-based algorithms follow fixed instructions. They do not
change unless we deliberately update them. Machine learning can handle complex problems and
unexpected situations. Rule-based systems are simpler and only work well ifathe rules are
correct. Machine learning models are flexible and can learn.new things. Rule-based systems are
consistent but need new rules for aiferens Problems. Machine learning js more dynamic and can
handle a variety of data. Dv},

Both Machine Learning ae pute iS Shatin si their advantages and limitations, which is
asfollows: aj hu

Advantages of Machine Learning:

it can handle complex and unstructured data. It can automatically learn patterns from data
without any explicit programming. It does not require expert knowledge of human intervention.
Its accuracy depends on the size of the dataset.

OY he el Ae St AA AR A Sd MAN YN RAM RA 2 A Ka > A MR MB 8
Advantages of Rule-basedAlgorithms; _ oy an \

It does not require large datasets. At can work Stel w with limited data because it depends
upon predefined rules. Its, performance i is consistent with the same set of rules. It requires fewer
resources and can be iinplemented easily.

Limitations of Machine Learning:
\t does not perform well if data is too little. Their decision-making process is complex and cannot

be easily interpreted. It requires significant computational resources. If the model is too complex
it can lead to overfitting. If training data is biased it can provide wrong results.

Limitations of Rule-basedAlgorithms:
It has limited flexibility, as it is not adaptable to new data which is not anticipated in predefined

rules. It can provide wrong results if data is unstructured or ambiguous. It cannot learn from data.
If too many rules accumulate it can slow down the system.

4.1.2 Model Building in Machine Learning

Model building in machine learning involves several key steps to develop a system that can learn
from data and make predictions or decisions. At first, data is collected and-preprocessed to
ensure it is clean and suitable for analysis. This might involve, hormalizing values, handling
missing data, and encoding categorical varjables. After data preprocessing, a suitable machine
learning algorithm is chosen based on the, problem athand, whether it's classification, regression,
clustering, or another type, The\ algorithm is then trained on the dataset, adjusting its
parameters to rniniee € errorand improve accuracy.

During training the model's performance is evaluated using a separate validation set of data to
ensure its accuracy about new unseen data. Once the model is optimized, it is tested on a final
test dataset to assess its effectiveness. If the results are satisfactory, the model can be deployed
for real-world use; otherwise, it may require further improvements in code. Throughout this

or)

|

ai.

process, every time the model reads data and ca Iculates resutts, the dtgorithn keeps on n learning.
Repeated refinement and evaluation nee in achieving a model that performs well and meets the

specific needs of the iam

Step-2
Data cleaning
and Feature
Engineering

Step-3
Model
building for
selecting
correct ML
Algorithm

Step-4
Evaluate
model

Key Termsin Model Bui id ag Using Michine L Learning:

To understand the entire process of
model building using Machine
Learning, some key terms are
necessary to understand. We will
_ takeareal-life problem, so that we
can better understand each term.
We want to develop a model which
can identify or differentiate the
images of dogs, cats and horses. We
must have a reasonable collection
of images of all the three animals.
Now we will learn each key term
with reference to this example as
following:

Data Training Needs

@ Training data @ Test data

Feature Engineering: Feature enginecring is the process of selecting and transforming the most
relevant data features to improve 4 model's performance. For example, if you want to predict
that agiven imageisof adag, cat or horse, we have to make a list of common and distinct features

of each animal i.e. size, color, appearance, shape of eyes, ears, hair, nose etc. Our model will
keep data about all possible variation of features of these animals, so that a sitting horse cannot.

be confused with the image of a big size standing dog.

Test-Train Split: A test-train split divides data into two) parts i ih e HANNE e)) (main portion) and
test data (smaller portion). In our example we decided to’ make a test train split of seventy and
thirty percent. This ratio: shoutd be chosen wisely. if we provide too much data at the time of
training our model with overfit. \If-we provide too little data for training, then the model will
underfit. J

Model Training: Model training is the key feature in Machine Learning. It helps the model to make
decisions which are more accurate and meaningful. Without proper model training, the machine
is unable to decide about the new data. Supervised Learning, Unsupervised Learning and
Reinforcement Learning are commonly used Machine Learning models.

In supervised learning, the model is trained using labeled data, where the correct output is
provided for each input. A common example of a supervised learning algorithm is Linear
Regression, which is used to predict continuous values such as prices or temperatures. .

In unsupervised learning, the data is unlabeled, and the model tries to find patterns or groupings
on its own. An example of this type is K-Means Clustering, which groups similar data points
together, such as in customer segmentation. -

Reinforcement learning involves a model that learns-by interacting with an environment,
receiving feedback in the form of rewards or penalties, Apopular algorithm in this category is Q-
Learning, often_used in game. playing of robotic navigation where the model learns to make
decisions to maximize im rewards. \

Overfitting; It AINE when a machine learning model learns the training data too well,
including its noise and irrelevant details. This makes the model perform very well on the training
data but poorly on new, unseen data because it's too specific to the training set.

Underfitting: It occurs when a model is too simple and fails to capture the underlying patterns in
the data. As a result, it performs poorly both on the training data and on new data, as it hasn't
learned enough from the available information.

Model Assessment: A Model assessment evaluates a model's performance using parameters like

accuracy, precision, and recall. Keeping in view our example, we provide 100 new images of cats,

dogs and horses which were not part of our train and test data. If our model predicts the correct

‘ results for 80 images and for rest of 20 images it predicts wrong labels, like it gives horse label for
an image of dog then the accuracy of our Machine learning model is 80%.

Accuracy: This is the percentage of total — that are EPTER It tellsshow often the
model is right overalt.

Gaardcr Padeehdns
~ Total Predictions

Precision: This WAINNIE how many of the predictions the model made for a certain class (e.g.,
“positive” cases) are actually correct. It's about the quality of the positive predictions.
True Positives
True Positives + False Positives

. Gea ey
immu i i i nm a

aN avaynciss

Precision =

Recall: This tells how well the model identifies all the eine pane Casts in the data, It shows
the model's ability to find all the relevant instances.

. Re call te ' True Positives
NN True Positives + False Negatives
True Positive (TP): Model predicts "Cat,” and the actual animal is a Cat.
False Positive (FP): | Model predicts"Cat,” but the actual animal is a Dog or Horse.
True Negative (TN): Model predicts “Not Cat,” and the actual animal is a Dog or Horse.
False Negative (FN): Model predicts “Not Cat,” but the actual animal is a Cat.

F1 Score: It is the harmonic mean of Precision and Recall. It balances the trade-off between
precision and recall. It is very useful when the dataset is imbalanced, giving a single score that
reflects both precision and recall performance.

Fl =? Precision - Recall
Sean Precision + Recall

Training Data: Training data is the main dataset used to teach a madel to make) predictions or
decisions. In our example we will provide a reasonable. number of images of dogs, cats and horses
from our huge dataset. If we have a total'of one! hundred’ thousand i images, then we can provide
sixty to seventy thousand images to, our \Machine Learning Model to learn. Each picture will
contain relevant labels ike Gat, doy or horse if we are using supervised learning technique. These
concepts have been already discussed in Grade 11.

Test Data: Test data is a small portion of data that we decide to use for evaluation purposes of our
Machine Learning model. For example, after providing training data when our model is trained,
we can provide unknow images from our dataset and check whether the model provides the right
answer or not. These images will not be given to our model at the stage of training, rather they
will be from that forty or thirty percent of images which were not provided at the time of training.

Machine Learning:
al ™ :
Sample
|

Label dog cat horse — °5

Human Learning:
We learn through

FS re es ee Os Se es Sy ee et oe Se eee =o ws etn$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u4-4.1.3$pause_text$, 12, 4, $pause_text$Machine Learning, Data Visualization and Hypothesis Testing$pause_text$, $pause_text$4.1.3$pause_text$, $pause_text$Learning from Data$pause_text$, 36, $pause_text$105-106$pause_text$, $pause_text$4.1.3 Learning from Data, \\Yo

In machine learning, beets find
patterns in data. The more data
the model has, the better it can
learn. These models improve
their performance based on

Cat
* feedback from the data. Learning | A'

Machine —
Learning Model
Cat

+

from data helps the model make
accurate predictions. Different thaining B
algorithms work better with gs

specific types of data. Learning Cat Dog
involves understanding trends \ y,

and patter the es
model sees more examples, its

performance improves. Data quality affects how well the. modet learns. For example, if our
dataset contains very clear images of cats; dogs and horses, the learning of our model will be good.
Continuous learning keeps the model accurate and improves its accuracy over time. Good data
helps models learn and make better predictions.

4.1 .4 Algorithms ford Different Data Structures

Selecting appropriate algorithm for Machine Learning model is very important. There are certain
guidelines which help us to decide which algorithm we should select. There are numerous
algorithms available. It is important to understand which algorithm is more appropriate and
provide desired results. The following are some key concepts to consider while choosing the right
algorithm:

Algorithm selection according to data type:

. 1, Structured data: It is organized in tables with rows and columns. The structured data is
easily searchable and quantifiable. The examples of structured data are databases,
spreadsheets, and CSV files. Traditional algorithms like regression and classification are .
suitable for this type of data.

2. Unstructured data: it is unorganized data and has no specific structure, It includes text,
images, audio, and video files. The unstructured data lacks a predefined format. The
example of unstructured data are social media posts) emails, and sensor readings. Advanced
algorithms like neural networks are suitable for this data.

Supervised learning uses labeled data to train models. Unsupervised learning finds patterns in
unlabeled. data. Regression algorithms predict continuous values like prices. Classification
algorithms-sort data into categories. Clustering algorithms group similar data points together,
Neural networks are used for complex patterns and large data. For example, if the data is a
collection of cat images, then there will be very complex patterns like colors, shapes, textures,
position of the cat, angle of the picture etc. Neural networks can handle this complex pattern

eer oy) yl) ee) ee) ee ee ee ee

op op rie

easily. Similarly, if size of our dataset is very large, for Sahn we take ‘social media posts on the
topic of COVID-19, it will havea, huge humber of posts. Neural networks can be trained on many
posts in parallel by using rful computers and GPUs. Therefore, these algorithms are suitable
for such tasks... Choosing the right algorithm depends on the data type and problem. Matching
algorithms to data structures is key for effective modeling.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u4-4.2$pause_text$, 12, 4, $pause_text$Machine Learning, Data Visualization and Hypothesis Testing$pause_text$, $pause_text$4.2$pause_text$, $pause_text$Data Visualization and Data Storytelling$pause_text$, 37, $pause_text$106-109$pause_text$, $pause_text$4.2 Data Visualization

We are already familiar with the term data visualization in which we used programming
paradigms and Python programming language to visualize Tips dataset. Data visualization is the
graphical representation of information and data. By using visual elements like charts, graphs,
and maps, data visualization tools provide an accessible way to see and understand trends,
outliers, and patterns in data. Additionally, it provides an excellent way for employees or
business owners to present data to non-technical audiences without confusion.

There are many tools that can help us turn data into pictures and charts, making it easier to
understand. For example, SQL is a language that helps us get data from databases. Python has
libraries like Matplotlib and Seaborn that create charts and rat f jisa spéciat tool that's great
at creating statistical graphics and visualizations? \{\ \

Using these tools, we can create charts and graphs that ice us catia and trends in the data.

Different tools are better s ited | for different tasks and skill levels. The right tool can help us
present our findings inva cle ‘and effective way. Some tools even let us interact with the data,
making it more fun-to explore. Choosing the right tool depends on what we want to do with the
data. Good visualization tools help us tell a story with the data, making it easier for others to

understand,

KPls i Tables Bar charts Line charts Donut charts

4.2.1 Data visualization by using Python
The following code can be used to learn how python libraries can be used to visualize data:

ee © a

nce wes eta BS ee

4
3 ee Gn ees CG GND GD te tne
.0 1 pede AD) Aine nt give it a short name ‘np’ :

l#\We 'vsenumpy to create and manage arrays (tables of numbers) :
iP) eet pumpy a3 np
> # Isport the 'pyplot' part cf matplotlib and give it a short name ‘pit’
# We use ‘pyplot’ to make graphs like scatter plots and lines
{x} {eport satplotlib.pyplot as plt
ee # Inport the LinearRegression class from sklearn’s linear_model sodule
a We use it to create a machine learning model that can draw a straight line through points
o from sklearn.linear_model import Linearfegression
# Step 1: Prepare the data (study hours and marks)
x = np.array([(1}, (2). [3]. [4]. (8])) # Input: hours studied
y = np.array((10, 20, 38, 40, 5@)) # Output: marks obtained
# Step 2: Create and train the Linear Regression model
model = LinearRegression()
model. Fit(X, y)
# Step 3: Predict the marks based on stuly hears - 5
y_pred = model .predict(X) ma \
# Step 4; Plot the) Actuet eine’ and the prediction line
pit.scatter(X, y, si # Plot real data points in blue
plt.plot(x, # Plot the prediction line in red
ney title(s Clears vs Marks’) # Title of the graph
\ptt.xhabel( "Hours Studied’) # X-axis label
o 4 ‘plt.ylabel( ‘Marks Obtained’) # Y-axis label
plt.show() # Show the final graph

After executing the Python code by using google colab, the following will be the output:
, [op S Ouvastatiniprs oO
© Fle Edi View inert funiine Took Help

Q commends + Code + Tent
4: hep re iat t atecaaa dil ~e" = eee + ~ - ~ -
7

pit. sheet) + @ thew the flaal graph
8 = Study Hours vs Marks
oe)
#)
a
o

A PO CN PE 6S EE Pe os a LS SS PH Se FMT FS LS PS CG AT A PS SE SD

4.2.2 Data Storytelling

Data storytelling uses vistials\to.ce communicate insights from data. It combines charts, graphs, and
narratives to explain findings. Agood data story engages the audience and makes data relatable.

It helps in making data-driven decisions by highlighting key points. Clear storytelling simplifies

complex data for better understanding. It shows the impact of the data on real-world issues. -
Effective data stories make the information memorable and actionable. They provide context

and meaning to raw data. Data storytelling bridges the gap between data and decision-making. It ¢
turns data into a compelling narrative.

Data Storytelling Example/Case Study

Context: A school wants to improve student attendance.
Data:

> Average attendance rate: 85%

> Highest attendance rate: 9th grade (90%)

> Lowest attendance rate: 12th grade (78%)

5> Average absences per students 6 days VV

Story: A\R\KARA)
Meet Jameel, a rathgrade Jeakeat v ik represents our school’s attendance challenge. Jameel
misses an average of 5 days of school, which puts him at risk of falling behind. But our 9th-grade
students are showing us that it is possible to do better, with an impressive 90% attendance rate.

What if we could identify the factors driving their success and apply them to our 12th-grade
students?

By doing so, we could help Jameel and his fellows to stay on track and do better. Let's work
together to make attendance a priority and support our students’ success!

Key elements:

1, Relatable character (Jameel)

2. Contextual data (attendance rates, absences)

3. Insight (9th-grade success)

4. Call to action (apply insights to 12th-grade students) a

This simple story uses data to paint a picture; evoke, empathy, ‘and inspire action. It's a basic
example, but it illustrates how data storyeeliiria can make ‘complex information more engaging
and memorable,

4.2.3 Formulating HESS ad Data Evaluation

Formulating questions guides data exploration and analysis. Identify relevant data sets to answer
these questions, Evaluate how well the data addresses the questions posed. It compares new data

| with previous findings to see if they align or not. The questions are used to focus on specific data
insights and trends. They are refined after evaluation to ensure the data quality: The good quality

En

le a ee ee ee eee eet

7 Se) Oe we Bee re = —- es ow rer ise QeN Gees oe eee

of questions ensures accurate results, PYAANIGOR Seton fo ‘formulation drives meaningful analysis.
Good questions lead, \be ter | data-insights. Data evaluation helps in understanding and
interpreti ng findings. \ le ean better understand by the following example that how to formulate a
question and evaluate data:

Topic: Analyzing the Impact of School Breakfast Programs on Student Attendance

Formulating Questions:

1. Does participating in a school breakfast program improve student attendance?

2. Which grade levels benefit most from breakfast programs in terms of attendance? ~

3. Do students from low-income families show greater improvement in attendance compared to
their peers?

Identifying Relevant Data Sets:

1, Student attendance records

2. Breakfast program participation data

3. Demographic data (grade level, fay eee 1
etc.) \

Evaluating Data Quality>
1. Check for rinissing orlinconsistent dts

2. Ensure attendance records are accurate and up-
to-date.

3. Verify breakfast program participation data matches student records

This example demonstrates how
formulating questions guides data
exploration and analysis, leading to
meaningful insights and informed
decision-making.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u4-4.2.4$pause_text$, 12, 4, $pause_text$Machine Learning, Data Visualization and Hypothesis Testing$pause_text$, $pause_text$4.2.4$pause_text$, $pause_text$Descriptive Statistics$pause_text$, 38, $pause_text$109-110$pause_text$, $pause_text$4.2.4 Descriptive Statistics
Techniques

Ther are some descriptive statistical
techniques to summarize and| ~ (
describe data. The basic techniques) 7q\\

include Mean, Median- ‘and Mode}
Mean is the average value of the’ ‘data
set. Median fs the middle value when
data is ordered. Mode is the most
frequent value in the data. Range
shows the difference between the
highest and lowest values. Standard

—__$_ {in a

. a ee ee cn A NN I NR NI ret RMN ue) em HRD em cD SD AD GR RG ue

Deviation measures how spread out the values are. Variance is the average of squared differences
from the mean. Percentiles indicate values below, which a\certain percentage of data falls.
Histograms display the frequency distribution.of data: These techniques help in understanding
and summarizing data effectively. These statistical techniques are frequently used to get true
insight and make informedidecisions in the Machine Learning Model.$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u4-4.3$pause_text$, 12, 4, $pause_text$Machine Learning, Data Visualization and Hypothesis Testing$pause_text$, $pause_text$4.3$pause_text$, $pause_text$Hypothesis Formulation and Hypothesis Testing$pause_text$, 39, $pause_text$110-114$pause_text$, $pause_text$4.3 Hypothesis Formulation and Hypothesis Testing

Hypothesis formulation is the process of making an educated guess or assumption about a
relationship between variables based on existing data or prior knowledge. This assumption, or
hypothesis, is a starting point for investigating how certain factors might influence an outcome. It
provides a framework for testing and
discovering whether these relationships Hypothesis Formulation
exist in the data or not.

For example, we formulate a hypothesis:
“Increased study hours lead to better exam
scores for students.” This hypothesis
proposes a cause-and-effect relationship
between study hours (independent
variable) and exam scores_(dependent
variable). A cause-and-effect relationship is
the connection, between two events or
factors, where one event (the cause)
directly influences or leads to another event
(the effect).

Once a hypothesis is formulated, hypothesis
testing is the statistical process of
determining whether the data supports or “
refutes the hypothesis. It is acritical tool used to validate assumptions, model performance, and
patterns in data, There are two key hypotheses in hypothesis testing, Null Hypdthesis and
Alternate Hypothesis.

In hypothesis testing, statistical tools like p-values and significance tests are used to determine
whether to accept or reject the null hypothesis. It allows us to validate whether a, certain is
statistically significant or merely due to chance. Ni fo.)

4.3.1 Nulland Alternative Hypotheses )

Null Hypothesis (Ho): This states that there is no effect or relationship between the variables. It
assumes any observed differences are due to random chance.

Alternative Hypothesis (H:): This suggests there is a significant effect or relationship between
variables. °
The Null Hypothesis assumes no effect or relationship exists. The Alternative Hypothesis suggests

3 = ae a, te Bled) bos i, srew tebe aes oh P .
1 ee a ee es re re re cee er cr es ee ee

Hypothesis Testing

=f fs

na

an effect or relationship is present.
Testing aims to confirm or’ ‘reject | the null
hypothesis. The null  hypathesis is the
default assumption that needs to be
challenged. The alternative hypothesis is
what researchers want to prove. Results |
help in deciding which hypothesis is
supported. Both hypotheses guide the
research and testing process. Clear
definitions of these hypotheses are
essential for accurate testing. They
provide a framework for analyzing data and drawing conclusions. Effective hypothesis testing
relies on understanding both types. The following example helps to understand the concept
easily:

Example: "Does drinking coffee improve cognitive function in students?”

Null Hypothesis (Ho): Drinking coffee has no effect on. supe in students. (Assumes
any observed differences are due to random chance. »\\

Alternative Hypothesis (Hs): Drinking coffee tengroves cognitive function in students. (Suggests a

significant effect or relationship exists. )

Testing: SAINI collect data on students’ cognitive function with and without coffee

consumption.

Results: if the data shows a significant improvement in cognitive function with coffee
consumption, the null hypothesis is rejected, and the alternative hypothesis is supported,

Conclusion: Drinking coffee has a positive effect on cognitive function in students.
4.3.2 P-values

P-values measure how likely results are due to chance. Alow
P-value means strong evidence against the null hypothesis. A P-Val ue
high P-value suggests weak evidence and possibly random
results. Understanding P-values helps in interpreting test
results. It ensures that conclusions are based on reliable
evidence. Fore example if we flip a coin ten times and we get |
7 time heads and 3 times tale. We might ‘Consider that coin is |
not fair, or it just happened) by chance.

We can take another example to. find’ the effectiveness of a 4

new fertilizer\/ We Want to see if it helps plants grow taller. ae
We divide the plants into two groups: one group gets the new LUA
fertilizer, and the other doesn't. After a month, we measured

the height of the plants and found that the fertilized plants grew taller than the others. Now the
question arises , “Did the fertilizer really make a difference, or did the plants grow taller just by

Probability of oliservation

chance?’ The P-value helps answer this. it arr you ‘the, chance that the re in plant height
happened randomly, without the fertilizer ‘having any effect.

if the P-value is small (uke. 2), itmeans it's very unlikely the taller growth happened by chance.

This suggests that the fertilizer probably did help the plants grow taller. If the P-value is large

(like 0.5), it means there's a good chance the difference in height was just random, and the

fertilizer might not have had any real effect: In simple terms, the P-value helps us decide whether

the fertilizer really worked or if the result happened by luck. There are certain formulas or tests 4
used to calculate P-values, which are beyond the scope of this grade yet.

4.3.3 Significance Testing

It is a statistical method used to
determine if a result is due to chance or it
is statistically significant. Statistically
significant means it is likely due to some
real effect or factor. Significance testing
helps determine if results are meaningful.
It compares the test statistics with critical},
value. Setting a significant level helps to) —<<$$—

decide the threshold for importance, ~~~ tit eee taarenca
Significance testing helpsin (making data- oT
driven decisions,' itis crucial for validating

research findings. For example, if we
formulate aresearch question “ Can exercising for six weeks help lower blood pressure?” The null

hypothesis is “Exercise doesn't affect blood pressure” while the alternative hypothesis will be
“Exercise lowers blood pressure”. For statistical experimentation we collect data from the

people who exercised for six weeks and had a reduction in blood pressure of 8mmHg. The
significant test will be to check if this result is real or just a coincidence. By applying statistical

formula, the P-Value will be calculated which indicates that there is only 0.5% chance of getting

this result by chance. So, we conclude that since P-Value is very small, that is 0.005 we reject the

null hypothesis and accept the alternate hypothesis. It means that exercising for six weeks likely ,
lowers blood pressure.

4.3.4 Hypothesis Testing
Hypothesis testing evaluates assumptions using statistical methods. The Test Statistic measures
how much data deviates from the null hypothesis, Hypothesis testing involves certain statistical
procedures and terms, The tetms, ‘willbe, explained with the help of subsequent example.

Confidence Interval shows the range’ where the true value likely falls. Type | Error occurs when a
true null hypothesis is incorrectly rejected. Type II Error happens when a false null hypothesis is
not rejected. Power measures the ability to detect an effect if one exists. Significance Level is the
threshold for determining if results are significant. Sample Size affects the reliability of test
results. Understanding these concepts helps in accurate hypothesis testing. They guide in

ee) ee ———
a SS i a a i

Significance

level (a

14 CGN FP SY RR 6 PRY Fa] Fh UH FP GG

drawing valid conclusions fron ata Now. we will, chan each term briefly with the help of a

simple example: j NPR eh
Question: ndesaliiking coffee improve productivity?

Null Hypothesis (Ho): Coffee has no effect on productivity.
Alternative Hypothesis (H1): Coffee improves productivity.

5 Test Statistic: Measure productivity in a sample of people who drink coffee and those who don't.
Calculate the test statistic (e.g., t-

statistic) to see how much the data
deviates from Ho.

Confidence Interval: Calculate a
95% confidence interval for the
average productivity increase with
coffee consumption. If the interval
is (5, 15), we're 95% confident the
true productivity increase falls
between 5 and 15. ; \ \
Type | Error: Rejecting Hohe tts] \\
actually true (i,¢,5) coffee has-no

effect). This Gccurs when we
conclude coffee improves productivity when it doesn't.

Type ll Error: Failing to reject Ho whenit's actually false (i.e., coffee does improve productivity).
This occurs when we conclude coffee has no effect when it actually does.

Power: The ability to detect a real productivity increase if coffee actually improves it. A larger
sample size increases power.

Significance Level: Set a = 0.05 as the threshold for determining if results are significant. If p-
value <0.05, we reject Ho.

SO ao

pee @ Pt

Sample Size: A larger sample size (e.g., 1000 people) provides more reliable results than a
smaller sample size (e.g., 10 people).

By understanding these concepts, we can accurately test nypoinere and craw. valid conclusions
from data:

> Hypothesis testing evaluates assumptions using: statistical methods.
> Test statistic measures deviation from Ho\ \\ -

> Confidence interval estimates true-vatues.

> Type I/I Errors occur from incorrect assumptions.

> Power detects real effects.

> Significance level sets thresholds.

> Sample size impacts reliability,

OEE

&
tad et a. ) ce ‘as ts eth a od atl eR ws ER
cd a em (cet RE AD (RR NS SRE ed — 7 PR MUD eof BES ot dE eR AD
These concepts help us make informed décisions based on data ee

4.3.5 Steps of Simple Hypothesis Testing

Simple hypothesis testing involves a certain sequence of steps. We can list them as follows:
> We start by formulating null and alternative hypotheses.

> Collect data and perform the analysis.

> Calculate the test statistic from the data.

> Compare the test statistic with the critical value to draw conclusions.

> Determine the P-value to assess significance.

> Decide whether to reject or not reject the null hypothesis.

> Use the results to make data-driven decisions.

> Interpret the findings in the context of the research question.

> Report the results clearly with appropriate visuals.

Therefore, hypothesis testing helps in understanding | basic war tarolfonere$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$),
($pause_text$g12-u4-4.3.6$pause_text$, 12, 4, $pause_text$Machine Learning, Data Visualization and Hypothesis Testing$pause_text$, $pause_text$4.3.6$pause_text$, $pause_text$Creating Dashboards with Python$pause_text$, 40, $pause_text$114-118$pause_text$, $pause_text$4.3.6 Creating Dashboards with Python) |

Adashboard is a visual tool that helps: toy understand dis by displaying it in the form of charts,

graphs, tables e ‘n We: can create these dashboards by using Python programming language. In
Python Dash is'a framework developed by Plotly to create interactive dashboards, Dash allows us
to build dashboards by combining Python's powerful libraries Plotly for interactive charts and
Dash for building web layout. The following is a simple code to create a dashboard:

S Comments = + Coe + Tot

& r+) Iplp instell dash @ ptep 3; Import necessary Lidrertes
Ipip install pletly

8 fapert dash
from dash iaport dec,

“a faport plotly.express a6 px

i" laport pancas as pd
# Step 2: Create sample data (e.g., salen dete Geer sanths)
data = lie batatr

had may Semlye, “rereary’ smaren*, “April”, “ey"].

“eri (mm, 208, 208) Dee, pet
=] »

@ Step 3: Caste 4 simple Line plot with Pletly
fig = pu-Lae{data, x-'Month®, y="$ales", title-"Sales Over Tine")

© Step 4; Initialize te Oeeh app
app = tash.dash)

© Step 3: Cae tn tre tr th ars \\ \Wy\e
apo. layout « btel.Divch
trend. 0 *Shaple Seles, },\0 Tike ef (he Dasttoard
éce Graph) ).\ ¥
Lde"eales-grapn"
Figere-fig © Dlaplay the Line plot
)
»

8 Step &: ten the oop
oc if pane, oe seis”:
‘p9.run Gebuperan)

25S Ss Se ee ee — pweametie td el ——_—-— —

a0 GD +=
v3 4
——— SS ee 7 |
a
4
ai &
ia
Nf f
|
|
|
IAN
IN
.
‘

4 2 . ~ 2 . : 2 - ? 4
‘re GR ad NW = ded (J A et RB eg: ad RMD ed a A CR | a NR me RR
Glossary

» Machine learningmodels: ter roth data to make decisions.
» Rule based ‘algorithms: follow fixed instructions. They do not change ‘unless we
deliberately update them.

» Model building: is the process of creating a mathematical or computational model that
represents relationships between variables in data to make predictions or gain insights.

» Feature Engineering: Feature engineering is the process of selecting and transforming
the most relevant data features to improve a model's performance.

> Training Data: Training data is the main dataset used to teach a model to make
predictions or decisions.

> Test Data: Test data is a small portion of data that we decide to use for evaluation
purposes of our Machine Learning model.

> Test-Train Split: A test-train split divides data into oe rerth ie\ ro Yata (main
portion) and test data (smaller portion).

> Overfitting: It happens when a fiachine fanning ol lanes the training data too well,
including its noise and jrrelevant details. This makes the model perform very well on the
training dafal but poorly on new, unseen data because it's too specific to the training set.

> Underfitting: It occurs when a model is too simple and fails to capture the underlying
patterns in the data. As a result, it performs poorly both on the training data and on new
data, as it hasn't learned enough from the available information.

%> Model Assessment: A Model assessment evaluates a model's performance using
parameters like accuracy, precision, and recall.

» Accuracy: This is the percentage of total predictions that are correct. It tells how often
the model is right overall.

>, Precision: This measures how many of the predictions the model made for a certain class
(e.g., “positive” cases) are actually correct. It's about the quality of the positive

predictions.
Recall: This tells how well the model identifies all the ectuct positive dases a the data. It
shows the model's ability to find all the relevant instances, ;

» Structured data: is organized in tables with rows and oheaia:
> Unstructured datar ineludes| text, images, and more.
> Supervised learning :uses labeled data to train models.
> Unsupervised learning: finds patterns in unlabeled data.
> Regression algor:.nms: predict continuous values like prices.

iin © os
Fl

EEE

yt 7 7

Se St ln a ED = a a ld i i a

> Classification algorithms: sort data into categories. Clustering algorithms group similar
data points together, \Blens

> Neural networks! are used for complex patterns and large data.

> Predictive outcomes: forecast future events based on existing data patterns.

> Causality: shows cause-and-effect relationships

> Model interpretation helps us understand how a model makes decisions. It explains why
the model gives certain predictions.

> In healthcare: it predicts disease outbreaks and helps diagnose conditions.
> In finance: it detects fraudulent transactions to protect accounts.

> Retailers use it to personalize shopping experiences for customers. Transportation
companies optimize delivery routes tosave time.

> In agriculture, it monitors crop health for better yields.

> Education systems tailor learning materials to individual needs. ay Vins show how
machine learning can solve practical problems. _ VIP\ AC

> Entertainment: platforms recommerid movies ot orgs ead 0 on user preferences. They
highlight the impact and benefits of applying’ machine learning.

> Data storytelling: Uses Visuals to ‘communicate insights from data. It combines charts,

graphs), and) harthtives to explain findings.

> Reading and critiquing data stories helps improve understanding. To get a clear
understanding of the data story look for clarity and accuracy in published visuals.

> Clarity of Purpose: Agood data story should have a clear goal or message. The first step is
to understand the objective.

> Data Accuracy and Source Credibility: The accuracy of the data is fundamental. The
sources of the data used in the story should be accurate and credible.

> Relevance: Relevance means that the data and narrative should be directly connected to
the main topic or issue being discussed.

> Insight: refers to the deeper understanding that the data story provides beyond just
presenting facts. A good data story should reveal patterns, trends, or conclusions that
help the audience learn something new or make better decisions.

> Persuasion: Persuasion is about how well the data story, influences or convinces the
audience to take an action or considera particular point of view

> Formulating questions; guides data exploration and analysis. Identify relevant data sets
to answer these q stions. ‘Evaluate how well the data addresses the questions posed.

> Descetpene statistical techniques: include Mean, Median and Mode. Mean is the

——

. USS eds
average value of the data set. Median is the middle value Whee data is ordered. Mode is
the most frequent value inthe'data,\ |

> Hypothesis formulation isthe process of Livasaiig an educated guess or assumption about '
arelationship! between variables based on existing data or prior knowledge.

> Null Hypothesis (Ho): This states that there is no effect or relationship between the e
variables. It assumes any observed differences are due to random chance.

> Alternative Hypothesis (H1): This suggests there is a significant effect or relationship
between variables.

> P-values measure how likely results are due to chance. A low P-value means strong
evidence against the null hypothesis. A high P-value suggests weak evidence and possibly

random results.

> Significance Testing: is a statistical method used to determine if aresult is due to chance
or it is statistically significant. Statistically significant means it is likely due to some real
effect or factor. ;

> Hypothesis testing: evaluates assumptions using statistical methods. The Test Statistic
measures how much data deviates from the nut tipathesis\ Hypothesis testing involves
certain statistical Procedene and. terms: WY

> Visuals: help in presenta the, results of hypothesis testing. We can use graphs and charts
to show data distribution 6. These visuals can illustrate the test statistics and P-values.

a sO Ce Yt BN RED$pause_text$, $pause_text$National Book Foundation, Computer Science Grade 11 and Grade 12 textbooks, Python chapters (OCR text)$pause_text$)
ON CONFLICT (id) DO UPDATE SET
  grade = EXCLUDED.grade, unit = EXCLUDED.unit, unit_title = EXCLUDED.unit_title,
  section_number = EXCLUDED.section_number, title = EXCLUDED.title, sort_order = EXCLUDED.sort_order,
  pdf_pages = EXCLUDED.pdf_pages, content = EXCLUDED.content, source = EXCLUDED.source,
  updated_at = now();

COMMIT;

SELECT grade, unit, count(*) AS sections FROM public.curriculum_sections GROUP BY grade, unit ORDER BY grade, unit;
