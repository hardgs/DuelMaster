-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63295720, "Dragon's Light and Darkness", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Dragon's Light and Darkness\" once per turn); \u{25cf} Shuffle 1 Level 8 Dragon monster from your hand into the Deck and add 1 Level 8 Dragon monster with a different Attribute from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Dragon", kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
