--[[
Copyright 2026 rock3tsprocket

Redistribution and use in source and binary forms, with or without modification,
are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this
list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice,
this list of conditions and the following disclaimer in the documentation
and/or other materials provided with the distribution.

3. Neither the name of the copyright holder nor the names of its contributors
may be used to endorse or promote products derived from this software without
specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR
ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
(INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON
ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
]]

if not arg[1] then
    io.stderr:write("Error: No input file specified\n")
    return 1
end

string.totable = function(str, delimiter)
    result = {}
    last_end = 1
    for i=1,#str do
        result[i] = str:sub(i, i)
    end
    return result
end

table.contains = function(tbl, value, start)
    start = start or 1
    for i=start,#tbl do
        if tbl[i] == value then
            return i
        end
    end
    return false
end

table.count = function(tbl, value, start)
    start = start or 1
    count = 0
    for i=start,#tbl do
        if tbl[i] == value then
            count = count + 1
        end
    end
    return count
end

input_file = assert(io.open(arg[1], "r"))
input = assert(input_file:read("a"))
input_file:close()
input_file = nil -- who's the garbage collector now?

distances = {
    r = {r=6, o=1, y=2, g=3, b=4, v=5},
    o = {r=5, o=6, y=1, g=2, b=3, v=4},
    y = {r=4, o=5, y=6, g=1, b=2, v=3},
    g = {r=3, o=4, y=5, g=6, b=1, v=2},
    b = {r=2, o=3, y=4, g=5, b=6, v=1},
    v = {r=1, o=2, y=3, g=4, b=5, v=6},
}

while input:sub(#input) == "\n" do
    input = input:sub(1, #input-1)
end

-- Part 1
total_distance = 0
current_location = input:sub(1, 1)

for i=1,#input do
    total_distance = total_distance + distances[current_location][input:sub(i, i)]
    current_location = input:sub(i, i)
end

print("Part 1:")
print("The robot travelled a total distance of "..total_distance)
print("")

-- Part 2
input = input:totable()
while input[#input] == "\n" do
    table.remove(input, #input)
end

r_count = -1
o_count = 0
y_count = 0
g_count = 0
b_count = 0
v_count = 0

for i=1,#input do
    if input[i] == "r" then
        r_count = r_count + 1
    elseif input[i] == "o" then
        o_count = o_count + 1
    elseif input[i] == "y" then
        y_count = y_count + 1
    elseif input[i] == "g" then
        g_count = g_count + 1
    elseif input[i] == "b" then
        b_count = b_count + 1
    elseif input[i] == "v" then
        v_count = v_count + 1
    end
end

input[1] = "r"
for i=1,#input do
    if input[i] == "r" then
        if r_count > 0 then
            input[i+1] = "r"
            r_count = r_count - 1
        elseif v_count > 0 then
            input[i+1] = "v"
            v_count = v_count - 1
        elseif b_count > 0 then
            input[i+1] = "b"
            b_count = b_count - 1
        elseif g_count > 0 then
            input[i+1] = "g"
            g_count = g_count - 1
        elseif y_count > 0 then
            input[i+1] = "y"
            y_count = y_count - 1
        elseif o_count > 0 then
            input[i+1] = "o"
            o_count = o_count - 1
        end
    elseif input[i] == "o" then
        if o_count > 0 then
            input[i+1] = "o"
            o_count = o_count - 1
        elseif r_count > 0 then
            input[i+1] = "r"
            r_count = r_count - 1
        elseif v_count > 0 then
            input[i+1] = "v"
            v_count = b_count - 1
        elseif b_count > 0 then
            input[i+1] = "b"
            b_count = b_count - 1
        elseif g_count > 0 then
            input[i+1] = "g"
            g_count = g_count - 1
        elseif y_count > 0 then
            input[i+1] = "y"
            y_count = y_count - 1
        end
    elseif input[i] == "y" then
        if y_count > 0 then
            input[i+1] = "y"
            y_count = y_count - 1
        elseif o_count > 0 then
            input[i+1] = "o"
            o_count = o_count - 1
        elseif r_count > 0 then
            input[i+1] = "r"
            r_count = r_count - 1
        elseif v_count > 0 then
            input[i+1] = "v"
            v_count = b_count - 1
        elseif b_count > 0 then
            input[i+1] = "b"
            b_count = b_count - 1
        elseif g_count > 0 then
            input[i+1] = "g"
            g_count = g_count - 1
        end
    elseif input[i] == "g" then
        if g_count > 0 then
            input[i+1] = "g"
            g_count = g_count - 1
        elseif y_count > 0 then
            input[i+1] = "y"
            y_count = y_count - 1
        elseif o_count > 0 then
            input[i+1] = "o"
            o_count = o_count - 1
        elseif r_count > 0 then
            input[i+1] = "r"
            r_count = r_count - 1
        elseif v_count > 0 then
            input[i+1] = "v"
            v_count = v_count - 1
        elseif b_count > 0 then
            input[i+1] = "b"
            b_count = b_count - 1
        end
    elseif input[i] == "b" then
        if b_count > 0 then
            input[i+1] = "b"
            b_count = b_count - 1
        elseif g_count > 0 then
            input[i+1] = "g"
            g_count = g_count - 1
        elseif y_count > 0 then
            input[i+1] = "y"
            y_count = y_count - 1
        elseif o_count > 0 then
            input[i+1] = "o"
            o_count = o_count - 1
        elseif r_count > 0 then
            input[i+1] = "r"
            r_count = r_count - 1
        elseif v_count > 0 then
            input[i+1] = "v"
            v_count = v_count - 1
        end
    elseif input[i] == "v" then
        if v_count > 0 then
            input[i+1] = "v"
            v_count = v_count - 1
        elseif b_count > 0 then
            input[i+1] = "b"
            b_count = b_count - 1
        elseif g_count > 0 then
            input[i+1] = "g"
            g_count = g_count - 1
        elseif y_count > 0 then
            input[i+1] = "y"
            y_count = y_count - 1
        elseif o_count > 0 then
            input[i+1] = "o"
            o_count = o_count - 1
        elseif r_count > 0 then
            input[i+1] = "r"
            r_count = r_count - 1
        end
    end
end

total_distance = 0
current_location = input[1]

for i=1,#input do
    total_distance = total_distance + distances[current_location][input[i]]
    current_location = input[i]
end

print("Part 2:")
print("The longest distance that could be traveled with the instructions is "..
       total_distance)
