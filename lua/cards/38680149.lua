-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38680149, "Mind Trust", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 Tuner Monster from your Graveyard to your hand whose Level is less than or equal to half of the Tributed monster's.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", typeInc = "Tuner", exclude = "graveyard" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
