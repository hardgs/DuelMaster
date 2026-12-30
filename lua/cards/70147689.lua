-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70147689, "Ancient Gear Fortress", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Your opponent cannot activate cards or effects in response to the activation of \"Ancient Gear\" cards and effects.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 \"Ancient Gear\" monster from your hand or Graveyard, also you cannot Special Summon monsters for the rest of this turn, except \"Ancient Gear\" monsters.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "ancient gear" }, exclude = "ancient gear" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
