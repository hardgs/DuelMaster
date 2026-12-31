-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39188539, "Storm Shooter", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, you can select and activate 1 of these effects: \u{25cf} Move this card to an adjacent (horizontal) unoccupied Monster Card Zone. \u{25cf} Return 1 Spell, Trap or Monster Card on your opponent's side of the field in the same column as this card to its owner's hand.",
  }
end)
