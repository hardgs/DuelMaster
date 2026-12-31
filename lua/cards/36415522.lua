-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36415522, "Performapal Pinch Helper", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an opponent's monster declares a direct attack: You can negate the attack, and if you do, Special Summon 1 \"Performapal\" monster from your Deck, but its effects are negated. When an attack is declared involving a monster you control and an opponent's monster: You can send this card to the Grave",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
