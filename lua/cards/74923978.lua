-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74923978, "Forced Requisition", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can activate this card when you discard from your hand. After that, each time you discard from your hand, your opponent must also discard the same number of cards from his/her hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
