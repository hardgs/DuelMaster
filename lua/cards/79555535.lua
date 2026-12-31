-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79555535, "Ignition Phoenix", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Igknight\" monsters on the field gain 300 ATK and DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ names = { "igknight" }, kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 \"Igknight\" card you control; destroy it, and if you do, add 1 \"Igknight\" card from your Deck to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "igknight" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "igknight" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
