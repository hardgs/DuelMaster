-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45939841, "Twister", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Pay 500 LP, then target 1 face-up Spell/Trap on the field; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
