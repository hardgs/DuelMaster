-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11366199, "Dark Simorgh", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "You can banish 1 DARK monster and 1 WIND monster from your Graveyard; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { attribute = "DARK", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "You can banish 1 DARK monster and 1 WIND monster from your hand; Special Summon this card from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
