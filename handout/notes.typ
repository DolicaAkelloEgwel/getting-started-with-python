#import "@preview/codly:2.0.0" as codly
#import "@preview/codly-languages:0.1.8": codly-languages

#show raw.where(block: true): it => if it.lang == "plain" { it } else if it.lang == "python" { codly.new(it, alias: "🐍Python") }
#show: codly.lang-set_(languages: codly-languages)
#show: codly.theme("thesis", accent: rgb("8250df"))
#show: codly.set_(number-enabled: false)

#set page(paper: "a4")
#set text(font: "Noto Sans")
#set text(size: 10pt)


#set align(center)
= Getting Started with Python

#set align(left)
#columns(2, gutter: 8pt)[
== Calculator

Python can be used as a calculator.

```python
print(2 + 2)
print(4 - 2)
print(4 * 2)
print(1 / 2)
```
Output:
```plain
4
2
8
0.5
```

== Comments

Our computer doesn't pay attention to the *comments* in our code. They are a useful way of adding reminders about what a bit of code is for -- this can be for another coder or for your future self.

```python
# This is a comment
1 + 1 # This is also a comment
# This is another comment
```
Output:
```plain
2
```

== Variables

Variables are like labelled boxes that store information. They are useful when we have data that we know we would like to use more than once in our code.

```python
year = 1984
print("London College of Communication was founded in", year)
```
Output:
```plain
London College of Communication was founded in 1984
```

== Strings

Strings hold text information. They must be surrounded by quotation marks.

```python
college = "London College of Communication"
print(college)
```
Output:
```plain
London College of Communication
```

== Naming Variables

There are rules about how variables can be named:

== Reassignment

== Lists

If variables are labelled boxes, then lists are like warehouses. They let you store many boxes all under one roof, with one single name for the whole collection.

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

Python uses *zero-based* indexing meaning that the first item in our list has an index of 0, the second item in our list has an index of 1, and so-on. This is a bit like the floors in a building. You go up one flight of stairs in order to get to the first floor.

```python
print(floors[1])
```
Output:
```plain
1st Floor
```

== For Loops

For loops make it easier to repeat an action with every item in a list.

```python
floors = ["Ground Floor", "1st Floor", "2nd Floor", "3rd Floor"]
for floor in my_list:
    print(floor)
```
Output:
```plain
Ground Floor
1st Floor
2nd Floor
3rd Floor
```

== Indentation

== Comprehensions and "Pythonic" Code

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

== Libraries



== Functions

== Errors

== Learn More

]