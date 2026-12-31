-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90957527, "Gladiator Beast Gaiodiaz", function(c)
  c:ignition{
    range = { "monster" },
    description = "(You do not use \"Polymerization\".) When this card destroys a monster by battle and sends it to the Graveyard, inflict damage to your opponent equal to the DEF of the destroyed monster.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "def", mult = 1 })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase, if this card attacked or was attacked, you can return it to the Extra Deck to Special Summon 2 \"Gladiator Beast\" monsters from your Deck, except \"Gladiator Beast Spartacus\".",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
