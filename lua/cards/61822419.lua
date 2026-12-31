-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61822419, "Guilt-Gripping Morganite", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "For the rest of this Duel, apply the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "You cannot activate monster effects in the hand.", "You can Normal Summon Level 5 or higher monsters without Tributing.", "You do not pay LP to activate Spell/Trap Cards. You can banish this card from yo" }, "Choose an effect")
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
