-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35103106, "Evolzar Lars", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a card or effect (Quick Effect): You can detach 2 materials from this card, or just 1 material if all this card's materials are Reptile and/or Dinosaur, then target 1 face-up card your opponent controls; negate its effects until the end of this turn.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
