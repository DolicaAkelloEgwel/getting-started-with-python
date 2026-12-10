#import "@preview/codly:2.0.0" as codly
#import "@preview/codly-languages:0.1.8": codly-languages
#import "@preview/tiaoma:0.4.0"

#show raw.where(block: true): it => if it.lang == "plain" { it } else if it.lang == "python" { codly.new(it, alias: "🐍py") }
#show: codly.lang-set_(languages: codly-languages)
#show: codly.theme("thesis", accent: rgb("8250df"))
#show: codly.set_(number-enabled: false)

#set page(
  margin: 0.8cm,
)

#show raw: set text(font: "Maple Mono NF", size: 8.5pt)

#set page(paper: "a4")
#set text(font: "Archivo")
#set text(size: 10pt)

#let qr-code-size = 1.5cm

#let example(code, output) = box(
  inset: 0pt,
  stroke: 1pt + black,
  radius: 5pt,
  [
    #pad(
      left: 2pt,
      right: 2pt,
      top: 2pt,
      bottom: -10pt)[
        #code
      ]
    #line(length: 100%)
    #pad(
      left: 6pt,
      right: 4pt,
      top: -11pt,
      bottom: 6pt)[
      #v(5pt)
      #grid(
        columns: (1fr, auto),
          align(top)[#output],
          [
          #text(gray)[`Output`]
          ]
      )
    ]
  ]
)

#let qr-with-desc(title, url, desc) = [
    #set align(center)
    === #title
        #tiaoma.qrcode(
            url,
            fill: cmyk(0%, 0%, 0%, 100%),
            width: qr-code-size,
        ) \
    #set align(left)
    #desc
]


#set align(center)
= 🐍 Getting Started with Python 🐍
#v(-6pt)
== RECAP

#v(10pt)

#set align(left)
#columns(2, gutter: 12pt)[
== Calculator 🧮

Python can be used as a calculator.

#example(
```python
print(2 + 2)
print(4 - 2)
print(4 * 2)
print(1 / 2)
```
,
```plain
4
2
8
0.5
```
)

== Comments ✍️

Our computer doesn't pay attention to the *comments* in our code. They are a useful way of adding reminders about what a bit of code is for -- this can be for another coder or for your future self.

#example(
```python
# This is a comment
print(1 + 1) # This is also a comment
# This is another comment
```
,
```plain
2
```
)

== Variables 📦

Variables are like labelled boxes that store information. They are useful when we have data that we know we would like to use more than once in our code.

#example(
```python
year = 1984
print("London College of Communication was founded in", year)
```
,
```plain
London College of Communication was founded in 1984
```
)

When we create a new box, place a fresh label on it, and store some information inside, we call this *variable assignment*.

== Strings 🧵

Strings hold text information. They must be surrounded by quotation marks so that Python knows where the string begins and where it ends.

#example(
```python
college = "London College of Communication"
print(college)
```
,
```plain
London College of Communication
```
)

== Naming Variables 🏷️

There are rules about how variables can be named in Python:

Variable names can only contain letters (a-z, A-Z), numbers (0-9), and underscores (\_). However, they cannot begin with a number.

Variable names are *case-sensitive*, which means `name`, `Name`, and `NAME` are treated as three different variables.

Some words have already been *reserved* by Python for managing particular tasks, and therefore cannot be used as variable names. These include `for`, `import`, and `def`.

== Reassignment ♻️

You are also allowed to take an existing box and swap the information inside it with something else. This is known as *variable reassignment*.

#example(
```python
my_var = "hello"
print(my_var)
my_var = "goodbye"
print(my_var)
```
,
```plain
hello
goodbye
```
)

== Lists 🗃️

If variables are labelled boxes, then lists are like warehouses. They let you store many boxes under one roof and refer to the entire collection using a single name. Just as quotation marks tell Python where a string begins and ends, square brackets (`[]`) tell Python where a list begins and ends. If you've worked with p5.js, Unreal Engine, or Arduino before, you can think of a Python list as being similar to an array. Both are used to group multiple values into a single collection.

#example(
```python
floors = ["Ground Floor", "1st Floor", "2nd Floor", "3rd Floor"]
print(floors)
```
,
```plain
['Ground Floor', '1st Floor', '2nd Floor', '3rd Floor']
```
)

