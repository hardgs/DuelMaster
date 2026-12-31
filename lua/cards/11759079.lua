-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11759079, "Dual Avatar Feet - Kokoku", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Dual Avatar\" Trap from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dual avatar" }, kind = "trap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's turn, if a face-up \"Dual Avatar\" monster(s) you control, except \"Dual Avatar Feet - Kokoku\", is destroyed by battle or card effect: You can Special Summon this card from your hand, then you can apply this effect.",
    condition = function(g) return (not g.isMyTurn) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy 1 \"Dual Avatar\" monster you control, and if you do, Special Summon 1 \"Du" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "dual avatar" }, kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "dual avatar" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
