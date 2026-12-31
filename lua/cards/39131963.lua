-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39131963, "Des Counterblow", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Destroy any monster that inflicts Battle Damage to a player's Life Points by attacking directly.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
