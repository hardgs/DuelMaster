-- GENERATED from src/game/scripts/gen/55226821.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(55226821, "Lightning Blade", function(c)
  c:activate{
    description = "Equip to 1 face-up monster (warrior). It gains 800 ATK.",
    condition = function(g) return g:cards({ player = "both", location = "monster", faceUp = true }).some(function(h) return (true and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "warrior")) end) end,
    operation = function(g)
      local ts = g:selectCards({ from = g:cards({ player = "both", location = "monster", faceUp = true, filter = function(h) return (true and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "warrior")) end }), min = 1, max = 1, title = "Select 1 monster to equip" })
      if truthy(#ts) then
        g:setFlag(g.card, "equip", ts[1].uid)
      else
        g:destroy(g.card)
      end
    end,
  }
  c:continuous{
    range = { "spell" },
    stat = { atk = 800, def = 0 },
    appliesTo = function(g, t) return (t.uid == g:flag(g.card, "equip")) end,
    description = "It gains 800 ATK.",
  }
  c:trigger{
    event = "left_field",
    range = { "spell" },
    mandatory = true,
    condition = function(g) return (truthy(g.event.card) and ((g.event.card.uid == g:flag(g.card, "equip")))) end,
    operation = function(g)
      g:destroy(g.card)
    end,
  }
  c:continuous{
    range = { "spell" },
    stat = { atk = (-500) },
    appliesTo = function(g, t) return (g:monsters("both").some(function(h) return (h.uid == t.uid) end) and (tostring((truthy(t.attribute) and t.attribute or (""))).toLowerCase() == "water")) end,
    description = "All WATER monsters lose 500 ATK.",
  }
end)
