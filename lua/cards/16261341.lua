-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16261341, "Sacred Arch-Airknight Parshath", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from the GY (if it was there when you activated/negated) or hand (even if not).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:trigger{ range = { "monster" }, description = "inflict piercing battle damage.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Parshath\" card or 1 Counter Trap from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "parshath" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
