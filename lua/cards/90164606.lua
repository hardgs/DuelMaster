-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90164606, "Gold Pride - It's Neck and Neck!", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Gold Pride\" monster you control or 1 \"Gold Pride\" card in your GY, except \"Gold Pride - It's Neck and Neck!\"; return it to the hand. If your opponent controls a monster with higher ATK than your LP: You can banish this card and 1 \"Gold Pride\" monster from your GY; Special Summon 1 other \"G",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gold pride", "gold pride - it's neck and neck!" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck", "banished" }, filter = { names = { "gold pride" }, kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
