-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67270095, "Turbo Synchron", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    description = "When this card declares an attack: You can change the attack target to Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "When you take battle damage while this card is attacking: You can Special Summon 1 monster from your hand with ATK less than or equal to the battle damage you took.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
