-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33665663, "Fire Formation - Kaiyo", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "inflict piercing battle damage to your opponent.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Beast-Warrior" } } }) end, description = "(This applies even if this card leaves the field.) All Beast-Warrior-Type monsters you control gain 300 ATK." }
end)
