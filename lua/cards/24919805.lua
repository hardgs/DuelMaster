-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24919805, "Ruffian Railcar", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase, if this card is in the GY because it was sent there this turn: You can add 1 Level 10 EARTH Machine monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Machine", attribute = "EARTH", kind = "monster", level = 10 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
