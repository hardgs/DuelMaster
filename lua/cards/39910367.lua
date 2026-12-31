-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39910367, "Magical Citadel of Endymion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell resolves. If a card with a Spell Counter(s) is destroyed, place its Spell Counters on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card would be destroyed, you can remove 1 Spell Counter from this card instead.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
