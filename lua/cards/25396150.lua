-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25396150, "Amazoness Hall", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "You can take 1 \"Amazoness\" monster from your GY or your face-up Extra Deck, and either add it to your hand or (if it is a Pendulum Monster) place it in your Pendulum Zone.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "both", where = "extra", filter = { where = "extra", who = "both", kind = "monster", faceUp = true, names = { "amazoness" }, typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
