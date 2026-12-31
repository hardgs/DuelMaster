-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55496220, "Cipher Interference", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During damage calculation, if your \"Cipher\" monster battles, while another monster with its same name is on the field: You can double the ATK of your battling \"Cipher\" monster until the end of the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "cipher" }, kind = "monster" }, n = { min = 1, max = 1 } }, key = "atk", factor = 2, dur = "permanent" })
    end,
  }
end)
