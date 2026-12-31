-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37442336, "Cosmic Quasar Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target face-up cards on the field, up to the number of monsters used as Synchro Material for this card +1; negate their effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isSynchro = true, faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can banish this Synchro Summoned card; Special Summon 1 Dragon Synchro Monster from your Extra Deck that requires 2+ non-Tuner Synchro Monsters as material.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { race = "Dragon", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
