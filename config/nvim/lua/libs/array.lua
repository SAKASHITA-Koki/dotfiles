local M = {}


local func = require("libs.function")


---
-- Return `true` if any elements of array satisfies the given test.
-- @param arr A test subject array
-- @param test A test function
M.any = function (arr, test)
  for _, value in ipairs(arr) do
    if test(value) then
      return true
    end
  end
  return false
end


---
-- Return `true` if all elements of array satisfies the given test.
-- @param arr A test subject array
-- @param test A test function
M.all = function (arr, test)
  return not M.any(arr, func.invert(test))
end


---
-- Return shallow copy of a given array that consists of the elements which passes a given test function
-- @param arr An array to be filtered
-- @param f A function that tests elements
M.filter = function (arr, f)
  local result = {}
  for _, value in ipairs(arr) do
    if f(value) then
      table.insert(result, value)
    end
  end
  return result
end


---
-- Returns an array consisting of the results of calling the given function on the elements of the given array
-- @param arr An array consisting of elements which is passed to the given function
-- @param f A function to execute for each element in the array
M.map = function (arr, f)
  local result = {}
  for _, value in ipairs(arr) do
    table.insert(result, f(value))
  end
  return result
end


---
-- Executes an reducer function on each element of the array, resulting in a single output value.
-- @param arr An array consisting of elements to be passed to the the reducer function
-- @param f An reducer function. Takes current value, accumulator, current index and base array
-- @param The initial value to be passed to reduce as accumulator
M.reduce = function (arr, f, initialValue)
  local acc = initialValue
  for index, value in ipairs(arr) do
    acc = f(value, acc, index, arr)
  end
  return acc
end


---
-- Return `true` if the given array contains the given value.
-- @param arr The arary to search within
-- @param value The value to search for
-- @param f Optional. Equivalent function. Perform as `==` in default
M.contain = function (arr, value, f)
  local f1 = (type(f) == "function") and f or func.eq
  return M.any(arr, func.apply(f1, value))
end


---
-- Return `true` if the given arrays has the intersection.
-- @param arr1 The lhs array
-- @param arr2 The rhs array
-- @param f Optional. Equivalent function. Perform as `==` for default
M.has_intersection = function (arr1, arr2, f)
  local f1 = (type(f) == "function") and f or func.eq
  return M.any(
    arr1,
    function (value)
      return M.any(arr2, func.apply(f1, value))
    end
  )
end


---
-- Return `true` if arr1 contains all the elements of arr2. (arr1 includes arr2)
M.include = function (arr1, arr2, f)
  return M.all(
    arr2,
    function (value)
      return M.contain(arr1, value, f)
    end
  )
end



M.concat = function (arr1, arr2)
  local result = {}
  for _, value in ipairs(arr1) do
    table.insert(result, value)
  end
  for _, value in ipairs(arr2) do
    table.insert(result, value)
  end
  return result
end



M.subtract = function (lhs, rhs, f)
  return M.filter(
    lhs,
    function (value)
      return not M.contain(rhs, value, f)
    end
  )
end



M.find = function (arr, f)
  for _, value in ipairs(arr) do
    if f(value) then
      return value
    end
  end
  return nil
end



return M
