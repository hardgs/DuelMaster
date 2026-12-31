-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84546257, "Marincess Coral Triangle", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 WATER monster from your hand to your GY; add 1 \"Marincess\" Trap from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "marincess" }, kind = "trap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If only your opponent controls a monster: You can banish this card from your GY; Special Summon WATER Link Monsters from your GY whose combined Link Ratings equal exactly 3.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { attribute = "WATER", kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
