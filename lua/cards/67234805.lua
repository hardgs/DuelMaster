-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67234805, "Powersink Stone", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a monster effect is activated, place 1 Spellstone Counter on this card (max. 2).",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spellstone", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
