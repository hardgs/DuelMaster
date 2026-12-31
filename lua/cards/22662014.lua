-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22662014, "Amazement Assistant Delia", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 \"Attraction\" Trap in your hand; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 \"Attraction\" Trap from your hand or face-up field to the GY; Set 1 \"Attraction\" Trap directly from your Deck to your Spell & Trap Zone.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "attraction" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
