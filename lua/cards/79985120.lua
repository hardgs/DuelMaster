-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79985120, "Raidraptor - Revolution Falcon - Air Raid", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can also Xyz Summon this card by discarding 1 \"Rank-Up-Magic\" Spell and using a Rank 5 or lower \"Raidraptor\" Xyz Monster you control as material.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { names = { "rank-up-magic", "raidraptor" }, kind = "spell", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "(Transfer its materials to this card.) If this card is Xyz Summoned: You can target 1 monster your opponent controls; destroy it, and if it was face-up, inflict damage to your opponent equal to the ATK it had on the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card in your possession is destroyed by an opponent's card and sent to your GY: You can Special Summon 1 \"Raidraptor - Revolution Falcon\" from your Extra Deck, and if you do, attach this card to it as material.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "raidraptor - revolution falcon" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
