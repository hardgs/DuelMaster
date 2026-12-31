-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52339733, "Lindbloom", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If a monster you control battles an opponent's monster, during damage calculation: The ATK of each monster in that battle becomes equal to their current DEF, until the end of the Damage Step.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
