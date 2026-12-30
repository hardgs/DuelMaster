-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3825890, "Gravekeeper's Visionary", function(c)
  c:ignition{ range = { "hand" }, description = "You can Tribute Summon this card by Tributing 1 \"Gravekeeper's\" monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ stat = { atk = function(g, t) return 200 * kit.count_per(g, { text = "\"gravekeeper's\" monster in your graveyard" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "\"gravekeeper's\" monster in your graveyard" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 200 ATK for each \"Gravekeeper's\" monster in your Graveyard." }
end)
