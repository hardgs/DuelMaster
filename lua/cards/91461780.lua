-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91461780, "Blue-Eyes Ultimate Dragon, the God-Surpassing Servant", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by card effects, also unaffected by your opponent's activated effects during your opponent's turn.",
    props = { "indestructible_effect" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per Chain, during the Battle Phase (Quick Effect): You can target 1 monster that was Special Summoned this turn, or 1 face-down card, that your opponent controls; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
