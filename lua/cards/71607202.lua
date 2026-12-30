-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71607202, "Muckraker From the Underworld", function(c)
  c:ignition{ range = { "monster" }, description = "discard 1 card, and if you do, Special Summon that monster, also you cannot Special Summon monsters for the rest of this turn, except Fiend monsters.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Fiend", names = { "muckraker from the underworld" }, exclude = "muckraker from the underworld" } }) end, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
