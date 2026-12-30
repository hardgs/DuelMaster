card(97077563, "Call of the Haunted", function(c)
  local function pool(g) return g:grave(g.player, function(x) return x:isMonster() end) end
  c:activate{
    range = {"set"}, speed = 2,
    description = "Target 1 monster in your Graveyard; Special Summon it. Destroy it when this card leaves the field, and vice versa.",
    condition = function(g) return g:freeMonsterZones() > 0 and #pool(g) > 0 end,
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
  c:trigger{
    event = "left_field", range = {"spell"}, mandatory = true,
    condition = function(g) return g.event.card.uid == g:flag(g.card, "equip") end,
    operation = function(g) g:destroy(g.card) end,
  }
  c:trigger{
    event = "left_field", range = {"grave"}, mandatory = true,
    condition = function(g) return g.event.card == g.card end,
    operation = function(g)
      local m = g:find(g:flag(g.card, "equip"))
      if m and m.onField then g:destroy(m) end
    end,
  }
end)
