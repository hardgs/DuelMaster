-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21772453, "Flower Cardian Maple with Deer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: Draw 1 card, and if you do, show it, then, if it is a \"Flower Cardian\" monster, you can destroy 1 Spell/Trap Card your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
