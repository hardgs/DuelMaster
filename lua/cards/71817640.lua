-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71817640, "Dragonic Pendulum", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "All \"Dracoslayer\" monsters on the field gain 300 ATK/DEF. If a Dragon \"Dracoslayer\" monster you control activates its effect (except during the Damage Step): You can target 1 card on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card on the field is destroyed: You can either add to your hand or Special Summon 1 \"Dracoslayer\" or \"Dracoverlord\" monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dracoslayer", "dracoverlord" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
