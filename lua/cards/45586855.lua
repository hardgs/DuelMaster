-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45586855, "Ally of Justice Cyclone Creator", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can discard 1 card from your hand to return Spell/Trap Cards from the field to the hand equal to the number of face-up Tuner monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { kind = "spelltrap", isTuner = true, faceUp = true } })
    end,
  }
end)
