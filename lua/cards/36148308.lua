-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36148308, "Life Extreme", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to an EARTH Synchro Monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { attribute = "EARTH", kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a monster's battle position is changed (except during the Damage Step): You can target 1 card on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card is sent from the Spell & Trap Zone to the GY: You can Tribute 1 \"Power Tool\" Synchro Monster; Special Summon 1 \"Life Stream Dragon\" from your Extra Deck. (This is treated as a Synchro Summon.)",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "power tool" }, kind = "monster", isSynchro = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "life stream dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
