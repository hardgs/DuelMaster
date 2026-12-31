-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16329071, "World Legacy Trap Globe", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Shuffle into the Deck, 5 of your \"World Legacy\" cards with different names that are banished, in your hand or GY, and/or face-up on your field, except \"World Legacy Trap Globe\", then draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
