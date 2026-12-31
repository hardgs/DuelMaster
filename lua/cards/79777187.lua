-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79777187, "Bubble Barrier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Bubble Barrier",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Each \"Performapal\" and \"Performage\" monster you control cannot be destroyed by battle or card effect once per turn. You take no battle damage from attacks involving \"Performapal\" and \"Performage\" monsters you control.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "performapal", "performage" }, kind = "monster" }, t, g) end,
  }
end)
