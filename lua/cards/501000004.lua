-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(501000004, "Testament of the Arcane Lords", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot be Special Summoned. This card must be Tribute Summoned by Tributing 3 Spellcaster-Type monsters on your side of the field. If this card attacks your opponent's Life Points directly and makes them 0, the controller of this card wins the Match.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
