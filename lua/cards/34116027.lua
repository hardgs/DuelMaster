-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34116027, "Dragunity Knight - Gae Dearg", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can add 1 Level 4 or lower Dragon or Winged Beast monster from your Deck to your hand, then discard 1 Dragon or Winged Beast monster.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Winged Beast", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
