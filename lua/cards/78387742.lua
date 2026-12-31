-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78387742, "Fake Hero", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon 1 \"Elemental HERO\" monster from your hand. That monster cannot attack, and returns to the hand during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "elemental hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
