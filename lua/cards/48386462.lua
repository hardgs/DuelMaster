-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48386462, "The Cuckoo Commanded to Croon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects; \u{25cf} Destroy this card, then draw 1 card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Discard 1 card, then draw 1 card.", "During the End Phase of this turn, draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "discard", n = 1, filter = {} })
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
