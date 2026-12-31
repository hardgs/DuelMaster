-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83445539, "Darkness Resonator", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 \"Red Dragon Archfiend\" in your Extra Deck; Special Summon this card from your hand, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Synchro Monsters.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can activate this effect; during your Main Phase this turn, you can Normal Summon 1 \"Resonator\" monster, in addition to your Normal Summon/Set (you can only gain this effect once per turn).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target any number of Tuners you control; change their Levels to 1.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "field", who = "me", filter = {} })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
