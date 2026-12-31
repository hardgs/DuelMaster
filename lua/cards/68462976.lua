-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68462976, "Secret Village of the Spellcasters", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If only you control a Spellcaster monster, your opponent cannot activate Spell Cards. If you control no Spellcaster monsters, you cannot activate Spell Cards.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "spell", dur = "end_turn" })
    end,
  }
end)
