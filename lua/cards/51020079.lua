-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51020079, "Cyborg Doctor", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can Tribute 1 Tuner monster you control to Special Summon a monster from your Graveyard with the same Attribute and Level as the Tributed monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "monster", isTuner = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
