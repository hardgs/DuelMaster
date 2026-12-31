-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13298352, "Yaguramaru the Armor Ninja", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned or flipped face-up: You can banish 1 other \"Ninja\" or \"Ninjitsu Art\" card from your hand, GY, or face-up field, then target 1 card on the field; banish it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
