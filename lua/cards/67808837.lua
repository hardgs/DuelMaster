-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67808837, "Performapal King Bear", function(c)
  c:continuous{ stat = { atk = function(g, t) return 100 * kit.count_per(g, { text = "\"performapal\" card you control, during your battle phase only" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "\"performapal\" card you control, during your battle phase only" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 100 ATK for each \"Performapal\" card you control, during your Battle Phase only." }
end)
