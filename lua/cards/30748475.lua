-- GENERATED from src/game/scripts/gen/30748475.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(30748475, "Destructive Daruma Karma Cannon", function(c)
  c:activate{
    speed = 2,
    description = "Change all monsters on the field to face-down Defense Position; then send all face-up monsters to the GY.",
    condition = function(g) return (#g:monsters("both") > 0) end,
    operation = function(g)
      for _, m in ipairs(g:monsters("both")) do
        g:changePosition(m, "facedown")
      end
      local left = g:monsters("both").filter(function(h) return not truthy(h.raw.faceDown) end)
      if truthy(#left) then
        g:sendToGrave(left)
      end
    end,
  }
end)
