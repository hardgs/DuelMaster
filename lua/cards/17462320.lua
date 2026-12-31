-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17462320, "Realm Elegy", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Veda\" monster from your Deck to your hand. If a face-up Tuner(s) you control is destroyed by battle or card effect while \"Visas Starfrost\" is on the field and this card is in your GY: You can banish this card, then target 1 of those destroyed monsters; add it to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
