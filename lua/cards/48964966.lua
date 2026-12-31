-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48964966, "Athena", function(c)
  c:ignition{
    range = { "monster" },
    description = "If another Fairy monster(s) is Summoned: Inflict 600 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 600, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 face-up Fairy monster you control to the GY, except \"Athena\", then target 1 Fairy monster in your GY, except \"Athena\"; Special Summon that target.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { race = "Fairy", kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "athena" }, race = "Fairy", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
