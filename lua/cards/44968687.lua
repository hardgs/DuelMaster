-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44968687, "The Legendary Fisherman III", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish all monsters your opponent controls, also this card cannot attack this turn.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
  c:continuous{ props = { "indestructible_battle", "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle or card effects, also unaffected by Spell/Trap effects." }
end)
