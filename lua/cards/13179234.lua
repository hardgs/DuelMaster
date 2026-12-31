-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13179234, "Vaylantz Wars - The Place of Beginning", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Vaylantz\" Field Spell from your Deck to your hand, then you can apply the following effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy 1 Pendulum Monster Card you control, and if you do, add 1 \"Senet Switch\"" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "senet switch" } }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY, except the turn it was sent there: You can banish this card; place 1 face-up \"Vaylantz\" Pendulum Monster from your Extra Deck in your Pendulum Zone.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
