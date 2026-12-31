-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93490856, "Swordsoul Strategist Longyuan", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 other \"Swordsoul\" card or 1 other Wyrm monster; Special Summon this card from your hand, then you can Special Summon 1 \"Swordsoul Token\" (Wyrm/Tuner/WATER/Level 4/ATK 0/DEF 0).",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "swordsoul" }, race = "Wyrm", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "this card from your hand, then you can Special Summon 1 \"Swordsoul", atk = 0, def = 0, level = 4, attribute = "WATER" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as Synchro Material: You can inflict 1200 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1200, who = "opponent" })
    end,
  }
end)
