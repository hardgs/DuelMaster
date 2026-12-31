-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53829527, "Crystron Cluster", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "\"Crystron\" cards you control cannot be banished by your opponent's card effects. You can target 1 face-up card on the field, or you can target 2 if you control a \"Crystron\" Synchro Monster; shuffle 1 \"Crystron\" card from your GY or banishment into the Deck, except \"Crystron Cluster\", and if you do, ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "crystron" }, kind = "monster", isSynchro = true, faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "banished", filter = { names = { "crystron" } }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
