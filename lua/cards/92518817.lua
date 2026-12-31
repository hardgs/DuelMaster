-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92518817, "Blazing Hiita", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can Tribute 1 FIRE monster (except this card) to Special Summon 1 FIRE monster from your hand. The monster Special Summoned by this effect is destroyed if \"Blazing Hiita\" is removed from your side of the field.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { attribute = "FIRE", kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
