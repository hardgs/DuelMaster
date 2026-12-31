-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86321248, "Ancient Gear Gadjiltron Chimera", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains the appropriate effects if you Normal Summon it by Tributing these monsters.\n\u{25cf} Green Gadget: This card gains 300 ATK.\n\u{25cf} Red Gadget: If this card inflicts battle damage to your opponent by a direct attack: Inflict 500 damage to your opponent.\n\u{25cf} Yellow Gadget: If this card destroys an ",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
      kit.op(g, { op = "damage", n = 700, who = "opponent" })
    end,
  }
end)
