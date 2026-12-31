-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14882493, "Gaia, the Polar Knight", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can only use each effect of \"Gaia, the Polar Knight\" once per turn.\n\u{25cf} You can Tribute 1 other DARK monster; add 1 Level 4 LIGHT Warrior-Type monster from your Deck to your hand, then send 1 card from your hand to the Graveyard.\n\u{25cf} You can banish 1 LIGHT monster from your Graveyard, then target 1 ",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "DARK", kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Warrior", attribute = "LIGHT", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
