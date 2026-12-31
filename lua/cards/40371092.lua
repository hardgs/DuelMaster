-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40371092, "Gaia, the Mid-Knight Sun", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can only use each effect of \"Gaia, the Mid-Knight Sun\" once per turn.\n\u{25cf} You can Tribute 1 other LIGHT monster; add 1 Level 4 DARK Warrior-Type monster from your Deck to your hand, then send 1 card from your hand to the Graveyard.\n\u{25cf} You can banish 1 DARK monster from your Graveyard, then target 1",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "LIGHT", kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Warrior", attribute = "DARK", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
    end,
  }
end)
