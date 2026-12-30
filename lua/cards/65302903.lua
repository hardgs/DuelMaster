-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65302903, "Dominusteer Rosepamela", function(c)
  c:quick{ range = { "monster" }, description = "You can reveal this card in your hand;", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "dominus purge" } }, n = { min = 1, max = 1 } }, reveal = true }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
