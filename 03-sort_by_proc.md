# sort_by(&b) with a Proc returns nil when the receiver can also be a class with its own each

## What happens

```ruby
class A
  def each = 1
end
def pick(i) = i == 0 ? [3, 1, 2] : A.new
def run(x, b) = x.sort_by(&b)
p run(pick(0), ->(v) { -v })
```

With a block in place of the Proc, or with only Arrays as the receiver, the answer is right.

## spinel diff

```
spinel diff: output-diff
  program: sort_by_proc.rb
  ruby:    exit 0
  spinel:  exit 0
  spinel (second run): exit 0

--- stdout (ruby)
+++ stdout (spinel)
@@ -1 +1 @@
-[3, 2, 1]
+nil
```

Spinel master 1376a9a8d, Linux x86_64, CRuby 4.0.6.
