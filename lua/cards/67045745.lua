-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67045745, "F.A. Sonic Meister", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle with an opponent's monster whose original Level/Rank is lower than this card's Level." }
end)
