-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65156847, "Neo Flamvell Garuda", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your End Phase, if you control another face-up \"Flamvell\" monster, select 1 card in your opponent's Graveyard and remove it from play.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
