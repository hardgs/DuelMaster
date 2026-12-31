-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69279219, "My Body as a Shield", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "When your opponent activates a Spell/Trap Card or monster effect that would destroy a monster(s) on the field: Pay 1500 LP; negate the activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
