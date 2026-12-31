-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6330307, "DZW - Chimera Clad", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Number C39\" monster you control; equip this monster from your hand or your side of the field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "number c39" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "The equipped monster cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
