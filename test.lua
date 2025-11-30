local  a  
function  test  (a, b ) 
	if a > b then 
		return  a 
	else 
		return b 
	end

end


-- Install LuaSocket: luarocks install luasocket

local socket = require("socket")

local host = "example.com"
local port = 80

local client = socket.tcp()
client:connect(host, port)

local request = "GET / HTTP/1.1\r\nHost: example.com\r\n\r\n"
client:send(request)

local response = client:receive("*a") -- Receive all available data
print(response)

client:close()




