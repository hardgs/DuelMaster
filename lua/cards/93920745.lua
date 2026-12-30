-- GENERATED from src/game/scripts/gen/93920745.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(93920745, "Penguin Soldier", function(c)
  c:trigger{
    event = "flipped",
    description = "FLIP: Return up to 2 monsters on the field to the hand.",
    operation = function(g)
      local pool = g:monsters("both").filter(function(h) return (h.uid ~= g.card.uid) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 2, title = "Return up to 2 monsters to the hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
