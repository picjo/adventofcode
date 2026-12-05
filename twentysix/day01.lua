local counts = {}
for line in io.lines("inputs/input01") do
    local n = tonumber(line)
    if n then
        counts[n] = (counts[n] or 0) + 1
    end
end

local sorted = {}
for i, v in pairs(counts) do
    sorted[#sorted + 1] = {id = i, count = v}
end

table.sort(sorted, function(a, b) return a.count > b.count end)

assert(#sorted >= 3)

local answer = sorted[1].id * sorted[2].id * sorted[3].id
print(answer)

answer = sorted[#sorted].id * sorted[#sorted-1].id * sorted[#sorted-2].id
print(answer)
