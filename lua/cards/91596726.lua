-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91596726, "Dark Crusader", function(c)
  c:continuous{ stat = { atk = 400, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card gains 400 ATK." }
end)
