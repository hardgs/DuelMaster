-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32933942, "Crystal Beast Amethyst Cat", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack your opponent directly, but when it uses this effect, any Battle Damage it inflicts to your opponent is halved.",
    props = { "direct_attack" },
  }
end)
