-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67095270, "Dimension Wall", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when an opponent's monster declares an attack. Instead of you, your opponent takes the Battle Damage you would have taken from this battle.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
