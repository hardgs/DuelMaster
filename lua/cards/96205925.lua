-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96205925, "Trirealm Rift Delectation", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, you can Normal Summon 1 \"Trirealm Rift\" monster in addition to your Normal Summon/Set (you can only gain this effect once per turn).",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can banish (face-down) 1 \"Trirealm Rift\" monster you control whose original Level is 4 or lower, and if you do, Special Summon 1 of your face-down banished Level 5 or higher \"Trirealm Rift\" monsters.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "trirealm rift" }, kind = "monster", level = 4, faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { names = { "trirealm rift" }, kind = "monster", levelMin = 5, faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
