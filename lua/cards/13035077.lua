-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13035077, "Dragonic Diagram", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All \"True Draco\" and \"True King\" monsters on the field gain 300 ATK/DEF. The first time each Tribute Summoned \"True Draco\" or \"True King\" monster would be destroyed by battle each turn, it is not destroyed.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ names = { "true draco", "true king" }, kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can destroy 1 other card you control or in your hand, and if you do, add 1 \"True Draco\" or \"True King\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "true draco", "true king" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
