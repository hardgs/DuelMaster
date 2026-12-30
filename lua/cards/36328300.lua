-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36328300, "Ultimate Crystal Magic", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Ultimate Crystal\" Fusion Monster from your Extra Deck.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "ultimate crystal" }, isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
