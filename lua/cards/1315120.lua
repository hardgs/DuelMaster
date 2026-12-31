-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1315120, "T.G. Striker", function(c)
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
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase, if this card is in the GY because it was destroyed on the field and sent there this turn: You can add 1 \"T.G.\" monster from your Deck to your hand, except \"T.G.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "t.g." }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
