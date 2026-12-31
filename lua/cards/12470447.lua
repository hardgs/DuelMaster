-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12470447, "Curse of Fiend", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Change the battle positions of all Attack Position monsters on the field to Defense Position and vice-versa. These positions cannot be changed during the turn this card is activated except by the effect of a Spell, Trap or Effect Monster Card.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
