-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77797992, "Alpacaribou, Mystical Beast of the Forest", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "\u{25cf} While in Attack Position: Attack Position Winged Beast, Insect, and Plant-Type monsters you control cannot be destroyed by battle.\n\u{25cf} While in Defense Position: Defense Position Winged Beast, Insect, and Plant-Type monsters you control cannot be targeted by, or be destroyed by, card effects.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Winged Beast", kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
