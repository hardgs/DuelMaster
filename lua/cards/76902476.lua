-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76902476, "Mecha Phantom Beast Turtletracer", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control a Token, this card cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
  }
end)
