-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96051150, "Hazy Flame Mantikor", function(c)
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Your opponent cannot target this card with card effects." }
  c:continuous{ props = { "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card cannot be destroyed by card effects this turn." }
end)
