-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85310252, "Dododo Driver", function(c)
  c:ignition{
    range = { "monster" },
    description = "Up to twice per turn, if this card was Special Summoned by the effect of a \"Dododo\" monster this turn: You can target 1 \"Dododo\" monster you control, then activate 1 of these effects; \u{25cf} Increase its Level by 1.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "dododo" }, kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Reduce its Level by 1." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
      end
    end,
  }
end)
