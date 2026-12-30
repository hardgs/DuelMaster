-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4779091, "Yubel - Terror Incarnate", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card cannot be destroyed by battle." }
  c:continuous{ props = { "no_battle_damage" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "You take no Battle Damage from battles involving this card." }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Yubel - The Ultimate Nightmare\" from your hand, Deck, or Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "yubel - the ultimate nightmare" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
