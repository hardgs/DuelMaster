-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64327901, "Goblin Biker Grand Bash", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "\"Goblin\" monsters you control gain 300 ATK for each \"Goblin\" monster you control.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "goblin" }, kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, you can Normal Summon 1 \"Goblin\" monster, in addition to your Normal Summon/Set. (You can only gain this effect once per turn.) You can target 2 \"Goblin\" monsters you control, then activate 1 of these effects; \u{25cf} Make the Level of 1 of the monsters become the current Level of ",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "goblin" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
