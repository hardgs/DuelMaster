-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49122098, "Spell Card \"Enemy Controller\"", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Pay 1000 LP, then target 1 face-up monster your opponent controls; apply 1 of these effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy it.", "Immediately after this effect resolves, Tribute Summon 1 monster by Tributing mo" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "tributeSummon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, tributes = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your Main Phase: You can banish this card from your GY; add 1 \"Spell Card \"Enemy Controller\"\" from your Deck to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "spell card " }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
