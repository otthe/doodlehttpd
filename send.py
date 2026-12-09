# python3 -c '
# import socket, struct
# s = socket.create_connection(("127.0.0.1", 5678))
# msg = b"Hello!"
# s.sendall(struct.pack("!H", len(msg)) + msg)
# print(s.recv(1024))
# s.close()
# '

import socket, struct
s = socket.create_connection(("127.0.0.1", 5678))
msg = b"Hello!"
s.sendall(struct.pack("!H", len(msg)) + msg)
print(s.recv(1024))
s.close()