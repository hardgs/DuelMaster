-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70659412, "Psychic Omnibuster", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Each time your opponent activates a card or effect on the field (except during the Damage Step): You can pay 2000 LP and declare 1 card type (Monster, Spell, or Trap) (but you can only declare each card type once per turn to activate this effect of \"Psychic Omnibuster\"); look at 1 random card in you",
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card cannot be destroyed by the effects of the declared card type this turn", "Banish the card you looked at, face-up, until the End Phase." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
