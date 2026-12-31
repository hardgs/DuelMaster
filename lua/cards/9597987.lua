-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9597987, "Tenchi Kaimei", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "(This card is always treated as a \"Ninjitsu Art\" card.)\nWhen a \"Ninja\" monster you control inflicts battle damage to your opponent: You can target 1 card your opponent controls; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this face-up card in its owner's Field Zone has left the field because of an opponent's effect, and is now in the GY or banished: You can target any number of \"Ninja\" monsters with different names in your GY; Special Summon them in face-down Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "grave", who = "me", filter = { names = { "ninja" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
