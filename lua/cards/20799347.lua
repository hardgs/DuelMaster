-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20799347, "Virtual World Oto-Hime - Toutou", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters, or all monsters you control are Psychic and/or Wyrm monsters, you can Normal Summon this card without Tributing.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY: You can discard 1 Psychic or Wyrm monster; Special Summon this card as a Tuner, but banish it when it leaves the field, also for the rest of this turn, you can only Special Summon Level/Rank 3 or higher monsters.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { race = "Psychic", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
