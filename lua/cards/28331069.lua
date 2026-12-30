-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28331069, "Neo Galaxy-Eyes Photon Dragon - Photon Howling", function(c)
  c:ignition{ range = { "monster" }, description = "You can take 1 \"Photon\" monster from your Deck, and either Special Summon it in Defense Position or attach it to this card as material.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "both", where = "deck", filter = { where = "deck", who = "both", kind = "monster", pos = "defense", names = { "photon" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can detach 3 materials from this card;", cost = function(g) if kit.pay(g, { op = "detach", n = 3 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
