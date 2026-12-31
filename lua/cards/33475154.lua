-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33475154, "Witchcrafter Madame Rilliona", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "fusion_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Fusion Summoned: You can Special Summon up to 3 Level 7 or lower \"Witchcrafter\" monsters with different Attributes from your hand and/or Deck, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Fusion Monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "witchcrafter" }, kind = "monster", levelMax = 7 }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your End Phase, if this card is in your GY: You can reveal 1 Spell in your hand; Special Summon this card in Defense Position.",
    condition = function(g) return g.phase == "end" and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
end)
