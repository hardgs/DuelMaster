-- GENERATED from src/game/scripts/gen/35269904.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(35269904, "Triple Tactics Thrust", function(c)
  c:activate{
    speed = 2,
    description = "Add 1 Normal Spell/Trap from your Deck to your hand (Set-from-Deck approximated).",
    condition = function(g) return g:deck(g.player).some(function(h) return (h.isSpell() or h.isTrap()) end) end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return ((h.isSpell() and h.isNormal()) or h.isTrap()) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Take 1 Normal Spell/Trap" })
      if truthy(#ts) then
        g:toHand(ts)
        g:shuffle(g.player)
      end
    end,
  }
end)
