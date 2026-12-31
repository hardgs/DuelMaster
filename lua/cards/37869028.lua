-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37869028, "Hydra Viper", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Each time this card declares an attack, you must Tribute 1 Aqua-Type monster. This card can attack 3 times during each Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Aqua", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
