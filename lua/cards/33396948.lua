-- GENERATED from src/game/scripts/gen/33396948.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(33396948, "Exodia the Forbidden One", function(c)
  c:trigger{
    event = "added_to_hand",
    mandatory = true,
    description = "If you have all 5 pieces of Exodia in your hand: you win the duel instantly.",
    condition = function(g)
      if not truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) then
        return false
      end
      local parts = { "right leg", "left leg", "right arm", "left arm", "forbidden one" }
      local hand = g:hand(g.player).map(function(h) return h.name.toLowerCase() end)
      return parts.every(function(p) return hand.some(function(nm) return nm.includes(p) end) end)
    end,
    operation = function(g)
      g:log("EXODIA - OBLITERATE! Instant win.")
      g:damage(g:opponentOf(g.player), math.max(1, g:lp(g:opponentOf(g.player))))
    end,
  }
end)
