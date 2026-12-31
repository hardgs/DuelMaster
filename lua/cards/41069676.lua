-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41069676, "Kewl Tune Loudness War", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect (Quick Effect): You can banish 1 \"Kewl Tune\" monster from your GY; apply that banished monster's effect that activates when it is sent to the GY as Synchro Material.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "kewl tune" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
