-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59695933, "Intercept", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only when a monster is Tribute Summoned with 1 Tribute. Take control of that monster.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
end)
