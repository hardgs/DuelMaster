-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54719828, "Number 16: Shock Master", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn: You can detach 1 Xyz Material from this card to declare 1 card type (Monster, Spell, or Trap); that type of card (if Spell or Trap) cannot be activated, or (if Monster) cannot activate its effects, until the end of your opponent's next turn.",
  }
end)
