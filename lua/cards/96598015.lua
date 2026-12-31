-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96598015, "Pot of Riches", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Shuffle 3 Pendulum Monsters into the Deck, from your GY and/or face-up from your Extra Deck, then draw 2 cards. You cannot Special Summon the turn you activate this card, except by Pendulum Summon.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 3, max = 3 } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "pendulumSummon" })
    end,
  }
end)
