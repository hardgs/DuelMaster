-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45792753, "Ghoti Chain", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 face-up Fish monster you control; Special Summon 1 of your \"Ghoti\" monsters that is banished, or in your hand, Deck, or GY, with a different original name from the monster banished to activate this card, but banish it when it leaves the field.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave", "banished", "hand" }, filter = { names = { "ghoti" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
