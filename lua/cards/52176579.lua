-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52176579, "Crystron Entry", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 2 \"Crystron\" Tuners (1 from your hand and 1 from your Graveyard). During either player's turn, except the turn this card was sent to the Graveyard: You can banish this card from your Graveyard, then target 1 \"Crystron\" monster you control; send 1 \"Crystron\" monster from your Deck to t",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "crystron" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "crystron" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
