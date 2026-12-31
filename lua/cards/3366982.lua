-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3366982, "Alligator's Sword Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack your opponent directly if the only face-up monsters they control are EARTH, WATER, or FIRE.",
    props = { "direct_attack" },
  }
end)
