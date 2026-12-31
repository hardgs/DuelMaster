-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10925955, "Contact with the Aquamirror", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a face-up WATER monster, activate 1 of these effects. If you control a face-up WATER Ritual Monster, you can activate both of these effects: \u{25cf} Look at all Set cards in your opponent's Spell & Trap Card Zones.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { kind = "monster" } }, g) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Look at the 2 top cards of either player's Deck and return them to the top of th" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
      end
    end,
  }
end)