We *index* a list when we wish to access a particular item from it.

#example(
```python
print(floors[0])
```
,
```plain
Ground Floor
```
)

Python uses *zero-based* indexing meaning that the first item in our list has an index of 0, the second item in our list has an index of 1, and so-on. This is a bit like the floors in a building. You go up one flight of stairs in order to get to the _first_ floor.

#example(
```python
print(floors[1])
```
,
```plain
1st Floor
```
)

== For Loops 🔁

For-loops make it easy to repeat an action for every item in a list. You can think of them as walking through a warehouse and checking each box one at a time.

#example(
```python
floors = ["Ground Floor", "1st Floor", "2nd Floor", "3rd Floor"]
for floor in floors:
    print(floor)
```
,
```plain
Ground Floor
1st Floor
2nd Floor
3rd Floor
```
)

=== Indentation ➡️

When writing a loop, we usually want a particular section of our code to be repeated while other parts only need to be executed once. We use *indentation* to let Python know which parts of our code belong to a loop and which do not. Indentation performs the same function as the curly braces (`{}`) used in p5.js and Arduino.

#example(
```python
for i in range(3):
    print("This is in the loop.")
print("This is not in the loop.")
```
,
```plain
This is in the loop.
This is in the loop.
This is in the loop.
This is not in the loop.
```
)

== Comprehensions and "Pythonic" Code 🪄

Comprehensions allow us to create a list and place items in that list in a single line of code. Many Python programmers consider them to be a more Pythonic approach because they take advantage of a Python feature that was designed specifically for this task.

With a comprehension:

#example(
```python
my_list = [i for i in range(5)]
print(my_list)
```
,
```plain
[0, 1, 2, 3, 4]
```
)

Without a comprehension:

#example(
```python
my_list = []
for i in range(5):
    my_list.append(i)
print(my_list)
```
,
```plain
[0, 1, 2, 3, 4]
```
)

So what makes comprehensions helpful? If we go back to the warehouse metaphor, normally a warehouse would need to have been built before you can begin filling it with boxes. Comprehensions are like a magic spell that transforms an empty plot of land into a fully stocked warehouse, all in a single line of code.

== Libraries 📚

Libraries are collections of code written by other programmers that you can use in your own projects. Using libraries lets you solve problems in a shorter amount of time, because they save you from having to write everything from scratch.

#example(
```python
import emoji
emojified = emoji.emojize('Python is :thumbs_up:')
print(emojified)
```
,
```plain
Python is 👍
```
)

== Functions 🍛

Functions are like the programming equivalent of a recipe. They are useful when you have a particular set of commands that you know you will use more than once. Just as a recipe takes ingredients and turns them into a finished dish, a function can take input, perform a series of steps, and produce an output.

#example(
```python
def make_curry(servings, protein):
    print(servings, "serving(s) of", protein, "curry")

make_curry("two", "chicken")
make_curry("one", "tofu")
```
,
```plain
two serving(s) of chicken curry
one serving(s) of tofu curry
```
)

== Going Further 🌟

#qr-with-desc("Python Install Guide + Creative Python Resources", "https://dolicaakelloegwel.github.io",
"Python installation guidance as well as examples of Python code/tools that might be used in creative projects."
)
#qr-with-desc("Workshop: Python For Local AI","https://moodle.arts.ac.uk/mod/facetoface/view.php?id=1304927",
"A more advanced workshop covering the use of Python for image generation, text generation, speech processing, and computer vision. All tools explored are fully local and free-to-use."
)
#qr-with-desc("Workshop: Introduction to GitHub and Version Control","https://moodle.arts.ac.uk/mod/facetoface/view.php?id=1304928",
"Discover how GitHub and version control can help you keep track of your projects. Learn how to save versions of your work, track changes over time, and experiment with confidence without losing a version that already works."
)

#set align(left)
== Workshop Feedback Form 📝
Thanks for taking part. If you have a moment, please let me know what you thought of the workshop. ✌️
#set align(center)
#tiaoma.qrcode(
  "https://moodle.arts.ac.uk/mod/feedback/view.php?id=1365721",
  fill: cmyk(0%, 0%, 0%, 100%),
  width: qr-code-size,
) \
]