-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55537983, "Mimighoul Master", function(c)
  c:continuous{ props = { "indestructible_battle", "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle or card effects while your opponent controls any face-down monsters or you control a \"Mimighoul\" monster other than \"Mimighoul Master\"." }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Mimighoul\" monster from your Deck to your hand, except \"Mimighoul Master\".", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "mimighoul" }, exclude = "mimighoul master" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
