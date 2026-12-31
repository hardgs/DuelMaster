-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55119278, "Morphtronic Radion", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "\u{25cf} While in Attack Position: \"Morphtronic\" monsters you control gain 800 ATK. \u{25cf} While in Defense Position: \"Morphtronic\" monsters you control gain 1000 DEF.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "morphtronic" }, kind = "monster" }, n = { min = 1, max = 1 } }, atk = 800, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "morphtronic" }, kind = "monster" }, n = { min = 1, max = 1 } }, dur = "end_turn", def = 1000 })
    end,
  }
end)
