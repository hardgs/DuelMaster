-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77336644, "Red Dragon Archfiend/Assault Mode", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card attacks, destroy all other monsters after damage calculation.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "When this card on the field is destroyed, you can Special Summon 1 \"Red Dragon Archfiend\" from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "red dragon archfiend" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
