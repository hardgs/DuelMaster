-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29013526, "Storming Wynn", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can Tribute 1 WIND monster (except this card) to Special Summon 1 WIND monster from your hand. The monster Special Summoned by this effect is destroyed if \"Storming Wynn\" is removed from your side of the field.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { attribute = "WIND", kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
