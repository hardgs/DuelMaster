-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50615578, "Karakuri Ninja mdl 7749 \"Nanashick\"", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned, you can draw a number of cards equal to the number of face-up Defense Position \"Karakuri\" monsters you control.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
