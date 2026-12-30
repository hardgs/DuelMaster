-- GENERATED from src/game/scripts/gen/40908371.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(40908371, "Azure-Eyes Silver Dragon", function(c)
  c:trigger{
    event = "special_summoned",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    description = "When this card is Special Summoned: your Dragon monsters cannot be targeted until the end of the next turn.",
    operation = function(g)
      for _, m in ipairs(g:monsters(g.player).filter(function(h) return (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon") end)) do
        g:addProp(m, "cannot_be_targeted", { duration = "end_turn" })
      end
    end,
  }
end)
