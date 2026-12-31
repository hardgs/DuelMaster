-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24449083, "Court of Justice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Special Summon 1 Fairy-Type monster from your hand. You must control a face-up Level 1 Fairy-Type monster to activate and to resolve this effect.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Fairy", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
