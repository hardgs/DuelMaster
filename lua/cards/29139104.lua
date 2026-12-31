-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29139104, "Avalanching Aussa", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can Tribute 1 EARTH monster (except this card) to Special Summon 1 EARTH monster from your hand. The monster Special Summoned by this effect is destroyed if \"Avalanching Aussa\" is removed from your side of the field.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { attribute = "EARTH", kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
