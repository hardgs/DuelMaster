-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44311445, "Madolche Puddingcess Chocolat-a-la-Mode", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can also Xyz Summon this card by using a Rank 4 or lower \"Madolche\" Xyz Monster you control as the material.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { names = { "madolche" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(Transfer its materials to this card.) Once per turn: You can target 1 \"Madolche\" card in your GY; shuffle it into the Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "madolche" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "While this card has \"Madolche Puddingcess\" as material, when a \"Madolche\" card(s) in your GY is shuffled into the Main Deck (except during the Damage Step): You can detach 1 material from this card; Special Summon 1 \"Madolche\" monster from your Deck in Attack Position or face-down Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "madolche" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
