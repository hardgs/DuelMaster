-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36975314, "Crackdown", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate by targeting 1 face-up monster your opponent controls; take control of that monster. While you control that monster, it cannot attack or activate effects. When that monster leaves the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
