-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2834264, "Beetrooper Armor Horn", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, you can: Immediately after this effect resolves, Normal Summon 1 Insect monster.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card is in your GY: You can banish 3 other Insect monsters from your GY; Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 3, filter = { race = "Insect", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
