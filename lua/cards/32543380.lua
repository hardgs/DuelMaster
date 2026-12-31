-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32543380, "Volcanic Doomfire", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys a monster and sends it to the Graveyard, destroy all monsters your opponent controls and inflict 500 damage to your opponent for each monster destroyed by this effect.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
