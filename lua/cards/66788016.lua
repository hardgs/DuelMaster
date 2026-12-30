card(66788016, "Fissure", function(c)
  local function faceUp(x) return x.faceUp end
  c:activate{
    description = "Destroy the face-up monster your opponent controls with the lowest ATK.",
    condition = function(g) return #g:monsters(g.opponent, faceUp) > 0 end,
    operation = function(g)
      local best = nil
      for _, m in ipairs(g:monsters(g.opponent, faceUp)) do
        if best == nil or m.atk < best.atk then best = m end
      end
      if best then g:destroy(best) end
    end,
  }
end)
