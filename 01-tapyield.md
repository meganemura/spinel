# A value a block returns through a recursive call is lost when the call is inside tap

## What happens

```ruby
# The block of `add` returns what `check` returns: Ok, Ng, or Box.
# Spinel types @items as Array[Skip] only, so `name` on an Ng runs Skip#name.
class Skip
  def name = "skip"
end

class Ok
  def name = "ok"
end

class Ng
  def name = "ng"
end

class Box
  attr_reader :items

  def initialize
    @items = []
  end

  def add(go)
    if go
      result = yield
      items << result if result
    else
      items << Skip.new
    end
  end

  def name = "box(#{items.map(&:name).join(",")})"
end

def check(v)
  if v.is_a?(Array)
    Box.new.tap do |b|
      v.each { |e| b.add(true) { check(e) } }
    end
  elsif v == 1
    Ok.new
  else
    Ng.new
  end
end

p check([1, 2]).name
Box.new.add(false) { nil }
```

Steep's `Result::All#add` has this shape. 335 of 2,116 subtyping answers were wrong, with no error.

## spinel diff

```
spinel diff: output-diff
  program: tapyield.rb
  ruby:    exit 0
  spinel:  exit 0
  spinel (second run): exit 0

--- stdout (ruby)
+++ stdout (spinel)
@@ -1 +1 @@
-"box(ok,ng)"
+"box(skip,skip)"
```

Spinel master 1376a9a8d, Linux x86_64, CRuby 4.0.6.
