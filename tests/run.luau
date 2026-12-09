--!strict
-- 실행: lune run tests/run
local passed, failed = 0, 0
local function test(name: string, fn: () -> ())
	local ok, err = pcall(fn)
	if ok then
		passed += 1
	else
		failed += 1
		print("FAIL: " .. name .. " -> " .. tostring(err))
	end
end
local function eq(a: any, b: any)
	if a ~= b then
		error(("expected %s, got %s"):format(tostring(b), tostring(a)), 2)
	end
end

local NumberFormat = require("../src/NumberFormat")

test("commas", function()
	eq(NumberFormat.commas(0), "0")
	eq(NumberFormat.commas(999), "999")
	eq(NumberFormat.commas(1000), "1,000")
	eq(NumberFormat.commas(1234567), "1,234,567")
	eq(NumberFormat.commas(-1234567), "-1,234,567")
	eq(NumberFormat.commas(12.6), "13")
	eq(NumberFormat.commas(-0.2), "0")
	eq(NumberFormat.commas(math.huge), "inf")
end)

test("abbreviate", function()
	eq(NumberFormat.abbreviate(0), "0")
	eq(NumberFormat.abbreviate(999), "999")
	eq(NumberFormat.abbreviate(1000), "1K")
	eq(NumberFormat.abbreviate(1234), "1.2K")
	eq(NumberFormat.abbreviate(1500000), "1.5M")
	eq(NumberFormat.abbreviate(999999), "1M")
	eq(NumberFormat.abbreviate(-1500), "-1.5K")
	eq(NumberFormat.abbreviate(12.5), "12.5")
	eq(NumberFormat.abbreviate(1234, 2), "1.23K")
	eq(NumberFormat.abbreviate(1234, 0), "1K")
	eq(NumberFormat.abbreviate(2.5e12), "2.5T")
	eq(NumberFormat.abbreviate(3e18), "3000Qa")
end)

test("korean", function()
	eq(NumberFormat.korean(0), "0")
	eq(NumberFormat.korean(9999), "9,999")
	eq(NumberFormat.korean(10000), "1만")
	eq(NumberFormat.korean(12345678), "1,234만 5,678")
	eq(NumberFormat.korean(100000000), "1억")
	eq(NumberFormat.korean(123456789012), "1,234억 5,678만 9,012")
	eq(NumberFormat.korean(1e12), "1조")
	eq(NumberFormat.korean(-15000), "-1만 5,000")
	eq(NumberFormat.korean(10000.9), "1만")
end)

print(("%d passed, %d failed"):format(passed, failed))
if failed > 0 then
	error("tests failed")
end
