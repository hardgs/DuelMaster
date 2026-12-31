-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54446813, "Dinowrestler Martial Ampelo", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When an opponent's monster declares an attack: You can banish this card from your GY; add 1 \"Dinowrestler\" monster from your Deck to your hand, except \"Dinowrestler Martial Ampelo\".",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dinowrestler" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
