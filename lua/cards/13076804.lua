-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13076804, "Chaos Archfiend", function(c)
  c:continuous{ props = { "attack_all" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack all monsters your opponent controls, once each" }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Chaos\" Synchro Monster from your Extra Deck, except \"Chaos Archfiend\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "chaos" }, exclude = "chaos archfiend", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
