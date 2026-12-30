-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55423549, "Leo Wizard the Dark Fiend", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy that monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 monster with 1350 ATK from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", atk = 1350, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
