-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33665663, "Fire Formation - Kaiyo", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the turn this card is activated, if a Beast-Warrior-Type monster you control attacks a Defense Position monster, inflict piercing battle damage to your opponent. (This applies even if this card leaves the field.) All Beast-Warrior-Type monsters you control gain 300 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Beast-Warrior", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
