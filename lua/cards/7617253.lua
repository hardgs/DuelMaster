-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7617253, "Rainbow Path", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "negate the attack", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:activate{ description = "you can add 1 \"Rainbow Dragon\" or \"Rainbow Dark Dragon\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "DARK", names = { "rainbow dragon" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
