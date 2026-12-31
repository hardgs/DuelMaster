-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11808215, "Dice Dungeon", function(c)
  c:quick{
    range = { "hand", "set" },
    speed = 3,
    description = "When this card is activated: You can add 1 \"Dimension Dice\" from your Deck to your hand. At the start of the Battle Phase: You can activate this effect; each player rolls a six-sided die and applies the result to all monsters they control, until the end of this turn.\n\u{25cf} 1: Lose 1000 ATK.\n\u{25cf} 2: Gain 10",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dimension dice" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -1000, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
