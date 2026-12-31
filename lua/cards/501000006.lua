-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(501000006, "Chimaera, the Master of Beasts", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot be Special Summoned. To Tribute Summon this card, you must Tribute 3 Beast-Type monsters. If this card attacks your opponent directly and reduces their Life Points to 0, you win the Match.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Beast", kind = "monster" }, n = { min = 1, max = 3 } } })
    end,
  }
end)
