-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57288708, "World Legacy - \"World Chalice\"", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    description = "If a monster(s) is Special Summoned from the Extra Deck (except during the Damage Step): You can Tribute this card; send that monster(s) to the GY.",
    condition = function(g) return true end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If this face-up Normal Summoned/Set card leaves the field: You can Special Summo", "During your Main Phase, except the turn this card was sent to the GY: You can ba" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "world chalice" }, kind = "monster" }, n = { min = 1, max = 1 } }, zone = "monster" })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "world legacy" } }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
