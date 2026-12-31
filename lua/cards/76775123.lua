-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76775123, "Patrol Robo", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your Standby Phase, you can look at 1 face-down card that's been Set by your opponent as long as this card remains face-up on the field.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
