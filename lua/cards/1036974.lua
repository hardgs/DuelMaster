-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1036974, "Misfortune", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 face-up monster your opponent controls. Inflict damage to your opponent equal to half that monster's original ATK. Your monsters cannot attack this turn.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
