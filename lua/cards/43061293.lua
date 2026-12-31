-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43061293, "Fire Darts", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only while you have no cards in your hand. Roll a six-sided die 3 times, and inflict damage to your opponent equal to the sum of the die rolls \u{d7} 100.",
    condition = function(g) return #g:hand(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
