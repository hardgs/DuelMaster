-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16157341, "Bujingi Ibis", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    description = "During your Main Phase 1: You can send this card from your hand to the Graveyard, then target 1 \"Bujin\" monster you control; this turn, if it attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "bujin" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
