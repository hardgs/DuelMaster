-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20065322, "The Flute of Summoning Kuriboh", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Take 1 \"Kuriboh\" or 1 \"Winged Kuriboh\" from your Deck, and either add it to your hand or Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
