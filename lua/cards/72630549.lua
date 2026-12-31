-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72630549, "Chaos Command Magician", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Negate the effect of a Monster Card that targets this 1 card.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
