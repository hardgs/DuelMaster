-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85119159, "Onomatopickup", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Onomat\" card from your Deck to your hand, except \"Onomatopickup\". You can target 1 \"Zubaba\", \"Gagaga\", \"Gogogo\", or \"Dododo\" monster you control; all monsters you currently control become that monster's Level until the end of this turn (even if this card l",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "zubaba", "gagaga", "gogogo", "dododo" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
