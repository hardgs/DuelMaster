-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32453837, "Number 2: Ninja Shadow Mosquito", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, also you take no damage from battles involving this card.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "When an attack is declared: You can activate 1 of these effects; \u{25cf} Detach 1 material from this card, and if you do, place 1 Hallucination Counter on 1 face-up monster your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Hallucination", n = 1, sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "(The effects, if any, of monsters with Hallucination Counters are negated.) \u{25cf} Inflict damage to your opponent equal to the ATK of 1 monster with a Hallucination Counter.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
