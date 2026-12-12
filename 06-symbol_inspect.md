# Symbol#inspect quotes a global variable name such as :$!

## What happens

```ruby
p :$!
p :"$!".inspect
p :$stdout
```

Found in the parser gem's output.

## spinel diff

```
spinel diff: output-diff
  program: symbol_inspect.rb
  ruby:    exit 0
  spinel:  exit 0
  spinel (second run): exit 0

--- stdout (ruby)
+++ stdout (spinel)
@@ -1,3 +1,3 @@
-:$!
-":$!"
+:"$!"
+":\"$!\""
 :$stdout
```

Spinel master 1376a9a8d, Linux x86_64, CRuby 4.0.6.
