-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44595286, "Light of Judgment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If \"The Sanctuary in the Sky\" is on the field: Discard 1 LIGHT monster to the GY; apply 1 of the following effects.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { attribute = "LIGHT", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Look at your opponent's hand and discard 1 card from their hand.", "Send 1 card your opponent controls to the GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "discard", n = 1, filter = {} })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
