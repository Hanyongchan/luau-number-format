--!strict
--[[
	NumberFormat — 로블록스 UI용 숫자 표시 모듈.
	  commas(1234567)       -> "1,234,567"
	  abbreviate(1234)      -> "1.2K"
	  korean(123456789)     -> "1억 2,345만 6,789"
]]

local NumberFormat = {}

local SUFFIXES = { "", "K", "M", "B", "T", "Qa" }
local KOREAN_UNITS: { { any } } = { { 1e12, "조" }, { 1e8, "억" }, { 1e4, "만" } }

local function isFinite(n: any): boolean
	return type(n) == "number" and n == n and n ~= math.huge and n ~= -math.huge
end

--- 천 단위 쉼표 (소수점은 반올림)
function NumberFormat.commas(n: number): string
	if not isFinite(n) then
		return tostring(n)
	end
	local rounded = math.floor(math.abs(n) + 0.5)
	local sign = if n < 0 and rounded ~= 0 then "-" else ""
	local digits = string.format("%.0f", rounded)
	local out = (digits:reverse():gsub("(%d%d%d)", "%1,")):reverse()
	if out:sub(1, 1) == "," then
		out = out:sub(2)
	end
	return sign .. out
end

--- K/M/B/T/Qa 축약. decimals는 소수 자릿수(기본 1), 끝의 0은 제거
function NumberFormat.abbreviate(n: number, decimals: number?): string
	if not isFinite(n) then
		return tostring(n)
	end
	local d = decimals or 1
	local factor = 10 ^ d
	local abs = math.abs(n)
	local idx = 1
	while abs >= 1000 and idx < #SUFFIXES do
		abs /= 1000
		idx += 1
	end
	local rounded = math.floor(abs * factor + 0.5) / factor
	if rounded >= 1000 and idx < #SUFFIXES then
		rounded = math.floor(rounded / 1000 * factor + 0.5) / factor
		idx += 1
	end
	local str = string.format("%." .. d .. "f", rounded)
	if d > 0 then
		str = (str:gsub("0+$", ""))
		str = (str:gsub("%.$", ""))
	end
	local sign = if n < 0 and str ~= "0" then "-" else ""
	return sign .. str .. SUFFIXES[idx]
end

--- 한국어 단위 (조/억/만). 소수점은 버림
function NumberFormat.korean(n: number): string
	if not isFinite(n) then
		return tostring(n)
	end
	local rest = math.floor(math.abs(n))
	if rest == 0 then
		return "0"
	end
	local parts = {}
	for _, unit in KOREAN_UNITS do
		local size = unit[1] :: number
		local q = math.floor(rest / size)
		if q > 0 then
			table.insert(parts, NumberFormat.commas(q) .. (unit[2] :: string))
			rest -= q * size
		end
	end
	if rest > 0 then
		table.insert(parts, NumberFormat.commas(rest))
	end
	return (if n < 0 then "-" else "") .. table.concat(parts, " ")
end

return NumberFormat
