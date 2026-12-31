-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64437633, "Aquamirror Illusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon 1 \"Gishki\" Ritual Monster from your hand. It cannot attack, and is returned to the hand during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "gishki" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
