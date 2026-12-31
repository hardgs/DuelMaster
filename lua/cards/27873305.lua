-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27873305, "D/D/D Wave Oblivion King Caesar Ragnarok", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an attack is declared involving this card: You can target 1 other \"D/D\" or \"Dark Contract\" card you control; return it to the hand, and if you do, equip 1 face-up monster your opponent controls to this card, except the battling monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "d/d", "dark contract" }, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
