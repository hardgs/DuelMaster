-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96427353, "Aqua Armor Ninja", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "attack_declared",
    description = "When your opponent's monster declares a direct attack, if you have another \"Ninja\" monster in your Graveyard: You can banish this card from your Graveyard to target the attacking monster; negate that attack.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
