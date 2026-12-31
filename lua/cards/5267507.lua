-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5267507, "Earthbound Immortal Red Nova", function(c)
  c:quick{
    range = { "hand", "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can banish this card from your hand or GY; send 1 \"Earthbound Immortal\" monster or \"Red Dragon Archfiend\" from your hand or face-up Monster Zone to the GY, then you can apply 1 of these effects.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Earthbound\" monster from your Deck or Extra Deck.", "Special Summon 1 \"Red Nova Dragon\" from your Extra Deck. (This is treated as a S" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "earthbound" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "red nova dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
