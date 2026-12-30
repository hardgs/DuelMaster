-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13629812, "Ninjitsu Art of Shadow Sealing", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 \"Ninja\" monster to target 1 monster your opponent controls;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "ninja" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
