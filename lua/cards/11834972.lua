-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11834972, "Laval Blaster", function(c)
  c:continuous{ stat = { atk = function(g, t) return 200 * kit.count_per(g, { text = "\"laval\" monster sent to the graveyard to activate this effect" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "\"laval\" monster sent to the graveyard to activate this effect" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card gains 200 ATK for each \"Laval\" monster sent to the Graveyard to activate this effect." }
end)
