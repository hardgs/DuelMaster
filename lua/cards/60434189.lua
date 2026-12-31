-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60434189, "Pendulum Impenetrable", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "This turn, cards in Pendulum Zones cannot be destroyed by your opponent's card effects, also negate any effect activated by your opponent that targeted a card(s) in the Pendulum Zones.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
