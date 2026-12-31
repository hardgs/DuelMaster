-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18605135, "Tornado Wall", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only while \"Umi\" is on the field. While \"Umi\" is face-up on the field, you take no Battle Damage from attacking monsters. Destroy this card when \"Umi\" leaves the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
