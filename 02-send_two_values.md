# __send__ with a computed name loses the second block value when the name can also be then

## What happens

```ruby
class Lexer
  def advance
    yield :tINT, 1
    yield nil, 2
  end
end

def drive(recv, mid)
  out = []
  recv.__send__(mid) do |tok, val|
    out << [tok, val]
  end
  out
end

p drive(Lexer.new, :advance)
p drive("text", :then)
```

racc's `_racc_yyparse_rb` has this shape (`recv.__send__(mid) do |tok, val|`).

## spinel diff

```
spinel diff: output-diff
  program: send_two_values.rb
  ruby:    exit 0
  spinel:  exit 0
  spinel (second run): exit 0

--- stdout (ruby)
+++ stdout (spinel)
@@ -1,2 +1,2 @@
-[[:tINT, 1], [nil, 2]]
+[[:tINT, nil], [nil, nil]]
 [["text", nil]]
```

Spinel master 1376a9a8d, Linux x86_64, CRuby 4.0.6.
