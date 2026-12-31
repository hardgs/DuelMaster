-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43262273, "Appointer of the Red Lotus", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Pay 2000 Life Points and reveal all cards in your hand. Look at your opponent's hand and select 1 card. Remove that card from play until your opponent's next End Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
