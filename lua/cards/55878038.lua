-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55878038, "Chaos Dragon Levianeer", function(c)
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When Summoned this way: You can activate this effect; apply the following effect, based on the Attribute(s) of the monsters banished for the Special Summon, also this card cannot attack for the rest of this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Only LIGHT: Special Summon 1 monster from your GY in Defense Position.", "Only DARK: Shuffle 1 random card from your opponent's hand into the Deck.", "Both LIGHT and DARK: Destroy up to 2 cards on the field." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
      end
      if opt == 2 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      end
      if opt == 3 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 2 } } })
      end
    end,
  }
end)
