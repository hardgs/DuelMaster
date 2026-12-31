-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17257342, "Diana the Light Spirit", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your opponent's End Phase: Gain 1000 LP.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
