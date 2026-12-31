-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25796442, "Ritual Cage", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Ritual Cage",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "You take no battle damage from attacks involving a Ritual Monster you control. Ritual Monsters you control cannot be targeted by, or destroyed by, monster effects.",
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", isRitual = true }, t, g) end,
  }
end)
