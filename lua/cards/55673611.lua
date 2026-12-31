-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55673611, "Psychic Trigger", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only while your Life Points are lower than your opponent's. Select 2 Psychic-Type monsters in your Graveyard. Remove them from play and draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
