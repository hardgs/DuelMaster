-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100465012, "Rainbow Spider", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal Summoned: You can Special Summon 1 Level 4 Insect monster from your hand or GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Insect", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target 1 Insect Xyz Monster you control; detach 1 material from that monster you control, and if you do, Special Summon from your Extra Deck, 1 \"Number\" monster that is 1 Rank higher than that monster, by using it as material (this is treated as an Xyz Sum",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Insect", kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
