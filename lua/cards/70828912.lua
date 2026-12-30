card(70828912, "Premature Burial", function(c)
  local function pool(g) return g:grave(g.player, function(x) return x:isMonster() end) end
  c:activate{
    description = "Pay 800 LP; Special Summon 1 monster from your Graveyard and equip it with this card.",
    condition = function(g) return g:lp() > 800 and g:freeMonsterZones() > 0 and #pool(g) > 0 end,
    cost = function(g) g:damage(g.player, 800, {reason = "cost"}) end,
    target = function(g)
      local t = g:selectTargets{ from = pool(g), title = "Select 1 monster from your Graveyard" }
      return #t > 0
    end,
    operation = function(g)
      local t = g.targets
      if #t > 0 and g:specialSummon(t[1]) then
        g:setFlag(g.card, "equip", t[1].uid)
      else
        g:destroy(g.card)
      end
    end,
  }
  -- the equipped monster left the field: destroy this card
  c:trigger{
    event = "left_field", range = {"spell"}, mandatory = true,
    condition = function(g) return g.event.card.uid == g:flag(g.card, "equip") end,
    operation = function(g) g:destroy(g.card) end,
  }
  -- this card left the field: destroy the equipped monster
  c:trigger{
    event = "left_field", range = {"grave"}, mandatory = true,
    condition = function(g) return g.event.card == g.card end,
    operation = function(g)
      local m = g:find(g:flag(g.card, "equip"))
      if m and m.onField then g:destroy(m) end
    end,
  }
end)
