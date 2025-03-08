local M = {}

---
-- Invert the return value of the given function.
-- @param f The function to invert its return value
M.invert = function (f)
  return function (v)
    return not f(v)
  end
end


---
-- Return `true` if the lhs is equivalent to the rhs
-- @param lhs The left-hand side value
-- @param rhs The right-hand side value
M.eq = function (lhs, rhs)
  return lhs == rhs
end


---
-- Return `function` which v1 value applied.
-- @param f The function to be applied the given value
-- @param value The value to apply the give function
M.apply = function (f, value)
  return function (v)
    return f(value, v)
  end
end


return M
