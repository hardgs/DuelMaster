-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80453041, "Phantom of Yubel", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, also you take no damage from battles involving this card.",
    props = { "indestructible_battle" },
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a monster effect (Quick Effect): You can Tribute this card; the activated effect becomes \"Your opponent destroys 1 \"Yubel\" monster in their hand, Deck, or field\".",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
