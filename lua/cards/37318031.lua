-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37318031, "R - Righteous Justice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy Spell/Trap Cards equal to the number of \"Elemental HERO\" cards you control.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "elemental hero" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
