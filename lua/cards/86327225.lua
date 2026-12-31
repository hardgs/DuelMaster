-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86327225, "Shinato, King of a Higher Plane", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card can only be Ritual Summoned with the Ritual Spell Card, \"Shinato's Ark\". You must also Tribute monsters whose total Levels equal 8 or more from the field or your hand. When this card destroys a Defense Position monster and sends it to the Graveyard as a result of battle, inflict damage to ",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
