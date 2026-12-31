-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99594764, "Dragunity Corsesca", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This effect can only be activated while this card is equipped to a monster. If the equipped monster destroys an opponent's monster by battle, you can add 1 Level 4 or lower monster from your Deck to your hand with the same Type and Attribute as the monster this card is equipped to.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
