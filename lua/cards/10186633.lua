-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10186633, "EN Shuffle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Shuffle 1 \"Elemental HERO\" or \"Neo-Spacian\" monster you control into the Deck, and if you do, Special Summon 1 \"Elemental HERO\" or \"Neo-Spacian\" monster with a different name from your Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "elemental hero", "neo-spacian" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "elemental hero", "neo-spacian" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; shuffle from your GY into the Deck, either 1 \"Elemental HERO\" monster and 1 \"Neo-Spacian\" monster, OR 1 \"Elemental HERO Neos\", then draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
