-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68815401, "Wild Fire", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Pay 500 Life Points. Destroy a face-up \"Blaze Accelerator\" card you control and destroy all monsters on the field. Then, Special Summon 1 \"Wild Fire Token\" (Pyro-Type/FIRE/Level 3/ATK 1000/DEF 1000) in Attack Position. Also, you cannot declare an attack this turn.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "blaze accelerator" }, kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "token", count = 1, name = "Wild Fire", atk = 0, def = 0, level = 3, attribute = "FIRE" })
    end,
  }
end)
