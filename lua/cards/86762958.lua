-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86762958, "Assist\u{2605}Yummy!", function(c)
  c:activate{ description = "You can gain 100 LP", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "heal", n = 100, who = "me" }) end }
end)
