-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62560742, "T.G. Recipro Dragonfly", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 other \"T.G.\" Synchro Monster you control; send it to the Graveyard, then, if all the Synchro Monsters that were used for its Synchro Summon are in your Graveyard, you can Special Summon all of them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "t.g." }, kind = "monster", isSynchro = true, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
