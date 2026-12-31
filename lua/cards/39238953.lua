-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39238953, "Lullaby of Obedience", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 2000 LP and declare 1 Monster Card name; your opponent looks at their Deck, reveals 1 of the declared monsters if there is any, and chooses 1 of these effects to be applied.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
