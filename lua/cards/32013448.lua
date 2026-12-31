-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32013448, "Evening Twilight Knight", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "A \"Black Luster Soldier\" monster Ritual Summoned using this card gains these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per turn: You can target 1 monster your opponent controls; banish it.", "Once per turn: You can banish 1 random card from your opponent's hand face-down," }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "hand", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
      end
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished from your Graveyard: You can add 1 Ritual Monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
