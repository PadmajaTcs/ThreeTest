%dw 2.0

fun quote(expression) =
  expression replace "," with " "