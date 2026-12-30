-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12644061, "Advanced Dark", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you take no battle damage from that battle.", operation = function(g) kit.op(g, { op = "noBattleDamage", who = "me" }) end }
end)
