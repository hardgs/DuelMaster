-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15800838, "Mind Crush", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Declare 1 card name; if that card is in your opponent's hand, they must discard all copies of it, otherwise you discard 1 random card.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
