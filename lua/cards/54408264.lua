-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54408264, "Magikey Battle", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Target 1 Normal Monster, 1 \"Magikey\" monster, or 1 \"Magikey Maftea\" in your GY; shuffle it into the Deck, then if you activated this card in response to your opponent's card or effect activation, Normal Monsters and \"Magikey\" monsters you control (except Tokens) are unaffected by that opponent's car",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "magikey", "magikey maftea" }, kind = "monster", isNormal = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
