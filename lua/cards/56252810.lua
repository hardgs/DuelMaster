-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56252810, "Assault Revival", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy all monsters you control and Special Summon 1 \"/Assault Mode\" monster from your Graveyard, ignoring its Summoning conditions.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "/assault mode" } }, n = { min = 1, max = 99, all = true } } }) end }
end)
