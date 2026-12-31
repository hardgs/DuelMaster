-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71797713, "Elementsaber Lapauila Mana", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 2 other monsters from your hand to the GY; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 2, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
