-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82633039, "Castel, the Skyblaster Musketeer", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can detach 1 material from this card, then target 1 face-up monster on the field; change it to face-down Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can detach 2 materials from this card, then target 1 other face-up card on the field; shuffle it into the Deck.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = true, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
