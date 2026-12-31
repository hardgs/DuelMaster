-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49919798, "Symphonic Warrior Synthess", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can add 1 \"Symphonic Warrior\" monster from your Deck to your hand, except \"Symphonic Warrior Synthess\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "symphonic warrior" }, race = "Warrior", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 monster you control or in your Graveyard whose original name includes \"Symphonic Warrior\", except \"Symphonic Warrior Synthess\"; until the End Phase, this card's name becomes that monster's original name, and replace this effect with that monster's original effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "symphonic warrior", "symphonic warrior synthess" }, race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave", "banished" },
    description = "You can banish this card from your Graveyard, then target 1 of your banished \"Symphonic Warrior\" monsters, except \"Symphonic Warrior Synthess\"; Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "symphonic warrior", "symphonic warrior synthess" }, race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
