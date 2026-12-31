-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86221741, "Raidraptor - Ultimate Falcon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other cards' effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 Xyz Material from this card; for the rest of this turn, all monsters your opponent controls will lose 1000 ATK, also your opponent's cards and effects cannot be activated.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per turn, during the End Phase: You can make all monsters your opponent con" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -1000, dur = "end_turn" })
        kit.op(g, { op = "damage", n = 1000, who = "opponent" })
      end
    end,
  }
end)
