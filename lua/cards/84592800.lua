-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84592800, "Morphtronic Videon", function(c)
  c:continuous{ stat = { atk = function(g, t) return 800 * kit.count_per(g, { text = "equip card equipped to it" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "equip card equipped to it" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 800 ATK for each Equip Card equipped to it." }
end)
