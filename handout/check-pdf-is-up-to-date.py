import os
import time

typst_mod_time = os.path.getmtime("./handout/notes.typ")
pdf_mod_time = os.path.getmtime("./handout/notes.pdf")

if time.ctime(typst_mod_time) > time.ctime(pdf_mod_time):
    sys.exit(1)

sys.exit(0)
