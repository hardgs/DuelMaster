-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85668449, "Brain Research Lab", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can Normal Summon 1 Psychic-Type monster in addition to your Normal Summon or Set. If successful, place 1 Psychic Counter on this card. You can also place 1 Psychic Counter on this card instead of paying Life Points to activate any Psychic-Type monster's effect that you control.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Psychic", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "counter", mode = "add", kind = "Psychic", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
