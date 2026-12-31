-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45796834, "Maha Vailo, Light of the Heavens", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains the following effect(s), based on the number of Equip Cards equipped to it.\n\u{25cf} 1+: Gains 1000 ATK for each Equip Card equipped to it.\n\u{25cf} 2+: Your opponent cannot activate monster effects during the Battle Phase.\n\u{25cf} 3+: When your opponent's card or effect is activated that targets this c",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
end)
