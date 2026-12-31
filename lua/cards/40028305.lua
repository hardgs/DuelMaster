-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40028305, "Superheavy Samurai Soulclaw", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Superheavy Samurai\" monster you control; equip this monster from your hand or your side of the field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "superheavy samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "It gains 500 ATK and DEF, also it cannot be destroyed by battle.",
    stat = { atk = 500, def = 500 },
  }
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card is equipped to a monster by this card's effect: You can Special Summon this card.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
