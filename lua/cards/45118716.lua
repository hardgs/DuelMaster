-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45118716, "Spell Recycler", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack: You can banish this card from your Graveyard, then target 1 Spell Card in your Graveyard; send the top card of your Deck to the Graveyard, and if you do, return the target to the bottom of your Deck.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
