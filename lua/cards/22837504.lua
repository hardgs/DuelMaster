-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22837504, "Mist Valley Soldier", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control this face-up card, any opponent's monster that battles this card, but is not destroyed by the battle, returns to its owner's hand at the end of the Damage Step.",
  }
end)
