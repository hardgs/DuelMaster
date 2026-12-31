-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59687381, "Defense Zone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "For each monster a player controls in their Main Monster Zone, their Spells/Traps in the same column as that monster cannot be destroyed by their opponent's card effects, and their opponent cannot target them with card effects.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
