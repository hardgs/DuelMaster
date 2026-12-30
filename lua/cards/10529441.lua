-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10529441, "Foolish Trap Hole", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy the monster that activated its effect, then if your opponent controls a card(s) in its adjacent Monster Zones and/or Spell & Trap Zones", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
