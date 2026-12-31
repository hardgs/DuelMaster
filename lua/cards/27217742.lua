-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27217742, "Brohunder", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can add 1 Level 4 LIGHT Thunder-Type monster from your Deck to your hand, except \"Brohunder\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Thunder", attribute = "LIGHT", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
