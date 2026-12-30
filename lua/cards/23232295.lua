-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23232295, "Battlin' Boxer Lead Yoke", function(c)
  c:continuous{ stat = { atk = 800, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 800 ATK." }
end)
