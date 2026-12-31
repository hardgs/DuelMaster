-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(291414, "Converging Wills Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "When you draw this card: You can reveal it; Special Summon it from your hand, then, if you control a Level 8 or higher Dragon Synchro Monster, you can Special Summon 1 Level 1 Dragon monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", kind = "monster", level = 1 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
