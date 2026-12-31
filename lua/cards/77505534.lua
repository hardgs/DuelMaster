-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77505534, "Sinister Shadow Games", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send 1 \"Shaddoll\" card from your Deck to the GY, then you can change any number of face-down Defense Position \"Shaddoll\" monsters you control to face-up Defense Position.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "shaddoll" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
