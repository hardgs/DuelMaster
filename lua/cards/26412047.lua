card(26412047, "Hammer Shot", function(c)
  local function attackers(g)
    return g:cards{ player = "both", location = "monster", filter = function(x) return x.position == "attack" end }
  end
  c:activate{
    description = "Destroy the Attack Position monster on the field with the highest ATK.",
    condition = function(g) return #attackers(g) > 0 end,
    operation = function(g)
      local best = nil
      for _, m in ipairs(attackers(g)) do
        if best == nil or m.atk > best.atk then best = m end
      end
      if best then g:destroy(best) end
    end,
  }
end)
