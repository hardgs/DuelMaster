-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43150717, "Xyz Lay", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "The equipped monster gains 200 ATK for each Xyz Material on the field.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can activate the following effect, based on the equipped monster's card type; \u{25cf} Xyz: Detach 2 materials from a monster(s) you control; Set 1 \"Xyz\" Spell/Trap from your Deck.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Other: Special Summon 1 monster with the same Level as the equipped monster from" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
      end
    end,
  }
end)
