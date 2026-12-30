-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58809685, "Elfnotes: Quatrain of Succession", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Elfnote Seraphim Token\" (Plant/Tuner/FIRE/ATK 0/DEF 0) with the declared Level.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "any", attribute = "FIRE", names = { "elfnote seraphim token" }, atk = 0, typeInc = "Tuner", isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
