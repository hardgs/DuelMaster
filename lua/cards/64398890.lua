-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64398890, "The Six Samurai - Yaichi", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 Set Spell/Trap Card; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap", faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card would be destroyed, you can destroy another face-up \"Six Samurai\" monster you control instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "six samurai" }, kind = "monster", faceUp = true, excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
