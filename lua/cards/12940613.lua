-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12940613, "Madolche Lesson", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Madolche\" monster in your Graveyard; shuffle that target into the Deck, and if you do, all \"Madolche\" monsters you currently control gain 800 ATK and DEF, then you can shuffle 1 other monster from your Graveyard into the Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "madolche" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "madolche" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
