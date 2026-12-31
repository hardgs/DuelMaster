-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7076131, "Next to be Lost", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 face-up monster you control. Send 1 card from your Deck to the Graveyard with the same name as the selected card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
