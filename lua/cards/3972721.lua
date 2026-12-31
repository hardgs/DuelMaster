-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3972721, "Greed Grado", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only if you destroyed a face-up Synchro Monster controlled by your opponent this turn, either by battle or by a card effect. Draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
