-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30127518, "Darkfall", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Send those monsters to the Graveyard", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
