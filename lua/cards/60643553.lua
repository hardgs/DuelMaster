-- GENERATED from src/game/scripts/gen/60643553.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(60643553, "Ghost Sister & Spooky Dogwood", function(c)
  c:quick{
    range = { "hand" },
    description = "During either turn, except the End Phase (Quick Effect): You can discard this card; apply this effect this turn. You can only use this effect of \"Ghost Sister & Spooky Dogwood\" once per turn.\r",
    condition = function(g) return true end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      g:noBattleDamage(g.player)
      g:log("For the rest of this turn, your LP cannot drop (approximation).")
    end,
  }
end)
