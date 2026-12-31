-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3493978, "Don Turtle", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned or Flip Summoned, you can Special Summon any number of \"Don Turtle\"(s) from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "don turtle" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
