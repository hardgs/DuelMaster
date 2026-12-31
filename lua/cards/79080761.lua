-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79080761, "Gigastone Omega", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up card you control is sent to the Graveyard by a card effect, destroy all Spell and Trap Cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
