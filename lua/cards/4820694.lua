-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4820694, "Constellar Tempest", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your End Phase: You can target 2 \"Constellar\" Xyz Monsters you control that have Xyz Material; detach all Xyz Materials from both Xyz Monsters, and if you do, halve your opponent's LP.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "constellar" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: You can target 1 \"Constellar\" Xyz Monster you control and 1 \"Constellar\" monster in your Graveyard; attach that monster from the Graveyard to that Xyz Monster as an Xyz Material.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "constellar" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
