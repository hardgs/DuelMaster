-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40253382, "TG-SX1", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a \"T.G.\" monster you control destroys an opponent's monster by battle and sends it to the Graveyard: Target 1 \"T.G.\" Synchro Monster in your Graveyard; Special Summon that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "t.g." }, kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
