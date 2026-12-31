-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96363153, "Tuning", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 \"Synchron\" Tuner from your Deck to your hand, then send the top card of your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "synchron" }, isTuner = true }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
