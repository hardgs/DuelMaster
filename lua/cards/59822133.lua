-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59822133, "Blue-Eyes Spirit Dragon", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an effect of a card in the Graveyard is activated: You can negate the activation.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can Tribute this Synchro Summoned card; Special Summon 1 LIGHT Dragon-Type Synchro Monster from your Extra Deck in Defense Position, except \"Blue-Eyes Spirit Dragon\", but destroy it during the End Phase of this turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { race = "Dragon", attribute = "LIGHT", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "defense" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
