-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99162522, "EXTINGUISH!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "(This card is always treated as a \"Rescue-ACE\" card.)\nIf you control a \"Rescue-ACE\" monster: Target 1 Effect Monster your opponent controls; destroy it, then, if you currently control \"Rescue-ACE Hydrant\", your opponent cannot activate the effects of that destroyed monster, or of monsters with its s",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
