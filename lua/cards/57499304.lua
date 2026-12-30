-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57499304, "Reincarnation of the Seventh Emperors", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Banish that monster you control (also banish its materials).", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
