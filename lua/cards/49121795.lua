-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49121795, "Heavy Armored Train Ironwolf", function(c)
  c:continuous{ props = { "cannot_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" } } }) end, description = "this turn, it can attack your opponent directly, also other monsters cannot attack." }
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 4 Machine-Type monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Machine", level = 4, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
