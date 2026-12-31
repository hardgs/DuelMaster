-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32542011, "High Tide on Fire Island", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "If you control a Level 7 or higher WATER or FIRE monster: Apply the appropriate effects, in sequence, depending on the Attributes of monsters you control at that time.\n\u{25cf} WATER: Special Summon as many WATER monsters as possible that were sent to your Graveyard to activate monster effects this turn, t",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
