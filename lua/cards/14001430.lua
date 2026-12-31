-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14001430, "Madolche Chateau", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "When this card is activated: Shuffle all \"Madolche\" monsters in your Graveyard into the Deck. All \"Madolche\" monsters on the field gain 500 ATK and DEF. If a monster(s) in your Graveyard would be returned to the Deck by the effect of a \"Madolche\" monster, you can add it to your hand instead.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "madolche" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "madolche" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
