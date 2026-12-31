-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7634581, "Orichalcos Shunoros", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "battle_destroyed",
    description = "If a Normal Monster you control is destroyed by battle, you can Special Summon this card from your hand.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ kind = "monster", isNormal = true }, g.event.card, g)) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 1000 ATK for each monster your opponent controls.",
    stat = { atk = function(g, t) return 1000 * #kit.candidates({ t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" } }, g) end },
  }
  c:continuous{
    range = { "monster" },
    description = "Face-up Level 4 Normal Monsters on the field cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", level = 4, faceUp = true }, t, g) end,
  }
end)
