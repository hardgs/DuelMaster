-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23166823, "Ritual Beast Tamer Zefrawendi", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 face-up \"Zefra\" monster from your Extra Deck to your hand, except \"Ritual Beast Tamer Zefrawendi\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, race = "Beast", names = { "zefra" }, exclude = "extra deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
