-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27705190, "World Legacy's Mind Meld", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When an opponent's monster activates its effect while you control a \"Krawler\" monster: The activated effect becomes \"return 1 face-up monster your opponent controls to the hand\".",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY, then target 1 Link Monster on the field; Special Summon 1 \"Krawler\" monster from your hand, Deck, or GY to your zone the target points to, in face-down Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "krawler" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
