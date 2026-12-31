-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90247311, "Yellow Dragon Ninja", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can send 1 \"Ninja\" monster and 1 \"Ninjitsu Art\" card from your hand and/or face-up field to the GY, then target up to 2 Spells/Traps on the field; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
