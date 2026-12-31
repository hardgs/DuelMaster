-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46897277, "Wattfox", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by your opponent's card (either by battle or by card effect), your opponent cannot Special Summon a monster, or activate Spells, Traps, Spell/Trap effects, or Monster Card effects, for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "summon" })
    end,
  }
end)
