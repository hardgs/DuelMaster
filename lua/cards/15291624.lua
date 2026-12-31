-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15291624, "Thunder Dragon Colossus", function(c)
  c:ignition{
    range = { "grave" },
    description = "If this card would be destroyed by battle or card effect, you can banish 1 Thunder monster from your GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { race = "Thunder", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
