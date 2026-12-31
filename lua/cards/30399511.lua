-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30399511, "Genex Power Planner", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned, you can add 1 Level 3 \"Genex\" Effect Monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "genex" }, kind = "monster", level = 3, isEffect = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
