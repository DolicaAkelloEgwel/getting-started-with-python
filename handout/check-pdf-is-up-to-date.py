import os
import time

path = os.path.dirname(os.path.abspath(__file__))

typst_mod_time = os.path.getmtime(os.path.join(path, "notes.typ"))
pdf_mod_time = os.path.getmtime(os.path.join(path, "notes.pdf"))

if time.ctime(typst_mod_time) > time.ctime(pdf_mod_time):
    exit(1)

exit(0)
