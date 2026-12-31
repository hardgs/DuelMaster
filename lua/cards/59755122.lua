-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59755122, "Dragunity Phalanx", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, while this card is equipped to a monster: You can Special Summon this equipped card.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
