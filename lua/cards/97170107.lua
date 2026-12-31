-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97170107, "Shining Elf", function(c)
  c:ignition{
    range = { "monster" },
    description = "When your opponent Normal or Special Summons a monster(s) (except during the Damage Step): You can detach 1 Xyz Material from this card; that monster(s) loses 500 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
    end,
  }
end)
