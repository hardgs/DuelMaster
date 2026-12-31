-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99522650, "Silent Magician, the Silent Fighter", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Twice per turn, each time your opponent draws a card(s) (except during the Damage Step): You can draw 1 card, or if your opponent drew by their own card effect, you draw the same number of cards instead.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
