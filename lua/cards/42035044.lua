-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42035044, "Panther Warrior", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot declare an attack unless you Tribute 1 monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
