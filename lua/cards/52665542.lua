-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52665542, "Lightsworn Sanctuary", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 \"Lightsworn\" monster from your hand to the Graveyard, then target 1 other \"Lightsworn\" monster in your Graveyard; add it to your hand. Each time a card(s) is sent from your Deck to the Graveyard, place 1 Shine Counter on this card. If a \"Lightsworn\" card(s) you control ",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "lightsworn" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "lightsworn" }, kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "counter", mode = "add", kind = "Shine", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "counter", mode = "remove", kind = "Shine", n = 2, sel = { t = "cards", who = "both", where = "field", filter = { names = { "lightsworn" } }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
