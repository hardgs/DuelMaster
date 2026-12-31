-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27870337, "Solfachord Elegance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} Place 1 \"Solfachord\" Pendulum Monster from your Deck in your Pendulum Zone.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Solfachord\" Pendulum Monster from your hand to your Extra Deck face-up, t", "Add 2 cards, 1 odd and 1 even Pendulum Scale, from your Pendulum Zones to the Ex" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "draw", n = 2, who = "me" })
      end
    end,
  }
end)
