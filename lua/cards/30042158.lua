-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30042158, "Cyber Ouroboros", function(c)
  c:ignition{
    range = { "hand" },
    description = "When this card is removed from play, you can send 1 card from your hand to the Graveyard to draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
