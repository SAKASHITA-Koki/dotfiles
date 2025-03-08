local M = {}



local func = require("libs.function")



M.with_default = function (tbl, key, default)
  if tbl == nil then
    return default
  end
  local value = tbl[key]
  if value == nil then
    return default
  end
  return value
end



M.shallow_copy = function (orig)
    local orig_type = type(orig)
    local copy
    if orig_type == 'table' then
        copy = {}
        for orig_key, orig_value in pairs(orig) do
            copy[orig_key] = orig_value
        end
    else -- number, string, boolean, etc
        copy = orig
    end
    return copy
end


---
-- Return `true` if any elements or keys of table satisfies the given test.
-- @param tbl A test subject table
-- @param test A test function
M.any = function (tbl, test)
  for key, value in pairs(tbl) do
    if test(key, value) then
      return true
    end
  end
  return false
end


---
-- Return `true` if all elements or keys of table satisfies the given test.
-- @param arr A test subject table
-- @param test A test function
M.all = function (tbl, test)
  return not M.any(tbl, func.invert(test))
end


---
-- Return shallow copy of a given table that consists of the elements and keys which passes a given test function
-- @param table A table to be filtered
-- @param f A function that tests elements. Takes key and value.
M.filter = function (tbl, f)
  local result = {}
  for key, value in pairs(tbl) do
    if f(key, value) then
      table[key] = value
    end
  end
  return result
end


---
-- Returns a table consisting of the results of calling the given function on the elements and keys of the given table
-- @param table A table consisting of elements and keys which is passed to the given function
-- @param f A function to execute for each element and key in the table. Takes each key and value of the given table.
M.map = function (tbl, f)
  local result = {}
  for key, value in pairs(tbl) do
    table[key] = f(key, value)
  end
  return result
end


---
-- Executes an reducer function on each element and key of the table, resulting in a single output value.
-- @param tbl An table consisting of elements and keys to be passed to the the reducer function
-- @param f An reducer function. Takes current key and value, accumulator and base table
-- @param The initial value to be passed to reduce as accumulator
M.reduce = function (tbl, f, initialValue)
  local acc = initialValue
  for key, value in pairs(tbl) do
    acc = f(key, value, acc, tbl)
  end
  return acc
end


-- HOF util. Takes the value side from key,value pair of a table.
local with_value = function (f)
  return function (_, v)
    return f(v)
  end
end


---
-- Return `true` if the given table contains the given value.
-- @param tbl The table to search within
-- @param value The value to search for
-- @param f Optional. Equivalent function. Perform as `==` in default
M.contain = function (tbl, value, f)
  local f1 = (type(f) == "function") and f or func.eq
  local f2 = with_value(func.apply(f1, value))
  return M.any(tbl, f2)
end


---
-- Return `true` if the given table contains the given key.
-- @param tbl table to search within
-- @param value value to search for
-- @param f Optional. Equivalent function. Perform as `==` in default
M.contain_key = function (arr, key, f)
  local f1 = (type(f) == "function") and f or func.eq
  return M.any(arr, func.apply(f1, key))
end


---
-- Return `true` if the given tables has the intersection.
-- @param tbl1 lhs table
-- @param tbl2 rhs table
-- @param f_key Optional. Equivalent function for keys. Perform as `==` for default.
-- @param f_value Optional. Equivalent function for values. Perform as `==` for default.
M.has_intersection = function (tbl1, tbl2, f_key, f_value)
  local f_key1 = (type(f_key) == "function") and f_key or func.eq
  local f_value1 = (type(f_value) == "function") and f_value or func.eq
  return M.any(
    tbl1,
    function (key1, value1)
      return M.any(
        tbl2,
        function (key2, value2)
          return f_key1(key1, key2) and f_value1(value1, value2)
        end
      )
    end
  )
end



return M
