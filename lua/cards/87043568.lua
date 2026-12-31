-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87043568, "Assault Spirits", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the equipped monster's attack, you can send 1 monster with 1000 or less ATK from your hand to the Graveyard during the Damage Step to have the equipped monster gain the ATK of the sent monster, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster", atkMax = 1000 }, n = { min = 1, max = 1 } } })
    end,
  }
end)
