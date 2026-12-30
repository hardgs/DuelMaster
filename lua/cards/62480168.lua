-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62480168, "Amazoness Hot Spring", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "You can take 1 \"Amazoness\" monster from your Deck, and either add it to your hand or (if it is a Pendulum Monster) place it in your Pendulum Zone.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "both", where = "deck", filter = { where = "deck", who = "both", kind = "monster", names = { "amazoness" }, typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
