-- GENERATED from src/game/scripts/gen/21044178.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(21044178, "Abyss Dweller", function(c)
  c:continuous{
    stat = { atk = 500 },
    appliesTo = function(g, t)
      if not (g:monsters("both").some(function(h) return (h.uid == t.uid) end)) then
        return false
      end
      if (tostring((truthy(t.attribute) and t.attribute or (""))).toLowerCase() ~= "water") then
        return false
      end
      local mats = (truthy((truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials))) and (truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials)) or ({  })).map(function(id) return g:find(id) end).filter(function(el_1) return truthy(el_1) end)
      return mats.some(function(m) return (tostring((truthy((truthy((truthy(m.raw) and (m.raw.attribute))) and (truthy(m.raw) and (m.raw.attribute)) or (m.attribute))) and (truthy((truthy(m.raw) and (m.raw.attribute))) and (truthy(m.raw) and (m.raw.attribute)) or (m.attribute)) or (""))).toLowerCase() == "water") end)
    end,
    description = "While this card has a material attached that was originally WATER, all WATER monsters you control gain 500 ATK.",
  }
end)
