-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85709845, "Gamushara", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a Defense Position monster you control is targeted for an attack: Change that Defense Position monster to face-up Attack Position. Then, if the attacking monster is destroyed by that battle and sent to the Graveyard: Inflict damage to your opponent equal to that monster's original ATK in the Gr",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
