-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79868386, "Fist of Fate", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "This card's activation and effect cannot be negated. If you control a monster whose original name is \"Obelisk the Tormentor\": Negate the effects of 1 Effect Monster your opponent controls, and if you do, destroy it, and if you do that, for the rest of this turn, the effects of that monster are negat",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy all Spells and Traps your opponent controls." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
