-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36809777, "Brutal Beast Battle", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a player controls 2 or more monsters of the same card type (Ritual, Fusion, Synchro, Xyz, or Link), they must send some to the GY so they control no more than 1 monster of that card type. Then, each player that sent a monster to the GY for this effect draws cards equal to the number of different ",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
