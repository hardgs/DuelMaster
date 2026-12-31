-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36687247, "T.G. Rush Rhino", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks, it gains 400 ATK during the Damage Step only.",
    stat = { atk = 400 },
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
