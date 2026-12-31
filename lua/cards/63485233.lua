-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63485233, "Star Changer", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 face-up monster on the field and activate 1 of these effects; \u{25cf} Increase that target's Level by 1.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Reduce that target's Level by 1." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
      end
    end,
  }
end)
