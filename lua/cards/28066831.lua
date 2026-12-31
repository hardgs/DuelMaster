-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28066831, "Gusto Thunbolt", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase, if this card is in the Graveyard because it was destroyed by battle and sent to the Graveyard this turn: You can banish 1 \"Gusto\" monster from your Graveyard; Special Summon 1 WIND Psychic-Type monster with 1500 or less DEF from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "gusto" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Psychic", attribute = "WIND", kind = "monster", defMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
