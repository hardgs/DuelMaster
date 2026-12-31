-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73079365, "Gust", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can activate this card when 1 or more of your Spell Cards are destroyed and sent from the field to the Graveyard by a card effect your opponent controls. Destroy 1 Spell or Trap Card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
