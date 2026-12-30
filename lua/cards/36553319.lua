-- GENERATED from src/game/scripts/gen/36553319.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(36553319, "Farfa, Malebranche of the Burning Abyss", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control no Spell/Trap Cards: Special Summon this card from your hand.",
    condition = function(g) return ((#g:spellTraps(g.player) == 0) and (g:freeMonsterZones(g.player) > 0)) end,
    limit = { count = 1 },
    operation = function(g)
      g:specialSummon(g.card)
    end,
  }
  c:trigger{
    event = "sent_to_grave",
    range = { "grave" },
    description = "If this card is sent to the GY: banish 1 monster on the field (until End Phase approximation).",
    condition = function(g) return (truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((#g:monsters("both") > 0))) end,
    operation = function(g)
      local pool = g:monsters("both")
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Banish 1 monster" })
      if truthy(#ts) then
        g:banish(ts[1])
      end
    end,
  }
end)
