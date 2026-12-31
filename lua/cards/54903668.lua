-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54903668, "Yosenjus' Secret Move", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell/Trap Card, or monster effect, is activated while you control at least 1 \"Yosenju\" card, and all face-up monsters you control are \"Yosenju\" monsters: Negate the activation, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
