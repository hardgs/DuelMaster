-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29223325, "Artifact Ignition", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 Spell/Trap Card on the field; destroy that target, and if you do, Set 1 \"Artifact\" monster directly from your Deck to your Spell & Trap Zone as a Spell Card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "artifact" }, kind = "monster" }, n = { min = 1, max = 1 } }, zone = "monster" })
    end,
  }
end)
