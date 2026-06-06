from val import *

val_splitted = value_challenge.split()
max = 0
f = open("2025/Day1/Part1/val_bin.mem", "w")
for i, val in enumerate(val_splitted[:]):
    if val[0] == 'R':
        f.write("1")
    else:
        f.write("0")
    f.write(str(hex(int(val[1:]))[2:]).rjust(3, "0"))
    f.write("\n")
    if(int(val[1:]) > max):
        max = int(val[1:])
f.write("FFFF\n")
print(i)
print(max)
f.close()