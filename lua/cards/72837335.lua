-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72837335, "Chronomaly Gordian Knot", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 \"Chronomaly\" monster from your hand, and if you do, this card's Level becomes the current Level of that Special Summoned monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "chronomaly" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
