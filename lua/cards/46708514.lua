-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46708514, "Derk, Longing for the Blue Skies", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) is Special Summoned from the Deck or Extra Deck by your opponent's activated monster effect, while this card is in your GY (except during the Damage Step): You can Special Summon this card.",
    condition = function(g) return true and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster effect is activated that includes an effect that Special Summons a monster(s) (Quick Effect): You can banish 1 card from your hand or field; negate that effect, and if you do, destroy that monster.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
