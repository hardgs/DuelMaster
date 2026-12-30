-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7092142, "Torrential Reborn", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "inflict 500 damage to your opponent for each of those Special Summoned monsters.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
