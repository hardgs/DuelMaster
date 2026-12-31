-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2390019, "Ojamassimilation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Reveal 1 LIGHT Machine Fusion Monster from your Extra Deck and banish any number of \"Ojama\" monsters from your hand, face-up field, and/or GY; Special Summon Fusion Materials with different names whose names are specifically listed on the card you revealed, from your hand, Deck, and/or GY, equal to ",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can banish this card from your GY, then target 3 of your banished \"Ojama\" monsters; shuffle them into the Deck, then draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "ojama" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
