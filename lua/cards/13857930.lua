-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13857930, "Neo-Spacian Twinkle Moss", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card attacks or is attacked, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
