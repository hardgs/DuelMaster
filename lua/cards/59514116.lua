-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59514116, "Secrets of Dark Magic", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate 1 of the following effects; \u{25cf} Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters from your hand or field, including \"Dark Magician\" or \"Dark Magician Girl\".",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Ritual Summon 1 Ritual Monster from your hand, by Tributing monsters from your h" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { names = { "dark magician", "dark magician girl" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
