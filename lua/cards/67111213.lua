-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67111213, "Gishki Abyss", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Summoned: You can add 1 \"Gishki\" monster with 1000 or less DEF from your Deck to your hand, except \"Gishki Abyss\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gishki" }, kind = "monster", defMax = 1000 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
