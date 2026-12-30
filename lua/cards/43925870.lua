-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43925870, "Windmill Genex", function(c)
  c:continuous{ stat = { atk = function(g, t) return 300 * kit.count_per(g, { text = "face-down spell and trap card on the field" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "face-down spell and trap card on the field" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 300 ATK for each face-down Spell and Trap Card on the field." }
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the Graveyard to select and destroy 1 face-down Spell or Trap Card.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
