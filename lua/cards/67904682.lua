-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67904682, "Dark Flattop", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 \"Reactor\" monster or \"Flying Fortress SKY FIRE\" in your Graveyard; Special Summon that target, ignoring its Summoning conditions.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "reactor", "flying fortress sky fire" }, attribute = "FIRE", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed and sent to the Graveyard: You can Special Summon 1 Level 5 or lower Machine-Type monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Machine", kind = "monster", levelMax = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
