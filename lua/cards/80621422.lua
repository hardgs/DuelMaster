-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80621422, "Emblem of the Plunder Patroll", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Equip only to a \"Plunder Patroll\" monster. It gains 500 ATK, also your opponent cannot target it with card effects. You can send this equipped card to the GY; Special Summon 1 \"Plunder Patroll\" monster from your Extra Deck with the same Attribute as a monster on the field or in the GY, then take the",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = {} })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "The equipped monster gains 500 ATK." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      end
    end,
  }
end)
