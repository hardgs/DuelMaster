-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43378076, "Rasetsu", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned or flipped face-up: You can reveal 1 Spirit monster from your hand, except \"Rasetsu\", then target 1 face-up Attack Position monster your opponent controls; return that target to the hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
