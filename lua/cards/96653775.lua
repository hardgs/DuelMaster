-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96653775, "Naturia Pumpkin", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned, if your opponent controls a monster, you can Special Summon 1 \"Naturia\" monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "naturia" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
