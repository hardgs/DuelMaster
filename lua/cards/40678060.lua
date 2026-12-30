-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40678060, "Angelica's Angelic Ring", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "negate the effect of your opponent's first Spell Card or effect that resolves.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:activate{ range = { "hand" }, description = "You can gain 500 LP", operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
