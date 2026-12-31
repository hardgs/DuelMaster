-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67378104, "Celestial Observatory", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Place 1 Level 6 monster from your hand or face-up field on the bottom of the Deck; draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
