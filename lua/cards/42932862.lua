-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42932862, "Prediction Princess Tarotreith", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects; \u{25cf} Flip any number of face-down monsters you control to face-up Defense Position.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Flip any number of face-up monsters you control to face-down Defense Position. F" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
