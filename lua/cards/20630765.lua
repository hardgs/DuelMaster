-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20630765, "Spellstone Sorcerer Karood", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when another Monster Card's effect is activated while there is no Spellstone Counter on this card, place 1 Spellstone Counter on this card (max. 1).",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spellstone", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
