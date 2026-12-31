-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(114932, "Seismic Crasher", function(c)
  c:ignition{
    range = { "monster" },
    description = "Twice per turn, you can send 1 face-up Continuous Spell or Continuous Trap Card you control to the Graveyard to inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "spelltrap", filter = { kind = "spell", isContinuous = true, faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
