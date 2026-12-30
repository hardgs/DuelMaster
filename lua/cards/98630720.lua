-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98630720, "Borrelend Dragon", function(c)
  c:continuous{ props = { "indestructible_battle", "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle or card effects, also neither player can target this card with monster effects." }
  c:continuous{ props = { "attack_all" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack all monsters your opponent controls, once each." }
  c:quick{ range = { "monster" }, speed = 2, description = "negate the effects of that monster on the field, and if you do, Special Summon that monster from your GY.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "rokket" }, isEffect = true } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "Your opponent cannot activate cards or effects in response to this effect's activation." }
end)
