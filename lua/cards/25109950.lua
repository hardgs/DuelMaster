-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25109950, "The Little Swordsman of Aile", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Offer 1 monster on your side of the field as a Tribute to increase this monster's ATK by 700 points until the end of the turn.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
