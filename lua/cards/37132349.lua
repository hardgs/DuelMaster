-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37132349, "Ojama Red", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon up to 4 \"Ojama\" monsters from your hand in Attack Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "ojama" }, kind = "monster" }, n = { min = 4, max = 4 } }, pos = "attack" })
    end,
  }
end)
