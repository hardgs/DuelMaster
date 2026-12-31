-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92990170, "Alditia Hell Blaze the Burning Cubic Lord", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can return this card to the Extra Deck, and if you do, Special Summon 2 \"Cubic\" monsters from your GY, and if you do that, add 1 \"Cubic\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "cubic" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cubic" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
