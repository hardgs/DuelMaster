-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53100061, "X-Saber Axel", function(c)
  c:ignition{
    range = { "monster" },
    description = "While you control this face-up card, when a \"Saber\" monster is destroyed by battle and sent to the Graveyard, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
