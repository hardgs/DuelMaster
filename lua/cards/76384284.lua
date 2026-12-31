-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76384284, "Trojan Gladiator Beast", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon 1 \"Gladiator Beast\" monster from your hand to your opponent's side of the field. Then, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
