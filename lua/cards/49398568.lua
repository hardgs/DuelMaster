-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49398568, "Serial Spell", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when you activate one of your Normal Spell Cards. Discard all the cards in your hand to the Graveyard. The effect of this card becomes the same as the Normal Spell Card.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
