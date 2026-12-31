-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30243636, "Hungry Burger", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This monster can only be Ritual Summoned with the Ritual Spell Card, \"Hamburger Recipe\". You must also Tribute monsters whose total Level Stars equal 6 or more from the field or your hand.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
