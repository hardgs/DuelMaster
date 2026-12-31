-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91530236, "Spirit Charmers", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Discard 1 card; take 2 cards from your Deck with different names from each other, that are \"Charmer\" monsters, \"Familiar-Possessed\" monsters, and/or \"Possessed\" Spells/Traps, add 1 of them to your hand, and Set the other.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
