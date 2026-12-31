-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16625614, "Dark Sanctuary", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If a \"Spirit Message\" card would be placed on your field with \"Destiny Board\", you can Special Summon it as a Normal Monster (Fiend/DARK/Level 1/ATK 0/DEF 0) instead, and if you do, it is unaffected by card effects, except \"Destiny Board\", and cannot be targeted for attacks, but does not prevent you",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
