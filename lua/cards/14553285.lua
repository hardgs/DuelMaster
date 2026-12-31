-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14553285, "Arcanite Magician/Assault Mode", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "When this card is Special Summoned, place 2 Spell Counters on it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 2, sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 1000 ATK for each Spell Counter on it.",
    stat = { atk = function(g, t) return 1000 * #kit.candidates({ t = "cards", who = "both", where = "spelltrap", filter = { kind = "spell" } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    description = "You can remove 2 Spell Counters from this card to destroy all cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "Spell", n = 2, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "When this card on the field is destroyed, you can Special Summon 1 \"Arcanite Magician\" from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "arcanite magician" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
