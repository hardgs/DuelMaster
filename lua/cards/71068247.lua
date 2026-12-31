-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71068247, "Totem Bird", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "when a Spell/Trap Card is activated: You can detach 2 Xyz Materials from this card; negate the activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card loses 300 ATK while it has no Xyz Materials.",
    stat = { atk = -300 },
  }
end)
