-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94599451, "Mythical Institution", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a face-up \"Mythical Beast\" Pendulum Monster Card(s) you control is destroyed by battle or card effect, place 2 Spell Counters on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 2, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card on the field would be destroyed by card effect, you can remove 1 Spell Counter from this card instead.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
