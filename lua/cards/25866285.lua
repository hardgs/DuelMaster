-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25866285, "Naturia Stinkbug", function(c)
  c:ignition{
    range = { "monster" },
    description = "When a face-up \"Naturia\" monster you control is selected as an attack target, you can send this face-up card you control to the Graveyard to negate that attack and end the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
