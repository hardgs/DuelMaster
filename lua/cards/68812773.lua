-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68812773, "Lillybot", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned or flipped face-up: You can target 1 \"Orbital 7\" in your Graveyard; Special Summon that target in face-up Attack Position or face-down Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "orbital 7" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute any number of Machine-Type monsters; Special Summon an equal number of \"Photon\" and/or \"Galaxy\" monsters from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Machine", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "photon", "galaxy" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
