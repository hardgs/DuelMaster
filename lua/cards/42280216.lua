-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42280216, "Oracle of the Sun", function(c)
  c:ignition{
    range = { "hand" },
    description = "If only your opponent controls a monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card on the field is destroyed and sent to the GY: You can add 1 \"Fire Ant Ascator\" or \"Supay\" from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire ant ascator", "supay" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
