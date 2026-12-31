-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22160245, "Evil HERO Inferno Wing", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
    props = { "piercing" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card destroys a monster by battle and sends it to the Graveyard: Inflict damage to your opponent equal to either the ATK or DEF (whichever is higher) of the destroyed monster in the Graveyard.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "def", mult = 1 })
    end,
  }
end)
