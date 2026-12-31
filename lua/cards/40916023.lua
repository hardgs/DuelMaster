-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40916023, "Aqua Spirit", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During each of your opponent's Standby Phases, you can change the battle position of 1 of your opponent's face-up Monster Cards.",
    condition = function(g) return g.phase == "standby" and (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
