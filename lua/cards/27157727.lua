-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27157727, "Stronghold the Hidden Fortress", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Special Summon this card as an Effect Monster (Machine/EARTH/Level 4/ATK 0/DEF 2000) with the following effects (this card is also still a Trap).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Gains 1000 ATK for each \"Shining Sarcophagus\", and monster that mentions it, tha", "Once per turn, when an opponent's monster declares an attack, while you control " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
