-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74294676, "Evolzar Laggia", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "when a monster(s) would be Normal or Special Summoned, OR a Spell/Trap Card is activated: You can detach 2 Xyz Materials from this card; negate the Summon or activation, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
