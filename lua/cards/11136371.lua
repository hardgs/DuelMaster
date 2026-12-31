-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11136371, "Counter Gem", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send all cards in your Spell & Trap Card Zone to the Graveyard. Place as many \"Crystal Beast\" monsters as possible from your Graveyard in your Spell & Trap Card Zone, face-up, as Continuous Spell Cards.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the End Phase, destroy all face-up \"Crystal Beast\" cards you control.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "crystal beast" }, race = "Beast", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
