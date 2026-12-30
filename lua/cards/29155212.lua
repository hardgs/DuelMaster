-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29155212, "Pumpking the King of Ghosts", function(c)
  c:continuous{ stat = { atk = 100, def = 100 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 100 ATK/DEF." }
end)
