-- GENERATED from src/game/scripts/gen/35480699.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(35480699, "Book of Eclipse", function(c)
  c:activate{
    description = "Change all face-up monsters on the field to face-down Defense Position. During the End Phase, flip them face-up again.",
    condition = function(g) return g:monsters("both").some(function(h) return not truthy(h.raw.faceDown) end) end,
    operation = function(g)
      for _, m in ipairs(g:monsters("both").filter(function(h) return not truthy(h.raw.faceDown) end)) do
        g:changePosition(m, "facedown")
      end
      g:setFlag(g.card, "eclipse", g.turn)
    end,
  }
  c:trigger{
    event = "turn_end",
    range = { "field" },
    mandatory = true,
    description = "End Phase: flip the face-down monsters face-up again.",
    condition = function(g) return (g:flag(g.card, "eclipse") == g.turn) end,
    operation = function(g)
      for _, m in ipairs(g:monsters("both").filter(function(h) return h.raw.faceDown end)) do
        g:flipFaceUp(m)
      end
    end,
  }
end)
