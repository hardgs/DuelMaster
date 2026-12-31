-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1942635, "Generaider Boss Loot", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While you control a Token, your opponent's monsters cannot target \"Generaider\" Effect Monsters for attacks. If a \"Generaider\" Effect Monster is destroyed by battle: Your opponent draws 1 card.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { kind = "monster", isToken = true } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
    end,
  }
end)
