-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21834870, "Fists of the Unrivaled Tenyi", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:activate{ description = "You can Special Summon 1 non-Effect Monster from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
