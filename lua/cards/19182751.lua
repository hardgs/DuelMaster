-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19182751, "Genex Neutron", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase, if this card was Normal Summoned this turn: You can add 1 Machine-Type Tuner monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Machine", kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
