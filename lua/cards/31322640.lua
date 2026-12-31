-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31322640, "Allure Palace", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Spellcaster monsters you control gain 500 ATK/DEF. You can send 1 card from your hand to the GY; add to your hand or Special Summon to your opponent's field, 1 \"Allure Queen\" monster from your Deck. \"Allure Queen\" Effect Monsters you control gain this effect.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "You can send this card equipped with a card(s) by its own effect to the GY; Spec" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Spellcaster", kind = "monster", atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
