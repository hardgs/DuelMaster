-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74163487, "Restoration Point Guard", function(c)
  c:continuous{
    range = { "monster" },
    description = "if another Link Monster is Link Summoned: This card cannot be destroyed by battle or card effects for the rest of this turn.",
    props = { "indestructible_battle", "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Link Monster, that was Link Summoned using this card as material, is destroyed by an opponent's card effect, while this card is in the GY (except during the Damage Step): You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
