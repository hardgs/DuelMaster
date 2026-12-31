-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54773234, "Forbidden Scripture", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 2,
    event = "activated",
    description = "If a monster battles an opponent's monster, during damage calculation: Negate all other card effects on the field until the end of the Damage Step, also damage calculation for this battle uses each monster's original ATK and DEF.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
