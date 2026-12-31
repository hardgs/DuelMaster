-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80196387, "Rose Bell of Revelation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Add 1 Plant monster with 2400 or more ATK from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Plant", kind = "monster", atkMin = 2400 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY; Special Summon 1 Plant monster with 2400 or more ATK from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Plant", kind = "monster", atkMin = 2400 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
