-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88552992, "Chronomaly Golden Jet", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can increase the Levels of all \"Chronomaly\" monsters you currently control by 1.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "chronomaly" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
