-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53981499, "Mighty Warrior", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle: Inflict damage to your opponent equal to half the destroyed monster's original ATK.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
