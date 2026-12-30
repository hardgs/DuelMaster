-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89477759, "Number C1000: Numerounius", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Number iC1000: Numerounius Numerounia\" from your Extra Deck, and if you do, attach this card to it as material.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "number ic1000: numerounius numerounia" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
