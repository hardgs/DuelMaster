-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87750925, "Disguise, the Copycat Hero", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have an Equip Spell in your field or GY: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Cursed Copycat Noble Arms\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cursed copycat noble arms" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card is equipped with an Equip Card: You can target 1 non-Tuner Warrior monster on the field with a Level; this card's Level, also its name, become the same as that monster's until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Warrior", kind = "monster", nonTuner = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
