-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75083197, "Dragonlark Pairen", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or card effect while a monster, other than \"Dragonlark Pairen\", is face-up on the field that was Special Summoned from the GY.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Standby Phase: You can detach 1 material from this card, then target 1 Level 5 or lower monster in your GY; Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", levelMax = 5 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
