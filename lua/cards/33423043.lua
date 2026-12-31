-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33423043, "D.D. Designator", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Declare 1 card name. Look at your opponent's hand, and if they have the declared card in their hand, remove that 1 card from play. If they do not have the declared card in their hand, remove 1 random card in your hand from play.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
