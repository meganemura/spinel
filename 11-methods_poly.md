# x.methods on a value of unknown class makes one C function that grows with every class of the program

## What happens

When `methods` is called on a value whose class Spinel cannot fix, the C has
`sp_value_methods_poly`. For each class of the program, and for each of
`methods`, `public_methods` and `private_methods`, this function has code that
builds the list of names one by one. So its size is about
classes x methods x 3.

```ruby
class Shape
  attr_reader :methods
  def initialize(m) = @methods = m
end
class Other; def name = "other"; end
x = [Shape.new({a: 1}), Other.new, 1, "s"].sample(random: Random.new(1))
p x.methods.class
```

The answer is right (`Array`). The cost is in the C:

| program | `sp_value_methods_poly` | whole C |
|---|---|---|
| the 7 lines above | 75 lines, 27 KB | 179 KB |
| the same plus 50 classes of 20 methods each | 375 lines, 909 KB | 1.1 MB |

In Steep (which has `attr_reader :methods` in a few classes) this function is
16 MB, and GCC takes over 30 minutes at -O1 on that one unit. The function is
never hot.

## Idea

The lists of builtin classes are already static tables (`sp_value_methods`).
If the lists of the program's own classes were tables of the same kind, the
function would stay small, and its size would be mostly data.

Spinel master 1376a9a8d, Linux x86_64, CRuby 4.0.6.
