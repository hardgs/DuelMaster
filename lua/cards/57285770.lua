-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57285770, "Therion Charge", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 \"Therion\" card, except \"Therion Charge\", or 1 \"Endless Engine Argyro System\" from your hand or your face-up Spell & Trap Zone to the GY; draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
