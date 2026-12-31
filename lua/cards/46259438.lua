-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46259438, "Contract Laundering", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Destroy as many \"Dark Contract\" cards in your Spell & Trap Zone as possible, and if you do, draw the same number of cards you destroyed, then gain 1000 LP for each card you drew with this effect.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "dark contract" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
