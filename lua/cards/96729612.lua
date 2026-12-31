-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96729612, "Preparation of Rites", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Add 1 Level 7 or lower Ritual Monster from your Deck to your hand, then you can add 1 Ritual Spell from your GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 7, isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "spell", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
