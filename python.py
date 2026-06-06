# import ctypes

# lib = ctypes.CDLL("./pasm")

# # function: int add_numbers(int, int)
# lib.add_numbers.argtypes = (ctypes.c_long, ctypes.c_long)
# lib.add_numbers.restype = ctypes.c_long

# result = lib.add_numbers(10, 20)

# print("Result from assembly:", result)

import socket

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect(("127.0.0.1", 9999))
data, addr = client.accept()
msg = "hello hacker!"
datas = data.recv(msg.encode())
print(data.decode())
client.send(b'hello hacker!')
client.close()

