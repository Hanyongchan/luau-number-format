# luau-number-format

로블록스 UI용 숫자 표시 모듈입니다. **한국어 단위(조/억/만)** 를 지원합니다. 순수 Luau, 의존성 없음.
Number formatting for Roblox UIs: thousands separators, K/M/B abbreviations, and Korean units.

```lua
local NumberFormat = require(ReplicatedStorage.NumberFormat)

NumberFormat.commas(1234567)         --> "1,234,567"
NumberFormat.abbreviate(1234)        --> "1.2K"
NumberFormat.abbreviate(1234, 2)     --> "1.23K"
NumberFormat.abbreviate(2.5e12)      --> "2.5T"
NumberFormat.korean(123456789012)    --> "1,234억 5,678만 9,012"
NumberFormat.korean(10000)           --> "1만"
```

| 함수 | 설명 |
|---|---|
| `commas(n)` | 천 단위 쉼표. 소수는 반올림 |
| `abbreviate(n, decimals?)` | K, M, B, T, Qa 축약. 기본 소수 1자리, 끝의 0은 제거 |
| `korean(n)` | 조/억/만 단위. 소수는 버림 |

NaN과 무한대는 `tostring` 결과를 그대로 반환합니다. 2^53 이상의 정수는 정확하지 않을 수 있습니다.

## 설치 / 테스트
`src/NumberFormat.luau`를 ModuleScript로 넣거나 Rojo/Wally로 사용하세요. 테스트: `lune run tests/run`

## 라이선스
MIT
