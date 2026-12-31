-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91449144, "Caam, Serenity of Gusto", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can shuffle 2 \"Gusto\" monsters from your Graveyard into the Main Deck; draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
