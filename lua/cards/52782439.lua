-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52782439, "Exceptional Schedule", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Special Schedule\" or \"Urgent Schedule\" from your Deck to your hand, then you can Special Summon 1 \"Diagram Token\" (Machine/EARTH/Level 10/ATK 3000/DEF 3000) to your opponent's field.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "special schedule", "urgent schedule" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "token", count = 1, name = "Diagram", atk = 0, def = 0, level = 10, attribute = "EARTH" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target 1 Level 10 Machine monster in your GY or banishment; send 1 card you control to the GY, and if you do, Special Summon that monster.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { race = "Machine", kind = "monster", level = 10 } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
