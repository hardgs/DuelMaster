-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22227683, "Deskbot 004", function(c)
  c:continuous{ props = { "no_battle_damage" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "your opponent takes no battle damage for the rest of this turn" }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 2 \"Deskbot\" monsters with different Levels from your hand and/or Graveyard in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", names = { "deskbot" } }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
