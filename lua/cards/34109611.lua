-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34109611, "Daigusto Falcos", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    mandatory = true,
    description = "When this card is Synchro Summoned: All \"Gusto\" monsters currently on the field gain 600 ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "gusto" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 600, dur = "end_turn" })
    end,
  }
end)
