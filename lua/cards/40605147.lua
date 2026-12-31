-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40605147, "Solemn Strike", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a monster(s) would be Special Summoned, OR a monster effect is activated: Pay 1500 LP; negate the Summon or activation, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
