-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66367984, "Protection of the Elements", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Spell/Trap Card is activated: Banish 1 face-up \"Elemental HERO\" monster you control until the End Phase; negate the activation, and if you do, destroy that card. If you control \"Elemental HERO Terra Firma\": You can banish this card from your GY; Special Summon 1 of your \"Elemental HERO\" monst",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished", "hand" }, filter = { names = { "elemental hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
