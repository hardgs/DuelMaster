-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79759367, "Madolche Nights", function(c)
  c:activate{
    range = { "grave" },
    speed = 3,
    description = "When a monster effect is activated, if you have no monsters in your Graveyard: Negate the activation, then if you control \"Madolche Puddingcess\", shuffle 1 random card from your opponent's hand into the Deck.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
