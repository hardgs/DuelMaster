-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36278828, "Venom Serpent", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can place 1 Venom Counter on 1 monster your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Venom", n = 1, sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
