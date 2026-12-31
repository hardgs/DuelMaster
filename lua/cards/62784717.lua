-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62784717, "Tour of Doom", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    mandatory = true,
    description = "During your opponent's Standby Phase, toss a coin.",
    condition = function(g) return g.phase == "standby" and (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
