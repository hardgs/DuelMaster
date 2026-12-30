card(60082869, "Dust Tornado", function(c)
  local function pool(g)
    return g:spellTraps(g.opponent)
  end
  c:activate{
    range = {"set"}, speed = 2,
    description = "Target 1 Spell/Trap your opponent controls; destroy it.",
    condition = function(g) return #pool(g) > 0 end,
    target = function(g)
      local t = g:selectTargets{ from = pool(g), title = "Select 1 Spell/Trap to destroy" }
      return #t > 0
    end,
    operation = function(g) g:destroy(g.targets) end,
  }
end)
