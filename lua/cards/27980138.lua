-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27980138, "Quill Pen of Gulldos", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 2 WIND monsters in your Graveyard and 1 card on the field; shuffle both of those first 2 targets into your Deck and return the other to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { attribute = "WIND", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
