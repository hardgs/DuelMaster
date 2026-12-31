-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87010442, "Legacy Hunter", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card attacks a face-down Defense Position monster and destroys it and sends it to the Graveyard as a result of battle, your opponent returns 1 random card from their hand to their Deck. Their Deck is then shuffled.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
