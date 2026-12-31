-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48469380, "Archfiend Emperor", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 other face-up Spell/Trap on the field; destroy both it and this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap", faceUp = true, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Ritual Summon this card with \"Throne of the Archfiends\".",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other monsters' effects while in the Extra Monster Zone.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Ritual Summoned from the Extra Deck: You can banish all monsters on the field, except in the Extra Monster Zones.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in the Extra Monster Zone: You can Special Summon 1 Fiend monster from your hand, Deck, GY, or banishment.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Fiend", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
