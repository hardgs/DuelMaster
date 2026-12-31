-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90303227, "K9-X \"Werewolf\"", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect (Quick Effect): You can detach 1 material from this card, then activate this effect depending on whose turn it is; \u{25cf} Yours: Banish up to 1 card each from your opponent's field and GY.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Opponent's: Look at your opponent's hand and banish 1 card from it face-up, unti" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
