-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41517789, "Star Eater", function(c)
  c:continuous{
    range = { "monster" },
    description = "Must be Synchro Summoned, and cannot be Special Summoned by other ways. This card's Synchro Summon cannot be negated. When Synchro Summoned, cards and effects cannot be activated. If this card attacks, it is unaffected by other card effects until the end of the Damage Step.",
  }
end)
