-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6498706, "Fusion Deployment", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Reveal 1 Fusion Monster in your Extra Deck and Special Summon, from your hand or Deck, 1 of the Fusion Materials whose name is specifically listed on that card, also you cannot Special Summon monsters from the Extra Deck, except Fusion Monsters, the turn you activate this card. You can only activate",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
