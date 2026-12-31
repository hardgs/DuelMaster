-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78053598, "Dark Designator", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Declare 1 Monster Card name. If the declared card is in your opponent's Deck, add 1 of that card to your opponent's hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
