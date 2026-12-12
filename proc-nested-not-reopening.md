# A class named Proc inside a module is a new class, not Proc

## What this changes

When a program writes `class Proc` (or Regexp, Rational, Complex, Date or
DateTime), Spinel adds its methods to the builtin class. It checked only the
last part of the name, so a class with that name inside a module was also
treated as the builtin:

```ruby
module M
  class Proc
    def initialize(t) = @t = t
    def t = @t
  end
end
puts M::Proc.new(1).t
```

CRuby prints `1`. On master, Spinel says `uninitialized constant M::Proc`
and the program fails.

Now Spinel does this only for a class at the top level. The check for
overridden methods next to it already works this way
(`mo_def_is_toplevel`). I found this when I compiled rbs, which has
`RBS::Types::Proc`.

New test: `test/nested_guard_class_is_own.rb`. It fails on master for Proc,
Regexp and Rational.

## `make gate` (on this branch merged with current master)

```
Tests: 15006 pass, 0 fail, 0 error   (on master 08c250630)
```

The Linux gate (`ruby tools/gate.rb linux`) on current master is running; I will paste its lines when it finishes.

- [x] New tests have `.expected` files that match CRuby 4.0 run with `--enable-frozen-string-literal`
- [x] Values past 2^31 are marked `# spinel: int64` (none)
- [ ] If optcarrot's generated C changed: callgrind numbers, checksum 59662 (checksum is 59662; I did not run callgrind)
- [ ] Depends on: # (none)

