-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47436247, "Shien's Dojo", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a \"Six Samurai\" monster(s) is Normal or Special Summoned, place 1 Bushido Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Bushido", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can send this card to the GY; Special Summon 1 \"Six Samurai\" or \"Shien\" Effect Monster from your Main Deck, whose Level is less than or equal to the number of Bushido Counters on this card.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "six samurai", "shien" }, kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
