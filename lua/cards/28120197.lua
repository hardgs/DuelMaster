-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28120197, "Canyon", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "If a Rock-Type monster in Defense Position is attacked, double any Battle Damage to the controller of the attacking monster.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
