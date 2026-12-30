-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79856792, "Rainbow Dragon", function(c)
  c:continuous{ stat = { atk = function(g, t) return 1000 * kit.count_per(g, { text = "monster sent to the gy" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "monster sent to the gy" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card gains 1000 ATK for each monster sent to the GY." }
end)
