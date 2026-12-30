-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10642488, "Vic Viper T301", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand or GY, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ stat = { atk = 1200, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Machine", attribute = "LIGHT" } } }) end, description = "Other LIGHT Machine monsters you control gain 1200 ATK." }
end)
