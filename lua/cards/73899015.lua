-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73899015, "Venom Snake", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can place 1 Venom Counter on 1 monster your opponent controls. If you activate this effect, this card cannot attack during this turn.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Venom", n = 1, sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
