-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35577420, "Light Spiral", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a card(s) is sent from your Deck to the Graveyard by the effect of a \"Lightsworn\" monster, remove from play the top card of your opponent's Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
