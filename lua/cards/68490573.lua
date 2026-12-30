-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68490573, "Time to Stand Up", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon up to 2 monsters, that are \"Resonator\" monsters and/or Level 1 Dragon monsters, from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", names = { "resonator" }, level = 1 }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
  c:activate{ description = "You can banish this card from your GY;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "chainCard" }, prop = "negated_effects", dur = "end_turn" }) end }
end)
