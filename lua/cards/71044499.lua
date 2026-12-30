-- GENERATED from src/game/scripts/gen/71044499.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(71044499, "Nobleman of Crossout", function(c)
  c:activate{
    speed = 1,
    description = "Target 1 face-down monster on the field; destroy it (and banish it, plus copies in both Decks).",
    condition = function(g) return g:monsters("both").some(function(h) return h.raw.faceDown end) end,
    operation = function(g)
      local pool = g:monsters("both").filter(function(h) return h.raw.faceDown end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Destroy 1 face-down monster" })
      if not truthy(#ts) then
        return
      end
      g:destroy(ts[1])
      g:banish(ts[1])
      for _, p in ipairs({ g.player, g:opponentOf(g.player) }) do
        local same = g:deck(p).filter(function(h) return (h.id == ts[1].id) end)
        if truthy(#same) then
          g:banish(same)
        end
      end
    end,
  }
end)
