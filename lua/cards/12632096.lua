-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12632096, "Neo Galaxy-Eyes Cipher Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "monsters you control cannot attack your opponent directly for the rest of this turn, except this card, also for each Material detached", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster", exclude = "this card" }, n = { min = 1, max = 1 } }, prop = "cannot_attack", dur = "end_turn" }) end }
end)
