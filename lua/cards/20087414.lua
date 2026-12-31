-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20087414, "Kuebiko", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon this card as an Effect Monster (Fairy/EARTH/Level 2/ATK 0/DEF 0) with the following effect (this card is also still a Trap).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per Chain, when your opponent activates a monster effect on the field that " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
