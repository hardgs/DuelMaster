-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78121572, "Alchemist of Black Spells", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can change this face-up Attack Position card you control to face-up Defense Position and place 1 Spell Counter on a face-up card you control that you can place a Spell Counter on.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "cards", who = "me", where = "spelltrap", filter = { kind = "spell", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
