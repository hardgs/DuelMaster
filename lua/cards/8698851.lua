-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8698851, "D - Counter", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a \"Destiny HERO\" monster you control is targeted for an attack: Destroy the attacking monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
