-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72776252, "Icejade Manifestation", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a WATER monster and your opponent has a monster on their field or GY: Take 1 \"Icejade\" monster from your Deck, and either send it to the GY or Special Summon it. If a face-up \"Icejade\" monster you control leaves the field by an opponent's card, except by being destroyed (and except du",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
