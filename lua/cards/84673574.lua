-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84673574, "QQ Enneagon", function(c)
  c:continuous{ stat = { atk = 900, def = 900 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 900 ATK/DEF." }
end)
