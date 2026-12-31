-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18828179, "Cranium Fish", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Special Summon this card by Tributing 1 \"Ocean's Keeper\".",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can discard 1 WATER monster to the Graveyard to destroy 1 face-down card.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { attribute = "WATER", kind = "monster", faceUp = false } })
    end,
  }
end)
