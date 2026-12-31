-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17375316, "Confiscation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 1000 Life Points. Look at your opponent's hand, select 1 card in it and discard that card.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
