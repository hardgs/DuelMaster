-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63323539, "Trojan Blast", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when an opponent's card effect shifts control of a monster from your side of the field to theirs. Destroy that 1 monster and inflict damage to your opponent equal to its ATK.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
