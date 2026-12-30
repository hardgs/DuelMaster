-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19951423, "S-Force Signify", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"S-Force\" monster from your Deck to your hand, except \"S-Force Signify\", then if your opponent controls a monster in this card's column", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "s-force" }, exclude = "s-force signify" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "you can draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:continuous{ stat = { atk = 1000, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "s-force" } } } }) end, description = "You can make all \"S-Force\" monsters you control gain 1000 ATK." }
end)
