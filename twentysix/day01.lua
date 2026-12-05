local ntab = {}
for line in io.lines("inputs/input01") do
    if ntab[line] == nil then
        ntab[line] = 1
    else
        ntab[line] = ntab[line] + 1
    end
end

local ntab_array = {}
for k, v in pairs(ntab) do
    ntab_array[#ntab_array + 1] = {key = k, value = v}
end

table.sort(ntab_array, function(a, b) return a.value > b.value end)

local answer = ntab_array[1].key * ntab_array[2].key * ntab_array[3].key

print(answer)

answer = ntab_array[#ntab_array].key * ntab_array[#ntab_array-1].key * ntab_array[#ntab_array-2].key

print(answer)
