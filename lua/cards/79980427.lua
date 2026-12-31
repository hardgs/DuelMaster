-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79980427, "Mart, Knight of the Winter Raven", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 other card from your hand or field to the GY; place this card face-up in its owner's Spell & Trap Zone as a Continuous Spell, and if you do, Special Summon up to 2 \"Winter Raven\" monsters with different names from each other from your Deck, except \"Mart, Knight of the Winter Raven\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "winter raven" }, kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster declares an attack and this card is a Continuous Spell: You can target 1 \"Winter Raven\" Monster Card in your Spell & Trap Zone; Special Summon it.",
    condition = function(g) return (g.attack ~= nil) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { names = { "winter raven" }, kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
