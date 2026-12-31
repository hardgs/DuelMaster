-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78942513, "Purushaddoll Aeon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 \"Shaddoll\" monster you control; send 1 \"Shaddoll\" card from your hand to the GY, and if you do, the targeted monster gains 1000 ATK/DEF, but is changed to face-down Defense Position during the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "shaddoll" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "shaddoll" } }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
