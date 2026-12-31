-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23270035, "Monster Assortment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Reveal 1 Normal Monster from your Deck, and 1 Effect Monster from your Deck with the same Type, Attribute, and Level, then your opponent randomly chooses 1 for you to add to your hand, also you shuffle the other into your Deck. You can only activate 1 \"Monster Assortment\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
