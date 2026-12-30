-- GENERATED from src/game/scripts/gen/15259703.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(15259703, "Toon World", function(c)
  c:activate{
    stays = true,
    description = "Activate by paying 1000 LP.",
    condition = function(g) return (g:lp(g.player) > 1000) end,
    cost = function(g)
      g:damage(g.player, 1000, { reason = "cost" })
    end,
    operation = function(g)
    end,
  }
end)
