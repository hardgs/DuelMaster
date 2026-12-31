-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49511705, "Proton Blast", function(c)
  c:quick{
    range = { "set" },
    speed = 3,
    description = "Once per turn, if an activated card effect tosses coins, immediately after it resolves, apply the following effect(s), depending on the number of heads.\n\u{25cf} 1+: Inflict 500 damage to your opponent.\n\u{25cf} 2+: Destroy 1 card your opponent controls.\n\u{25cf} 3+: Look at your opponent's hand and discard 1 card from ",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
