-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98918572, "Zoodiac Gathering", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your Graveyard, then target 2 \"Zoodiac\" Xyz Monsters you control; attach 1 of those monsters to the other monster as Xyz Material.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "zoodiac" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
