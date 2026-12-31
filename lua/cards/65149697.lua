-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65149697, "R-Genex Crusher", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned, you can add 1 Level 4 \"R-Genex\" monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "r-genex" }, kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
