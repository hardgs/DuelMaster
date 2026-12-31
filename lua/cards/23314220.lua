-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23314220, "Spellbook of Knowledge", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send to the GY either 1 Spellcaster monster you control, or 1 other \"Spellbook\" card from your hand or face-up field, except \"Spellbook of Knowledge\", and if you do, draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
