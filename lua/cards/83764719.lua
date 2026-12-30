card(83764719, "Monster Reborn", function(c)
  local function pool(g) return g:cards{ player = "both", location = "grave", kind = "monster" } end
  c:activate{
    description = "Target 1 monster in either Graveyard; Special Summon it.",
    condition = function(g) return #pool(g) > 0 and g:freeMonsterZones() > 0 end,
    target = function(g)
      local t = g:selectTargets{ from = pool(g), title = "Select 1 monster from a Graveyard" }
      return #t > 0
    end,
    operation = function(g)
      local t = g.targets
      if #t > 0 then g:specialSummon(t[1]) end
    end,
  }
end)
