-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30461781, "Legacy of Yata-Garasu", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate 1 of these effects: \u{25cf} Draw 1 card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Activate only if your opponent controls a face-up Spirit monster. Draw 2 cards." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 2, who = "me" })
      end
    end,
  }
end)
