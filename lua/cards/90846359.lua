-- GENERATED from src/game/scripts/gen/90846359.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(90846359, "Rivalry of Warlords", function(c)
  c:trigger{
    event = "special_summoned",
    range = { "spell" },
    mandatory = true,
    description = "If a player would control 2+ monsters of the same Type: the newest one is sent to the GY.",
    condition = function(g) return true end,
    operation = function(g)
      for _, p in ipairs({ g.player, g:opponentOf(g.player) }) do
        local ms = g:monsters(p)
        local seen = {}
        local extras = {  }
        for _, m in ipairs(ms) do
          local r = tostring((truthy(m.race) and m.race or (""))).toLowerCase()
          if seen[r] ~= nil then
            extras.push(m)
          else
            seen[r] = true
          end
        end
        if truthy(#extras) then
          g:sendToGrave(extras)
        end
      end
    end,
  }
end)
