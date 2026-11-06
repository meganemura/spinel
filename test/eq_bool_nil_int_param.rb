# A param whose default is an Integer, given nil, compared with false or
# true: CRuby answers false, and the read of the param raises nothing.
def level(gzip = 9)
  gzip == false ? nil : gzip
end

def truthy(n = 1)
  n == true
end

p level
p level(nil)
p level(false)
p truthy(nil)
p truthy
