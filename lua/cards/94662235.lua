-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94662235, "Bending Destiny", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation of a Spell or Trap Card, or the Normal Summon of a monster, and remove that card from play.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
