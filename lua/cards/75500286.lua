-- GENERATED from src/game/scripts/gen/75500286.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(75500286, "Gold Sarcophagus", function(c)
  c:activate{
    description = "Banish 1 card from your Deck, face-up. During your second Standby Phase after activation: add it to your hand.",
    condition = function(g) return (g:deckCount(g.player) > 0) end,
    operation = function(g)
      local pool = g:deck(g.player)
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Banish 1 card from your Deck (face-up)" })
      if not truthy(#ts) then
        return
      end
      g:banish(ts[1])
      g:setFlag(g.card, "sarcUid", ts[1].raw.instanceId)
      g:setFlag(g.card, "sarcTurn", g.turn)
      g:shuffle(g.player)
    end,
  }
  c:trigger{
    event = "phase_start",
    range = { "field" },
    description = "During your 2nd Standby Phase: add the banished card to your hand.",
    condition = function(g) return (truthy((((g.event.phase == "standby") and (g.event.player == g.player)) and g:flag(g.card, "sarcUid"))) and ((g.turn >= ((function()
    local v_1 = g:flag(g.card, "sarcTurn")
    if truthy(v_1) then
      return v_1
    else
      return (0)
    end
  end)() + 2)))) end,
    operation = function(g)
      local c2 = g:find(g:flag(g.card, "sarcUid"))
      if truthy(c2) then
        g:toHand(c2)
        g:destroy(g.card)
      end
    end,
  }
end)
