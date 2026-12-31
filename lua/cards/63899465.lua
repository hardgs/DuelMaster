-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63899465, "Rescue-ACE HQ", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "While your opponent controls a monster, all \"Rescue-ACE\" monsters you control gain 500 ATK/DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "rescue-ace" }, kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, you can Normal Summon 1 \"Rescue-ACE\" monster, in addition to your Normal Summon/Set. (You can only gain this effect once per turn.) Once per turn: You can target 4 of your \"Rescue-ACE\" cards that are banished and/or in your GY; shuffle them into the Deck, then draw 1 card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "rescue-ace" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
