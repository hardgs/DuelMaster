-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43694075, "Novox's Prayer", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card is used to Ritual Summon \"Skull Guardian\". You must also offer monsters whose total Level Stars equal 7 or more as a Tribute from the field or your hand.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = { "hand", "deck" }, filter = { names = { "skull guardian" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
