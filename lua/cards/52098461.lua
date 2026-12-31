-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52098461, "Wrath of Neos", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 face-up \"Elemental HERO Neos\" you control. Return it to the Deck and destroy all cards on the field.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
