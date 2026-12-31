-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65301952, "Alchemic Magician", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each Spell Card in your Graveyard.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { kind = "spell" } }, g) end },
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: You can detach 1 Xyz Material from this card and send 1 card from your hand to the Graveyard; choose 1 Spell Card from your Deck, then Set it in your Spell & Trap Card Zone.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
