-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5609226, "Tuner's Barrier", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tuner's Barrier",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Select 1 face-up Tuner monster you control. That monster cannot be destroyed by battle or by card effects, until the End Phase of the next turn.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
