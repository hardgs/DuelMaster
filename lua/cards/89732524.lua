-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89732524, "Tour Bus To Forbidden Realms", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Add 1 Fiend-Type monster from your Deck to your hand, except a DARK or LIGHT monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fiend", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
