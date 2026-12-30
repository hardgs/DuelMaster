card(5318639, "Mystical Space Typhoon", function(c)
  local function pool(g)
    return g:cards{ player = "both", location = {"spell", "field"}, filter = function(x) return x ~= g.card end }
  end
  c:activate{
    speed = 2,
    description = "Target 1 Spell/Trap on the field; destroy it.",
    condition = function(g) return #pool(g) > 0 end,
    target = function(g)
      local t = g:selectTargets{ from = pool(g), title = "Select 1 Spell/Trap to destroy" }
      return #t > 0
    end,
    operation = function(g) g:destroy(g.targets) end,
  }
end)
