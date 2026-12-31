-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14972952, "Vaalmonica Ereditare", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When a Spell/Trap Card, or monster effect, is activated while you control a \"Vaalmonica\" Link Monster: Negate the activation, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY; shuffle into the Deck, \"Vaalmonica\" cards from your face-up Extra Deck, GY, and/or banishment, except \"Vaalmonica Ereditare\", up to the number of Resonance Counters on your field, then you can draw 1 card for every 3 cards shuffled.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
