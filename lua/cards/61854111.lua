card(61854111, "Legendary Sword", function(c)
  local function candidates(g)
    return g:cards{ player = "both", location = "monster", faceUp = true, filter = function(x) return x.race == "Warrior" end }
  end
  c:activate{
    description = "Equip to 1 face-up Warrior monster. It gains 300 ATK/DEF.",
    condition = function(g) return #candidates(g) > 0 end,
    target = function(g)
      local t = g:selectTargets{ from = candidates(g), title = "Select 1 monster to equip" }
      return #t > 0
    end,
    operation = function(g)
      local t = g.targets
      if #t > 0 then g:setFlag(g.card, "equip", t[1].uid) else g:destroy(g.card) end
    end,
  }
  c:continuous{
    range = {"spell"}, stat = {atk = 300, def = 300},
    appliesTo = function(g, t) return t.uid == g:flag(g.card, "equip") end,
  }
  -- the equipped monster left the field: destroy this card
  c:trigger{
    event = "left_field", range = {"spell"}, mandatory = true,
    condition = function(g) return g.event.card.uid == g:flag(g.card, "equip") end,
    operation = function(g) g:destroy(g.card) end,
  }
end)
