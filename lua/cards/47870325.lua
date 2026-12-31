-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47870325, "Smile Action", function(c)
  c:quick{
    range = { "hand", "set" },
    speed = 3,
    description = "When this card is activated: Each player can banish up to 5 Spells from their own GY, face-down. If a monster declares an attack: The attacked player activates this effect;\n\u{25cf} You (the attacked player) can randomly add 1 of your cards banished by this card's effect to your hand, then you can discard ",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "grave", filter = {}, n = { min = 1, max = 5 } } })
    end,
  }
end)
