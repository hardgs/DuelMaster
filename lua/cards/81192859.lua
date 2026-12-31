-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81192859, "Gagaku-P.U.N.K. Wild Picking", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the start of the Damage Step, if your \"P.U.N.K.\" monster battles an opponent's monster: You can destroy that opponent's monster. Wild Picking\" once per turn.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in its owner's Spell & Trap Zone is destroyed by an opponent's card effect: You can activate this effect; \"P.U.N.K.\" monsters you currently control cannot be destroyed by battle this turn.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
