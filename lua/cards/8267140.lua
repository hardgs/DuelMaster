-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8267140, "Cosmic Cyclone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Pay 1000 LP, then target 1 Spell/Trap on the field; banish it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
