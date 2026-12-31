-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21293424, "Gunkan Suship Shirauo-class Carrier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Xyz Summoned: You can apply these effects, in sequence, based on the materials used.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "\"Gunkan Suship Shari\": Draw 1 card.", "\"Gunkan Suship Shirauo\": Add 1 \"Gunkan\" Spell/Trap from your Deck to your hand. " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gunkan" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
