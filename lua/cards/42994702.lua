-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42994702, "Wandering Mummy", function(c)
  c:continuous{
    range = { "monster" },
    description = "You can flip this card into face-down Defense Position once per turn during your Main Phase. After you use this effect, rearrange the face-down Defense Position monsters in your Main Monster Zones, then return them in face-down Defense Position.",
  }
end)
