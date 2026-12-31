-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45005708, "The Bystial Aluber", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can discard 1 card, then target 1 Dragon monster your opponent controls or in their GY, and activate the appropriate effect; \u{25cf} Send this card to the GY, and if you do, take control of that monster on the field until the End Phase.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { race = "Dragon", kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send this card to the GY, and if you do, Special Summon that monster from the GY" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
