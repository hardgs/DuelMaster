-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33907039, "Piri Reis Map", function(c)
  c:ignition{ range = { "monster" }, description = "Add 1 monster with 0 ATK from your Deck to your hand, but halve your LP.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "halveLp", who = "me" }) end }
end)
