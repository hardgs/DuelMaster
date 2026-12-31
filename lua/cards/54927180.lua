-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54927180, "Fukubiki", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each player shuffles their Deck and excavates the top card of their Deck. Add the excavated card with the higher ATK to that player's hand, also send the card with the lower ATK to that player's GY (Spells/Traps, and monsters with ? ATK, are treated as 0). If tied, place those cards on the bottoms o",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
