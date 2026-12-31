-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52709508, "Genex Ally Triforce", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card's effects depend on the Attribute(s) of its non-Tuner Synchro Material Monsters. \u{25cf} EARTH: If this card attacks, your opponent cannot activate Spell/Trap Cards until the end of the Damage Step. \u{25cf} FIRE: If this card destroys a monster by battle, inflict damage to your opponent equal to the A",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
