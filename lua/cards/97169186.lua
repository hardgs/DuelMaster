card(97169186, "Smashing Ground", function(c)
  local function faceUp(x) return x.faceUp end
  c:activate{
    description = "Destroy the monster your opponent controls with the highest DEF.",
    condition = function(g) return #g:monsters(g.opponent, faceUp) > 0 end,
    operation = function(g)
      local best = nil
      for _, m in ipairs(g:monsters(g.opponent, faceUp)) do
        if best == nil or m.def > best.def then best = m end
      end
      if best then g:destroy(best) end
    end,
  }
end)
