-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56840658, "Poison Draw Frog", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up card on the field is sent to the Graveyard (unless it was attacked while face-down and destroyed by battle), you can draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
