-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92918648, "Hierophant of Prophecy", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card; destroy Spell/Trap Card(s) your opponent controls, up to the number of \"Spellbook\" Spell Cards in your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
