-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2542230, "Red Cocoon", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 Dragon-Type Synchro Monster you control; equip this card to it. While it is battling an opponent's monster, until the end of the Damage Step, negate the effects of all face-up monsters your opponent controls.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Dragon", kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the End Phase, if this card is in the Graveyard because it was sent there this turn: You can target 1 \"Red Dragon Archfiend\" in your Graveyard; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "red dragon archfiend" }, race = "Dragon" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
