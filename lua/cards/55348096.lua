-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55348096, "Arsenal Robber", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent selects 1 Equip Spell Card from his/her Deck and sends it to the Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
