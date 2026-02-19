%dw 2.0
output application/json
---
payload map ((item) -> 
item  update {
    case value at .latestGrade -> if (value== "Protracted 1") "P1" else if (value== "Grade 3") "G3" else if (value== "Protracted 3") "P3" else if (value== "Grade 2") "G2" else if (value== "Protracted 2") "P2" else if (value== "Grade 1") "G1" else if (value== "Grade 3 child") "G3" else "Ungraded"
}
)