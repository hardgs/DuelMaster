-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9491461, "Gagaga Ganbara Knight", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 \"Gagaga\" monster in your Extra Deck; Special Summon this card from your hand, then you can apply 1 of these effects.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Gagaga\" monster from your hand.", "Change the battle position of 1 monster on the field." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "gagaga" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is detached from an Xyz Monster to activate that monster's effect: You can add 1 \"Gogogo\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gogogo" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
