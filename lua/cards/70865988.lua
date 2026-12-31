-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70865988, "Full Salvo", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this card resolves, send your entire hand to the Graveyard. Inflict 200 damage to your opponent for each card you sent to the Graveyard by this effect.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
