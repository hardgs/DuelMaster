-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73413514, "Neverending Nightmare Absorber", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent activates a monster effect in their hand, GY, or banishment (except during the Damage Step): You can Special Summon this card from your GY (if it was there when they activated) or hand (even if not), but destroy it during the End Phase.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
