-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16908882, "Number 104: Masquerade V", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card; add 1 \"Barian's\" Spell/Trap from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If this card is Xyz Summoned: Activate this effect; your opponent can banish 4 m" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "deck", filter = { kind = "spell" }, n = { min = 4, max = 4 } } })
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
