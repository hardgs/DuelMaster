-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19357125, "Dark Hunter", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card's effect changes depending on the number of DARK monsters in your Graveyard. \u{25cf} 1 or fewer: This card loses 400 ATK. \u{25cf} 2 to 4: This card gains 400 ATK. \u{25cf} 5 or more: You can send this card to the Graveyard to destroy all face-down monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -400, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
