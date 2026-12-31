-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38742075, "Frontier Wiseman", function(c)
  c:ignition{
    range = { "monster" },
    description = "Negate any Spell effects that target a Warrior-Type monster you control, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
