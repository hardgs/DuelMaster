-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39980304, "Chain Material", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Any time you Fusion Summon a monster this turn, you can remove from play, from your side of the field, Deck, hand or Graveyard, Fusion Material Monsters that are listed on the Fusion Monster Card, and use them as Fusion Material Monsters. You cannot attack during the turn this card is activated. If ",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
