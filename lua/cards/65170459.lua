-- GENERATED from src/game/scripts/gen/65170459.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(65170459, "Mistar Boy", function(c)
  local function isFaceUpMonster(g, t) return g:monsters("both").some(function(h) return (h.uid == t.uid) end) end
  local delta = function(g, t) return ((tostring((truthy(t.attribute) and t.attribute or (""))).toLowerCase() == "water") and 500 or (-400)) end
  c:continuous{
    stat = { atk = delta, def = delta },
    appliesTo = function(g, t) return (truthy(isFaceUpMonster(g, t)) and (({ "water", "fire" }).includes(tostring((truthy(t.attribute) and t.attribute or (""))).toLowerCase()))) end,
    description = "All WATER monsters on the field gain 500 ATK and DEF, also all FIRE monsters on the field lose 400 ATK and DEF.",
  }
  c:trigger{
    event = "destroyed",
    range = { "grave" },
    description = "If this card is destroyed by battle or card effect: add 1 WATER monster from your GY to your hand.",
    condition = function(g) return (truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and (g:grave(g.player).some(function(h) return (h.isMonster() and (tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "water")) end))) end,
    limit = { count = 1 },
    operation = function(g)
      local pool = g:grave(g.player).filter(function(h) return (h.isMonster() and (tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "water")) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 WATER monster to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
