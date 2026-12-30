-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12744567, "Number C101: Silent Honor DARK", function(c)
  c:ignition{ range = { "grave" }, description = "You can Special Summon this card from your Graveyard", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
