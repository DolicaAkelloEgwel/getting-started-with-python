#import "@preview/codly:2.0.0" as codly
#import "@preview/codly-languages:0.1.8": codly-languages
#import "@preview/tiaoma:0.4.0"

#show raw.where(block: true): it => if it.lang == "plain" { it } else if it.lang == "python" { codly.new(it, alias: "🐍py") }
#show: codly.lang-set_(languages: codly-languages)
#show: codly.theme("thesis", accent: rgb("8250df"))
#show: codly.set_(number-enabled: false)

#show raw: set text(font: "Maple Mono NF")

#set page(paper: "a4")
#set text(font: "Helsinki")
// #set text(font: "Tahoma")
#set text(size: 11pt)

#let example(code, output) = box(
  inset: 0pt,
  stroke: 1pt + black,
  radius: 5pt,
  [
    #pad(
      left: 2pt,
      right: 2pt,
      top: 2pt,
      bottom: -11pt)[
        #code
      ]
    #line(length: 100%)
    #pad(
      left: 4pt,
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


#set align(center)
= 🐍 Getting Started with Python 🐍
== RECAP

#set align(left)
#columns(2, gutter: 8pt)[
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
  [
```plain
4
2
8
0.5
```
  ]
)

== Comments ✍️

Our computer doesn't pay attention to the *comments* in our code. They are a useful way of adding reminders about what a bit of code is for -- this can be for another coder or for your future self.

#example(
```python
    # This is a comment
    1 + 1 # This is also a comment
    # This is another comment
    ```
,
  [
  ```plain
  2
  ```
  ]
)


Output:


== Variables 📦

Variables are like labelled boxes that store information. They are useful when we have data that we know we would like to use more than once in our code.

```python
year = 1984
print("London College of Communication was founded in", year)
```
Output:
```plain
London College of Communication was founded in 1984
```

When we create a new box, attach a label to it, and store some information inside, we call this *variable assignment*.

== Strings 🧵

Strings hold text information. They must be surrounded by quotation marks so that Python knows where the string begins and where it ends.

```python
college = "London College of Communication"
print(college)
```
Output:
```plain
London College of Communication
```

== Naming Variables 🏷️

There are rules about how variables can be named:

== Reassignment ♻️

You are also allowed to take an existing box and swap the information inside it with something else. This is known as *variable reassignment*.

```python
my_var = "hello"
print(my_var)
my_var = "goodbye"
print(my_var)
```
Output:
```plain
hello
goodbye
```

== Lists 🗃️

If variables are labelled boxes, then lists are like warehouses. They let you store many boxes under one roof and refer to the entire collection using a single name.

```python
floors = ["Ground Floor", "1st Floor", "2nd Floor", "3rd Floor"]
print(floors)
```
Output:
```plain
['Ground Floor', '1st Floor', '2nd Floor', '3rd Floor']
```

We *index* a list when we wish to access a particular item from it.

```python
print(floors[0])
```
Output:
```plain
Ground Floor
```

Python uses *zero-based* indexing meaning that the first item in our list has an index of 0, the second item in our list has an index of 1, and so-on. This is a bit like the floors in a building. You go up one flight of stairs in order to get to the _first_ floor.

```python
print(floors[1])
```
Output:
```plain
1st Floor
```

== For Loops 🔁

For-loops make it easy to repeat an action for every item in a list. You can think of them as walking through a warehouse and checking each box one at a time.

```python
floors = ["Ground Floor", "1st Floor", "2nd Floor", "3rd Floor"]
for floor in floors:
    print(floor)
```
Output:
```plain
Ground Floor
1st Floor
2nd Floor
3rd Floor
```

== Indentation ➡️

Python uses **indentation** to show which code is inside a loop and which code is outside it. This is equivalent to the curly braces (`{}`) used in p5.js and Arduino. 

```python
for i in range(3):
    print("This is in the loop.")
print("This is not in the loop.")
```
Output:
```plain
This is in the loop.
This is in the loop.
This is in the loop.
This is not in the loop.
```

== Comprehensions and "Pythonic" Code 🪄

Comprehensions allow us to create a list and place items in that list all in one go. Using them is seen as the more Pythonic way to code.

With a comprehension:
```python
my_list = [i for i in range(5)]
print(my_list)
```
Output:
```plain
[0, 1, 2, 3, 4]
```

Without a comprehension:
```python
my_list = []
for i in range(5):
    my_list.append(i)
print(my_list)
```
Output:
```plain
[0, 1, 2, 3, 4]
```

== Libraries 📚







== Functions 👨‍🍳

== Going Further 🌟

#tiaoma.qrcode(
  "https://dolicaakelloegwel.github.io/",
  fill: cmyk(0%, 0%, 0%, 100%),
  width: 3cm,
)

]