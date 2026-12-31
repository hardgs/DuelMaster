-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60095092, "Vaylantz Wakening - Solo Activation", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Place 1 \"Vaylantz\" Pendulum Monster from your Deck in your Pendulum Zone. If a card is in a Field Zone: You can banish this card from your GY, then target 1 \"Vaylantz\" monster in your Main Monster Zone; move that monster you control to an adjacent (horizontal) Monster Zone.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "vaylantz" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
