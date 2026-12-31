-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34550857, "Lyrilusc - Cobalt Sparrow", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add 1 Level 1 Winged Beast-Type monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Winged Beast", kind = "monster", level = 1 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
