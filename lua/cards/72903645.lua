-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72903645, "Magna-Slash Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can send 1 face-up Continuous Spell Card you control to the Graveyard to destroy 1 Spell or Trap Card your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "spelltrap", filter = { kind = "spell", isContinuous = true, faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
