return function(type_patterns)
  local ok, node = pcall(vim.treesitter.get_node)
  node = ok and node or nil

  while node do
    local first, _, last = node:range()
    if first ~= last then
      for _, pattern in ipairs(type_patterns) do
        if node:type():find(pattern) then
          return true, first + 1, last + 1, pattern
        end
      end
    end
    node = node:parent()
  end

  return false
end
