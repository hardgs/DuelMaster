-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12735388, "Rainbow Veil", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "phase_start",
    description = "If the equipped monster battles an opponent's monster, while that monster is on the field its effect(s) is negated during the Battle Phase only.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
