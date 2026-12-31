-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37092104, "Monster Arms of Atlantis", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can target 1 monster that mentions \"Atlantis, City of the Sea Dragon\" in your GY; Special Summon it in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "atlantis, city of the sea dragon" }, race = "Dragon", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a monster effect (Quick Effect): You can banish this card from your field or GY, and send 1 face-up \"Umi\" you control to the GY; negate that activated effect.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "umi" }, faceUp = true } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
