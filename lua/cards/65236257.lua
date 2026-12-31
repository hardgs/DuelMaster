-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65236257, "Tellarknight Genesis", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Destroy Spell/Trap Cards on the field equal to the number of other \"tellarknight\" cards you control.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "tellarknight" }, kind = "spelltrap", excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
