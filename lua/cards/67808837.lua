-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67808837, "Performapal King Bear", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase, if this card was activated this turn: You can destroy this card, and if you do, add 1 Level 7 or higher monster to your hand, that is either in your Graveyard or face-up in your Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each \"Performapal\" card you control, during your Battle Phase only.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "performapal" } } }, g) end },
  }
end)
