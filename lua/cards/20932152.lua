-- GENERATED from src/game/scripts/gen/20932152.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(20932152, "Quickdraw Synchron", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by sending 1 monster from your hand to the GY. For a Synchro Summon, you can substitute this card for any 1 \"Synchron\" Tuner. Cannot be used as a Synchro Material, except for the Synchro Summon of a monster that lists a \"Synchron\" Tuner as material.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and (#g:hand(g.player).filter(function(h) return h.isMonster() end) > 0)) end,
    cost = function(g)
      local pool = g:hand(g.player).filter(function(h) return (h.isMonster() and (h.uid ~= g.card.uid)) end)
      if not truthy(#pool) then
        return false
      end
      g:sendToGrave(pool[1], { reason = "cost" })
    end,
    operation = function(g)
      g:specialSummon(g.card)
    end,
  }
end)
