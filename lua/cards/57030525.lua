-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57030525, "Armed Dragon Thunder LV3", function(c)
  c:ignition{ range = { "monster" }, description = "send this card from the field to the GY, and if you do, Special Summon 1 Level 5 or lower \"Armed Dragon\" monster from your hand or Deck.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can draw 1 card.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
