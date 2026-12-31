-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97574404, "Arcana Force VI - The Lovers", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "When this card is Summoned, toss a coin: \u{25cf} Heads: This card can be treated as 2 Tributes for the Tribute Summon of an \"Arcana Force\" monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Tails: You cannot Tribute Summon \"Arcana Force\" monsters." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "arcana force" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
