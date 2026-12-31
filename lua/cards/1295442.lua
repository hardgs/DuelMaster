-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1295442, "Icejade Creation Aegirocassis", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "If this card is in your hand or GY (except during the Damage Step) (Quick Effect): You can target 1 \"Icejade\" monster you control; equip this card to that monster you control.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "icejade" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "spell", "field" },
    description = "While this card is equipped to a monster: You can Special Summon this card.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
