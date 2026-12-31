-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42908201, "Desmanian Devil", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle: You can add 1 Level 4 or lower Beast monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Beast", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
