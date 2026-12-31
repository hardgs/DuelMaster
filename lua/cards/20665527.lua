-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20665527, "Amphibious Swarmship Amblowhale", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains 200 ATK for each Link Monster in the GYs. You can only use each of the following effects of \"Amphibious Swarmship Amblowhale\" once per turn.\n\u{25cf} If this card is destroyed: You can target 1 Link-3 or lower monster in either GY; Special Summon it.\n\u{25cf} If a Link-3 or lower monster(s) on the field is ",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
