-- GENERATED from src/game/scripts/gen/18807109.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(18807109, "Spellbinding Circle", function(c)
  c:activate{
    stays = true,
    description = "Target 1 opponent monster: it loses 0 ATK and cannot attack or change its battle position while this card remains on the field.",
    condition = function(g) return (#g:monsters(g:opponentOf(g.player)) > 0) end,
    operation = function(g)
      local pool = g:monsters(g:opponentOf(g.player))
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Target 1 opponent monster" })
      if not truthy(#ts) then
        return
      end
      g:setFlag(g.card, "lockUid", ts[1].raw.instanceId)
      g:addProp(ts[1], "cannot_attack", { duration = "permanent" })
      g:addProp(ts[1], "cannot_change_position", { duration = "permanent" })
    end,
  }
  c:trigger{
    event = "destroyed",
    range = { "spell" },
    mandatory = true,
    description = "When the locked monster is destroyed: destroy this card.",
    condition = function(g) return (truthy((truthy(g.eventCard) and (g.eventCard.raw))) and ((g.eventCard.raw.instanceId == g:flag(g.card, "lockUid")))) end,
    operation = function(g)
      g:destroy(g.card)
    end,
  }
end)
