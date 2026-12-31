-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65195679, "Trirealm Rift Verdict", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If your opponent Normal or Special Summons a monster(s) (except during the Damage Step): You can target 1 of them; choose 1 of your face-down banished \"Trirealm Rift\" monsters with the same Attribute, and either add it to your hand or Special Summon it (you cannot choose monsters with that same Attr",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
