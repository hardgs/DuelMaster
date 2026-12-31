-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53025096, "Odd-Eyes Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle and sends it to the Graveyard: Inflict damage to your opponent equal to half the original ATK of that monster in the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
