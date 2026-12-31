-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84592800, "Morphtronic Videon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "\u{25cf} While in Attack Position: This card gains 800 ATK for each Equip Card equipped to it. \n\u{25cf} While in Defense Position: This card gains 800 DEF for each Equip Card equipped to it.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 800 })
    end,
  }
end)
