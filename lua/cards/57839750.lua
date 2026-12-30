-- GENERATED from src/game/scripts/gen/57839750.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(57839750, "Mother Grizzly", function(c)
  c:trigger{
    event = "battle_destroyed",
    description = "When this card is destroyed by battle: Special Summon 1 matching monster from your Deck.",
    condition = function(g) return (truthy((truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((g:freeMonsterZones(g.player) > 0)))) and (not (not truthy(g:deck(g.player, function(h) return (((tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "water") and h.isMonster()) and (tonumber(((h.baseAtk ~= nil and h.baseAtk or h.atk) ~= nil and (h.baseAtk ~= nil and h.baseAtk or h.atk) or 0)) <= 1500)) end)[1])))) end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return (((tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "water") and h.isMonster()) and (tonumber(((h.baseAtk ~= nil and h.baseAtk or h.atk) ~= nil and (h.baseAtk ~= nil and h.baseAtk or h.atk) or 0)) <= 1500)) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 monster from your Deck" })
      if truthy(#ts) then
        g:specialSummon(ts[1], { position = "attack" })
      end
    end,
  }
end)
