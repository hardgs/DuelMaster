-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87880531, "Diffusion Wave-Motion", function(c)
  c:continuous{ props = { "cannot_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" } } }) end, description = "this turn, it must attack all monsters your opponent controls once each, also other monsters you control cannot attack." }
end)
