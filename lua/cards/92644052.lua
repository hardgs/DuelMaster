-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92644052, "Performapal Duelist Extraordinaire", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "at the start of the Damage Step, if a monster battles a monster: You can return this card to the hand, and if you do, banish 1 Spell from your Deck.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts battle damage to your opponent: You can add 1 \"Supreme King Dragon\" monster, \"Supreme King Gate\" monster, or \"Soul of the Supreme King\" from your Deck to your hand.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "supreme king dragon", "supreme king gate", "soul of the supreme king" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Standby Phase: Activate this effect; each player can banish 1 Spell from their Deck.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "deck", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a monster declares an attack: Activate this effect; the attacked player can apply the following effect.",
    condition = function(g) return (g.attack ~= nil) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
