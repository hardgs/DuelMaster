-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77153811, "Djinn Cursenchanter of Rituals", function(c)
  c:ignition{
    range = { "grave" },
    description = "When you Ritual Summon a monster, you can banish this card from your Graveyard as 1 of the monsters required for the Ritual Summon.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
