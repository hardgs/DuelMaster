-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56146300, "Battlewasp - Rapier the Onslaught", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no face-up monsters, or the only face-up monsters you control are Insect monsters: You can discard 1 other Insect monster; place 1 \"Battlewasp Wind\" from your Deck, face-up in your Spell & Trap Zone, then Special Summon this card from your hand, also you cannot Special Summon from the",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { race = "Insect", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; reduce the Level of 1 Insect monster you control by 1.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Insect", kind = "monster", level = 1 }, n = { min = 1, max = 1 } }, delta = -1, dur = "end_turn" })
    end,
  }
end)
