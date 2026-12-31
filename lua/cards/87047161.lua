-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87047161, "Mermaid Shark", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can add 1 Level 3, 4 or 5 Fish-Type monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fish", kind = "monster", level = 3 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
