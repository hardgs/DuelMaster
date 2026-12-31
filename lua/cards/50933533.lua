-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50933533, "Ancient Gear Gadjiltron Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks, your opponent cannot activate any Spell/Trap Cards until the end of the Damage Step. This card gains the appropriate effects if you Normal Summon it by Tributing these monsters.\n\u{25cf} Green Gadget: If this card attacks a Defense Position monster, inflict piercing battle damage to y",
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
      kit.op(g, { op = "damage", n = 600, who = "opponent" })
    end,
  }
end)
