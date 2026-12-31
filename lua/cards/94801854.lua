-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94801854, "Shiranui Solitaire", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 Zombie monster; Special Summon 1 Zombie Tuner with 0 DEF from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Zombie", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Zombie", kind = "monster", def = 0, isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can target 1 of your banished \"Shiranui\" monsters, except \"Shiranui Solitaire\", or up to 2 instead if \"Shiranui Style Synthesis\" is on the field; Special Summon them.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "banished", who = "both", filter = { names = { "shiranui", "shiranui solitaire", "shiranui style synthesis" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
