-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59563768, "Tenshin", function(c)
  c:continuous{ stat = { atk = function(g, t) return 400 * kit.count_per(g, { text = "face-up level 2 monster you control" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "face-up level 2 monster you control" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 400 ATK for each face-up Level 2 monster you control." }
end)
