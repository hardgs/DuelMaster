-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5479217, "Jurrac Impact", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control a Dinosaur-Type monster with 2500 or more ATK: Destroy all cards on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
