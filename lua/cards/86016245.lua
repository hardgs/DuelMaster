-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86016245, "Pride of the Weak", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When a Level 2 or lower monster you control destroys an opponent's monster by battle and sends it to the Graveyard, if you have no cards in your hand, draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
