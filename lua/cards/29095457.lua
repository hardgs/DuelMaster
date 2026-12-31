-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29095457, "Primite Drillbeam", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Reveal 1 \"Primite\" card, or 1 Normal Monster, in your hand, except \"Primite Drillbeam\" (or if you control a Normal Monster or a Level 5 or higher \"Primite\" monster, except a Token, you can activate this effect without revealing a card), then target 1 face-up card on the field; negate its effects, an",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "primite" }, kind = "monster", levelMin = 5, isNormal = true } }, g) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if you control a \"Primite\" monster: You can Set this card from your GY.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
