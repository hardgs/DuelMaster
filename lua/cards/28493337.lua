-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28493337, "Armageddon Designator", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Banish 1 card from your hand; neither player can activate cards, or the effects of cards, with that name for the rest of this Duel.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
