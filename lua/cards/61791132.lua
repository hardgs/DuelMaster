-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61791132, "Malicevorous Fork", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send 1 other Fiend-Type monster from your hand to the Graveyard; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { race = "Fiend", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
