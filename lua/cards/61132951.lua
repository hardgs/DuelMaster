-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61132951, "Heroic Challenger - Night Watchman", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster your opponent controls, before damage calculation: You can destroy that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
