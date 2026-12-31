-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41639001, "Hieratic Dragon of Nuit", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when this face-up card on the field is targeted by a Spell Card, Trap Card, or card effect: Special Summon 1 Dragon-Type Normal Monster from your hand, Deck, or Graveyard, and make its ATK and DEF 0.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dragon", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
