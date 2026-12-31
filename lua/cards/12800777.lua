-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12800777, "Garuda the Wind Spirit", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your opponent's End Phase, you can select 1 face-up monster your opponent controls, and change its battle position.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
