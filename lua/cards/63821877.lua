-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63821877, "The Phantom Knights of Ragged Gloves", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "A DARK Xyz Monster that was Summoned using this card on the field as Xyz Material gains this effect.\n\u{25cf} If it is Xyz Summoned: It gains 1000 ATK.\nYou can banish this card from your GY; send 1 \"Phantom Knights\" card from your Deck to the GY. You can only use each effect of \"The Phantom Knights of Ragg",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "phantom knights" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
