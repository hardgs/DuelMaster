-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59258334, "Brainwashing Beam", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 monster with at least 1 A-Counter on your opponent's side of the field and take control of that monster. During each of your End Phases, remove 1 A-Counter from that controlled monster. If all A-Counters are removed from that monster, or that monster is destroyed, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
      kit.op(g, { op = "counter", mode = "remove", kind = "A", n = 1, sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
